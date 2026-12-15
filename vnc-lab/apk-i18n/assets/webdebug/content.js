/*
 * Termux WebDebug content script.
 *
 * Runs at document_start in the extension content-script sandbox on every normal page.
 * Connects straight to the native devtools bridge with browser.runtime.connectNative("webdebug"):
 * with the "geckoViewAddons" + "nativeMessagingFromContent" permissions GeckoView routes that
 * port through GeckoViewConnection (GeckoView:WebExtension:Connect / PortMessage), and the
 * sender carries the GeckoSession so the app knows which tab each message belongs to.
 *
 * Native -> page  : {cmd, id, ...}
 *   eval(code)        run JS in the page's global scope        -> {type:"result", id, ok, value}
 *   dom               DOM tree snapshot                        -> {type:"reply", id, value: JSON string}
 *   styles(path)      tag/attrs/inline/CSS rules/computed     -> reply
 *   net               network requests (nav+resources+fetch/xhr) -> reply
 *   storage           localStorage/sessionStorage/cookies/info -> reply
 *   sources           script/stylesheet list                   -> reply
 *   source(i)         source text of item i                    -> reply
 * Page -> native : {type:"ready"|"log"|"result"|"net", ...}
 */
(function () {
  "use strict";

  var port = null;
  var closed = false;

  function send(msg) {
    if (!port) {
      return;
    }
    try {
      port.postMessage(msg);
    } catch (e) {
      // port went away mid-send; onDisconnect will handle reconnecting
    }
  }

  // ---- value formatting (never let a weird value kill the logger) ----------

  function safeStr(v) {
    try {
      if (v === undefined) {
        return "undefined";
      }
      if (v === null) {
        return "null";
      }
      if (typeof v === "string") {
        return v;
      }
      if (typeof v === "number" || typeof v === "boolean") {
        return String(v);
      }
      if (typeof v === "function") {
        return "function " + (v.name || "(anonymous)") + "()";
      }
      if (typeof v === "symbol") {
        return String(v);
      }
      if (typeof v === "bigint") {
        return String(v) + "n";
      }
      // Xray-wrapped page objects: stack/message are readable, instanceof may not be.
      if (v && v.stack && v.message) {
        return String(v.name || "Error") + ": " + String(v.message) +
            (v.stack ? "\n" + String(v.stack) : "");
      }
      if (v && typeof v.nodeType === "number" && v.nodeName) {
        return "<" + String(v.nodeName).toLowerCase() + ">";
      }
      var seen = [];
      var text = JSON.stringify(v, function (k, val) {
        if (typeof val === "object" && val !== null) {
          if (seen.indexOf(val) >= 0) {
            return "[Circular]";
          }
          seen.push(val);
        }
        if (typeof val === "function") {
          return "function " + (val.name || "") + "()";
        }
        if (typeof val === "undefined") {
          return "undefined";
        }
        if (typeof val === "bigint") {
          return String(val) + "n";
        }
        return val;
      }, 2);
      return typeof text === "string" ? text : String(v);
    } catch (e) {
      try {
        return String(v);
      } catch (e2) {
        return "[unserializable]";
      }
    }
  }

  function stringifyArgs(args) {
    var out = [];
    try {
      for (var i = 0; i < args.length; i++) {
        out.push(safeStr(args[i]));
      }
    } catch (e) {
      out.push("[log]");
    }
    return out.join(" ");
  }

  function emit(level, text) {
    send({
      type: "log",
      level: level,
      text: String(text),
      url: String(location.href),
      ts: Date.now()
    });
  }

  // ---- console + runtime error capture in the PAGE's console -------------

  function hookConsole() {
    try {
      var target = window.wrappedJSObject || window;
      var c = target.console;
      if (!c) {
        return;
      }
      var levels = ["log", "info", "warn", "error", "debug"];
      for (var i = 0; i < levels.length; i++) {
        hookOne(c, target, levels[i]);
      }
    } catch (e) {
      // keep the rest of the debugger alive even if console is exotic
    }
  }

  function hookOne(c, target, level) {
    try {
      var orig = c[level];
      if (typeof orig !== "function") {
        return;
      }
      var wrapped = function () {
        var args = arguments;
        try {
          emit(level, stringifyArgs(args));
        } catch (e) {
          // ignore logging failures
        }
        try {
          return orig.apply(c, args);
        } catch (e) {
          return undefined;
        }
      };
      // exportFunction creates a function that lives in the page compartment, so page scripts
      // calling console.log(...) actually hit our wrapper even under a strict page CSP.
      if (typeof exportFunction === "function") {
        exportFunction(wrapped, c, { defineAs: level });
      } else {
        c[level] = wrapped;
      }
    } catch (e) {
      try {
        c[level] = function () {
          emit(level, stringifyArgs(arguments));
        };
      } catch (e2) {
        // give up on this level
      }
    }
  }

  window.addEventListener("error", function (ev) {
    try {
      var msg = ev && ev.message ? ev.message : "Script error";
      if (ev && ev.filename) {
        msg += " (" + ev.filename + ":" + (ev.lineno || 0) + ":" + (ev.colno || 0) + ")";
      }
      var err = ev && ev.error;
      if (err && err.stack) {
        msg += "\n" + err.stack;
      }
      emit("error", msg);
    } catch (e) {
      // ignore
    }
  }, true);

  window.addEventListener("unhandledrejection", function (ev) {
    try {
      var reason = ev ? ev.reason : "";
      emit("error", "Unhandled promise rejection: " + safeStr(reason));
    } catch (e) {
      // ignore
    }
  });

  // ---- network capture: fetch / XHR / resource timing ----------------------

  var netCaptured = []; // fetch + XHR entries recorded by our hooks (newest last)
  var netSeen = {};
  var MAX_NET = 200;

  function absUrl(u) {
    try {
      return String(new URL(String(u), String(location.href)).href);
    } catch (e) {
      return String(u);
    }
  }

  function pushNet(entry) {
    try {
      if (!entry || !entry.url) {
        return;
      }
      // drop duplicates of the same in-flight request (e.g. resend)
      var key = entry.kind + "|" + entry.method + "|" + entry.url + "|" + (entry.start || 0);
      if (netSeen[key]) {
        return;
      }
      netSeen[key] = 1;
      netCaptured.push(entry);
      if (netCaptured.length > MAX_NET) {
        netCaptured.shift();
      }
      send({ type: "net", entry: entry, url: String(location.href) });
    } catch (e) {
      // never let logging break the page
    }
  }

  function hookNetwork() {
    try {
      // NOTE: 不再用 exportFunction 包装 fetch / XMLHttpRequest。
      // Firefox 里从特权 scope 导出的函数调用页面原生 XHR.open/fetch（即使只是 .apply(this, arguments)）
      // 会抛 "Permission denied to access property 'length'"，请求直接发不出去，把网页弄坏
      // （Tampermonkey #2443 同款坑）。fetch/XHR 的条目改由下面的 PerformanceObserver /
      // performance resource timing 统一采集（initiatorType = fetch / xmlhttprequest）。

      // ---- resource timing: css / js / img / font / media loaded by the page ----
      try {
        if (typeof PerformanceObserver === "function") {
          var po = new PerformanceObserver(function (list) {
            try {
              var es = list.getEntries ? list.getEntries() : [];
              for (var i = 0; i < es.length; i++) {
                var e = es[i];
                if (!e || !e.name) { continue; }
                pushNet({ kind: "res", method: "GET", url: String(e.name), status: 200,
                          type: String(e.initiatorType || "resource"), size: e.transferSize || 0,
                          duration: e.duration || 0, start: e.startTime || 0, fromPerf: true, ts: Date.now() });
              }
            } catch (e2) { /* ignore */ }
          });
          po.observe({ entryTypes: ["resource"] });
        }
      } catch (e) { /* ignore */ }
    } catch (e) {
      // keep the debugger usable even if network hooks fail
    }
  }

  function buildNet() {
    var out = [];
    var docUrl = String(location.href);
    try {
      var navs = performance.getEntriesByType ? performance.getEntriesByType("navigation") : [];
      var nav = navs && navs.length ? navs[0] : null;
      if (nav) {
        out.push({ kind: "doc", method: "GET", url: docUrl, status: 200, type: "document",
                   size: nav.transferSize || nav.encodedBodySize || 0,
                   duration: nav.duration || 0, start: 0, ts: Date.now() });
      }
    } catch (e) { /* ignore */ }
    if (!out.length) {
      out.push({ kind: "doc", method: "GET", url: docUrl, status: 200, type: "document",
                 size: 0, duration: 0, start: 0, ts: Date.now() });
    }
    var capturedUrls = {};
    try {
      for (var i = 0; i < netCaptured.length; i++) {
        var c = netCaptured[i];
        out.push(c);
        capturedUrls[c.url] = 1;
      }
    } catch (e) { /* ignore */ }
    // one-shot scan of resource timing: catches everything loaded before the observer existed
    try {
      var res = performance.getEntriesByType ? performance.getEntriesByType("resource") : [];
      for (var j = 0; j < res.length && j < 150; j++) {
        var r = res[j];
        if (!r || !r.name) { continue; }
        var name = String(r.name);
        var typ = String(r.initiatorType || "resource");
        if ((typ === "fetch" || typ === "xmlhttprequest") && capturedUrls[name]) {
          continue;
        }
        out.push({ kind: "res", method: "GET", url: name, status: 200, type: typ,
                   size: r.transferSize || r.encodedBodySize || 0,
                   duration: r.duration || 0, start: r.startTime || 0, fromPerf: true });
      }
    } catch (e) { /* ignore */ }
    // newest first, cap
    out.sort(function (a, b) {
      return (b.start || 0) - (a.start || 0);
    });
    if (out.length > 300) {
      out = out.slice(0, 300);
    }
    return { url: docUrl, entries: out };
  }

  // ---- DOM tree snapshot + node inspection --------------------------------

  var SELF_CLOSING = {
    img: 1, br: 1, hr: 1, input: 1, meta: 1, link: 1, source: 1, area: 1,
    base: 1, col: 1, embed: 1, param: 1, track: 1, wbr: 1
  };

  function buildDom() {
    var out = [];
    var MAX = 900;
    function walk(el, depth, path) {
      if (out.length >= MAX) {
        return;
      }
      var tag = String(el.tagName || "").toLowerCase();
      if (!tag) {
        return;
      }
      var attrs = [];
      try {
        var at = el.attributes || [];
        for (var a = 0; a < at.length && a < 8; a++) {
          var v = String(at[a].value || "").replace(/\s+/g, " ");
          if (v.length > 70) {
            v = v.slice(0, 70) + "…";
          }
          attrs.push([String(at[a].name), v]);
        }
        if (at.length > 8) {
          attrs.push(["…", "+" + (at.length - 8)]);
        }
      } catch (e) { /* ignore */ }
      out.push({ p: path, d: depth, k: "el", tag: tag, attrs: attrs, sc: SELF_CLOSING[tag] ? 1 : 0 });
      if (SELF_CLOSING[tag]) {
        return;
      }
      var kids;
      try {
        kids = el.childNodes || [];
      } catch (e) {
        return;
      }
      var ec = 0;
      for (var i = 0; i < kids.length && out.length < MAX; i++) {
        var k = kids[i];
        if (!k) {
          continue;
        }
        if (k.nodeType === 1) {
          var childPath = path === "" ? String(ec) : path + "/" + ec;
          ec++;
          walk(k, depth + 1, childPath);
        } else if (k.nodeType === 3) {
          var txt = String(k.nodeValue || "").replace(/\s+/g, " ").trim();
          if (txt) {
            if (txt.length > 80) {
              txt = txt.slice(0, 80) + "…";
            }
            out.push({ p: path + "/t" + i, d: depth + 1, k: "text", t: txt });
          }
        } else if (k.nodeType === 8) {
          var c = String(k.nodeValue || "").trim();
          if (c) {
            if (c.length > 70) {
              c = c.slice(0, 70) + "…";
            }
            out.push({ p: path + "/c" + i, d: depth + 1, k: "comment", t: c });
          }
        }
      }
    }
    try {
      if (document.documentElement) {
        walk(document.documentElement, 0, "");
      }
    } catch (e) { /* ignore */ }
    return {
      url: String(location.href),
      title: String(document.title || ""),
      total: out.length,
      truncated: out.length >= MAX,
      nodes: out
    };
  }

  function resolveEl(path) {
    var p = String(path == null ? "" : path);
    if (p === "") {
      return document.documentElement;
    }
    var parts = p.split("/");
    var el = document.documentElement;
    for (var i = 0; i < parts.length; i++) {
      if (!/^\d+$/.test(parts[i])) {
        return null;
      }
      var idx = parseInt(parts[i], 10);
      var kids = el.childNodes || [];
      var ec = 0;
      var found = null;
      for (var j = 0; j < kids.length; j++) {
        if (kids[j] && kids[j].nodeType === 1) {
          if (ec === idx) {
            found = kids[j];
            break;
          }
          ec++;
        }
      }
      if (!found) {
        return null;
      }
      el = found;
    }
    return el;
  }

  var COMPUTED_PROPS = [
    "display", "position", "width", "height", "top", "left", "right", "bottom",
    "margin-top", "margin-right", "margin-bottom", "margin-left",
    "padding-top", "padding-right", "padding-bottom", "padding-left",
    "color", "background-color", "font-family", "font-size", "font-weight",
    "line-height", "text-align", "border", "border-radius", "opacity",
    "overflow", "z-index", "flex-direction", "justify-content", "align-items"
  ];

  function collectRules(list, el, out, depth) {
    if (!list || depth > 4) {
      return;
    }
    for (var i = 0; i < list.length; i++) {
      if (out.length >= 20) {
        return;
      }
      var r = list[i];
      if (!r) {
        continue;
      }
      try {
        if (r.selectorText != null) {
          var matched = false;
          try {
            matched = el.matches(r.selectorText);
          } catch (e) {
            matched = false;
          }
          if (matched) {
            var css = "";
            try {
              css = r.style ? String(r.style.cssText || "") : "";
            } catch (e2) { /* ignore */ }
            if (css) {
              out.push({ s: String(r.selectorText), c: css });
            }
          }
        } else if (r.cssRules) {
          collectRules(r.cssRules, el, out, depth + 1);
        }
      } catch (e3) { /* a rule can throw in odd stylesheets */ }
    }
  }

  function inspectNode(path) {
    var el = resolveEl(path);
    if (!el) {
      return { ok: false, reason: "节点已不存在（页面可能已刷新）" };
    }
    var tag = String(el.tagName || "").toLowerCase();
    var attrs = [];
    try {
      var at = el.attributes || [];
      for (var i = 0; i < at.length; i++) {
        attrs.push([String(at[i].name), String(at[i].value || "")]);
      }
    } catch (e) { /* ignore */ }
    var inline = "";
    try {
      inline = String(el.getAttribute("style") || "");
    } catch (e) { /* ignore */ }
    var rules = [];
    try {
      var sheets = document.styleSheets || [];
      for (var s = 0; s < sheets.length && rules.length < 20; s++) {
        var rs = null;
        try {
          rs = sheets[s].cssRules;
        } catch (e) {
          continue; // cross-origin stylesheet
        }
        collectRules(rs, el, rules, 0);
      }
    } catch (e) { /* ignore */ }
    var computed = [];
    try {
      var cs = window.getComputedStyle(el);
      if (cs) {
        for (var p = 0; p < COMPUTED_PROPS.length; p++) {
          var name = COMPUTED_PROPS[p];
          var val = "";
          try {
            val = String(cs.getPropertyValue(name) || "");
          } catch (e) { /* ignore */ }
          if (val && val !== "none" && val !== "normal" && val !== "auto" && val !== "0px") {
            computed.push([name, val]);
          }
        }
      }
    } catch (e) { /* ignore */ }
    var html = "";
    try {
      html = String(el.outerHTML || "");
      if (html.length > 600) {
        html = html.slice(0, 600) + "…";
      }
    } catch (e) { /* ignore */ }
    var id = "";
    var cls = "";
    try {
      id = String(el.getAttribute("id") || "");
      cls = typeof el.className === "string" ? el.className : "";
    } catch (e) { /* ignore */ }
    return {
      ok: true, tag: tag, id: id, cls: cls, path: String(path == null ? "" : path),
      attrs: attrs, inline: inline, rules: rules, computed: computed, html: html
    };
  }

  // ---- storage / application data -----------------------------------------

  function readStorage() {
    var out = {
      local: [], session: [], cookies: [],
      info: {
        url: String(location.href),
        title: String(document.title || ""),
        ua: String(navigator.userAgent || ""),
        viewport: String(window.innerWidth || 0) + " × " + String(window.innerHeight || 0),
        origin: String(location.origin || ""),
        referrer: String(document.referrer || "")
      }
    };
    try {
      for (var i = 0; i < localStorage.length && i < 120; i++) {
        var k = localStorage.key(i);
        var v = String(localStorage.getItem(k));
        if (v.length > 240) {
          v = v.slice(0, 240) + "…";
        }
        out.local.push([String(k), v]);
      }
    } catch (e) { /* storage disabled */ }
    try {
      for (var j = 0; j < sessionStorage.length && j < 120; j++) {
        var sk = sessionStorage.key(j);
        var sv = String(sessionStorage.getItem(sk));
        if (sv.length > 240) {
          sv = sv.slice(0, 240) + "…";
        }
        out.session.push([String(sk), sv]);
      }
    } catch (e2) { /* ignore */ }
    try {
      var raw = String(document.cookie || "");
      if (raw) {
        var parts = raw.split(";");
        for (var c = 0; c < parts.length && c < 80; c++) {
          var item = parts[c].trim();
          if (!item) {
            continue;
          }
          var eq = item.indexOf("=");
          var cn = eq >= 0 ? item.slice(0, eq) : item;
          var cv = eq >= 0 ? item.slice(eq + 1) : "";
          if (cv.length > 200) {
            cv = cv.slice(0, 200) + "…";
          }
          out.cookies.push([cn, cv]);
        }
      }
    } catch (e3) { /* ignore */ }
    return out;
  }

  // ---- sources: scripts + stylesheets -------------------------------------

  function listSources() {
    var items = [];
    var htmlLen = 0;
    try {
      htmlLen = document.documentElement ? String(document.documentElement.outerHTML || "").length : 0;
    } catch (e) { /* ignore */ }
    items.push({ i: 0, name: "页面 HTML (document)", kind: "html", size: htmlLen });
    try {
      var scripts = document.querySelectorAll("script");
      for (var i = 0; i < scripts.length && items.length < 80; i++) {
        var s = scripts[i];
        var src = "";
        try {
          src = String(s.src || "");
        } catch (e) { /* ignore */ }
        if (src) {
          items.push({ i: items.length, name: src, kind: "js", size: 0, remote: true });
        } else {
          var t = String(s.textContent || "");
          if (t.trim()) {
            items.push({ i: items.length, name: "内联脚本 #" + (items.length), kind: "js",
                         size: t.length, inline: true });
          }
        }
      }
    } catch (e) { /* ignore */ }
    try {
      var links = document.querySelectorAll("link");
      for (var l = 0; l < links.length && items.length < 100; l++) {
        var rel = "";
        try {
          rel = String(links[l].rel || "").toLowerCase();
        } catch (e) { /* ignore */ }
        if (rel.indexOf("stylesheet") >= 0) {
          var href = "";
          try {
            href = String(links[l].href || "");
          } catch (e2) { /* ignore */ }
          if (href) {
            items.push({ i: items.length, name: href, kind: "css", size: 0, remote: true });
          }
        }
      }
    } catch (e3) { /* ignore */ }
    return { url: String(location.href), items: items };
  }

  function sourceText(i, done) {
    var idx = parseInt(i, 10) || 0;
    try {
      if (idx === 0) {
        var html = String(document.documentElement ? document.documentElement.outerHTML : "");
        done({ ok: true, name: "页面 HTML (document)", kind: "html", text: html });
        return;
      }
    } catch (e) { /* ignore */ }
    // recompute the list so index -> element mapping is deterministic
    var list = [];
    try {
      var els = [];
      var scripts = document.querySelectorAll("script");
      for (var s = 0; s < scripts.length; s++) {
        els.push({ el: scripts[s], kind: "js", src: String(scripts[s].src || "") });
      }
      var links = document.querySelectorAll("link");
      for (var l = 0; l < links.length; l++) {
        var rel = "";
        try {
          rel = String(links[l].rel || "").toLowerCase();
        } catch (e) { /* ignore */ }
        if (rel.indexOf("stylesheet") >= 0) {
          els.push({ el: links[l], kind: "css", src: String(links[l].href || "") });
        }
      }
      // mirror listSources order (scripts with text only for inline)
      var order = [];
      for (var a = 0; a < els.length; a++) {
        if (els[a].kind === "js") {
          if (els[a].src || String(els[a].el.textContent || "").trim()) {
            order.push(els[a]);
          }
        } else {
          order.push(els[a]);
        }
      }
      list = order;
    } catch (e2) { /* ignore */ }
    var target = list[idx - 1];
    if (!target) {
      done({ ok: false, text: "找不到该源文件" });
      return;
    }
    try {
      if (!target.src) {
        var t = String(target.el.textContent || "");
        done({ ok: true, name: target.kind === "js" ? ("内联脚本 #" + idx) : ("内联样式 #" + idx),
               kind: target.kind, text: t });
        return;
      }
    } catch (e3) { /* ignore */ }
    // external: try fetch (works when same-origin or CORS allowed)
    try {
      target.el.ownerDocument; // touch
      var url = target.src;
      var f = (window.wrappedJSObject && window.wrappedJSObject.fetch)
          ? window.wrappedJSObject.fetch.bind(window.wrappedJSObject) : window.fetch;
      if (!f) {
        done({ ok: false, name: url, kind: target.kind, text: "无法读取跨域资源：" + url });
        return;
      }
      var pr = f(url, { credentials: "same-origin" });
      if (pr && typeof pr.then === "function") {
        pr.then(function (resp) {
          if (!resp || (resp.status && resp.status >= 400)) {
            done({ ok: false, name: url, kind: target.kind,
                   text: "读取失败（HTTP " + (resp ? resp.status : "?") + "）：" + url });
            return;
          }
          return resp.text().then(function (txt) {
            done({ ok: true, name: url, kind: target.kind, text: String(txt || "") });
          });
        }, function () {
          done({ ok: false, name: url, kind: target.kind,
                 text: "跨域资源无法在页面内读取（可能没有 CORS 头）：\n" + url });
        });
      } else {
        done({ ok: false, name: url, kind: target.kind, text: "无法读取：" + url });
      }
    } catch (e4) {
      done({ ok: false, name: target.src, kind: target.kind,
             text: "读取失败：" + String((e4 && e4.message) || e4) });
    }
  }

  // ---- evaluate JS in the page's real global scope ------------------------

  function formatResult(v) {
    try {
      if (v === undefined) {
        return "undefined";
      }
      if (typeof v === "string") {
        return v;
      }
      return safeStr(v);
    } catch (e) {
      return "[unserializable result]";
    }
  }

  function evalInPage(code) {
    var t = window.wrappedJSObject || window;
    // The runner is compiled in the content-script sandbox (not subject to the page's
    // script-src CSP). `with (__wdw)` resolves bare identifiers against the page window, so
    // `document`, `location`, page functions and page globals all behave like a real console.
    // `eval(code)` is direct eval so the `with` scope is in effect for the evaluated code.
    try {
      var runner = new Function("__wdw", "code", "with (__wdw) { return eval(code); }");
      var val = runner(t, String(code));
      return { ok: true, value: formatResult(val) };
    } catch (e1) {
      // Some sandbox configs block the Function constructor; fall back to page eval.
      try {
        var src = "(function(){try{return JSON.stringify({ok:true,value:String((0,eval)(" +
            JSON.stringify(String(code)) + "))});}catch(e){return JSON.stringify({ok:false,value:String((e&&e.stack)||e)});}})()";
        var raw = t.eval(src);
        var out = JSON.parse(String(raw));
        return { ok: !!out.ok, value: String(out.value) };
      } catch (e2) {
        return { ok: false, value: String((e2 && e2.stack) || e2) };
      }
    }
  }

  // ---- command dispatch ----------------------------------------------------

  function reply(id, ok, value) {
    send({ type: "reply", id: id, ok: !!ok, value: String(value == null ? "" : value), ts: Date.now() });
  }

  function onCommand(msg) {
    try {
      if (!msg || typeof msg !== "object") {
        return;
      }
      var id = msg.id;
      if (msg.cmd === "eval") {
        var r = evalInPage(msg.code);
        send({
          type: "result",
          id: id,
          ok: !!r.ok,
          value: String(r.value),
          ts: Date.now()
        });
      } else if (msg.cmd === "ping") {
        send({ type: "pong", id: id });
      } else if (msg.cmd === "dom") {
        reply(id, true, JSON.stringify(buildDom()));
      } else if (msg.cmd === "styles") {
        reply(id, true, JSON.stringify(inspectNode(msg.path)));
      } else if (msg.cmd === "net") {
        reply(id, true, JSON.stringify(buildNet()));
      } else if (msg.cmd === "storage") {
        reply(id, true, JSON.stringify(readStorage()));
      } else if (msg.cmd === "sources") {
        reply(id, true, JSON.stringify(listSources()));
      } else if (msg.cmd === "source") {
        sourceText(msg.index, function (res) {
          reply(id, !!res.ok, JSON.stringify(res));
        });
      }
    } catch (e) {
      try {
        reply(msg && msg.id, false, JSON.stringify({ ok: false, reason: String((e && e.message) || e) }));
      } catch (e2) { /* ignore */ }
    }
  }

  // ---- native port lifecycle ----------------------------------------------

  function connect() {
    if (closed || port) {
      return;
    }
    try {
      var p = browser.runtime.connectNative("webdebug");
      p.onMessage.addListener(onCommand);
      p.onDisconnect.addListener(function () {
        if (port === p) {
          port = null;
        }
        if (!closed) {
          setTimeout(connect, 900);
        }
      });
      port = p;
      send({
        type: "ready",
        url: String(location.href),
        title: String(document.title || ""),
        ua: String(navigator.userAgent || "")
      });
    } catch (e) {
      port = null;
      if (!closed) {
        setTimeout(connect, 1200);
      }
    }
  }

  window.addEventListener("pagehide", function () {
    closed = true;
  }, true);

  hookConsole();
  hookNetwork();
  connect();
})();
