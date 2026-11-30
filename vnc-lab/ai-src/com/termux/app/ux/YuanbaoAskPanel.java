package com.termux.app.ux;

import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.webkit.CookieManager;
import android.webkit.ConsoleMessage;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import java.io.File;
import java.io.FileWriter;
import java.lang.reflect.Method;
import java.net.URLEncoder;

/**
 * Headless Yuanbao AI bridge. No UI at all: selecting text in the terminal
 * and choosing the menu entry sends the question to a background WebView
 * engine, and the AI answer is printed directly into the current terminal
 * session. The engine stays alive, so asking again continues the same
 * conversation (context preserved).
 */
public final class YuanbaoAskPanel {

    private static final String TAG = "YuanbaoAskPanel";

    /** Public agent chat forwarded from yuanbao.tencent.com home page. */
    private static final String CHAT_URL = "https://yuanbao.tencent.com/chat/naQivTmsDa";

    /** Poll interval while waiting for the answer, ms. */
    private static final long POLL_MS = 1200L;
    /** How many stable polls in a row mean the answer stream is finished. */
    private static final int STABLE_NEEDED = 3;
    /** Hard timeout for one question, ms. */
    private static final long TIMEOUT_MS = 75000L;

    private static WebView sWeb;
    private static Handler sMain;
    private static boolean sEngineReady = false;
    private static boolean sBusy = false;
    private static boolean sSendFallbackTried = false;
    /** TermuxActivity reference kept for terminal writes (engine is a singleton anyway). */
    private static android.app.Activity sActivity;

    private static String sSnapshot = "";
    private static int sStable = 0;
    private static long sDeadline = 0L;
    private static int sAskSeq = 0;

    private YuanbaoAskPanel() {
    }

    private static void marker(Context ctx, String msg) {
        try {
            File f = new File(ctx.getFilesDir(), "yuanbao_marker.txt");
            FileWriter fw = new FileWriter(f, true);
            fw.write(new java.util.Date() + " " + msg + "\n");
            fw.close();
        } catch (Throwable ignored) {
        }
    }

    /** Entry point used by the text selection menu. Keeps previous signature. */
    public static void show(Context ctx, String question) {
        try {
            if (ctx instanceof android.app.Activity) {
                sActivity = (android.app.Activity) ctx;
            }
            if (sBusy) {
                writeTerm(ctx, "--- yuanbao: still working on previous question, please wait ---");
                return;
            }
            sBusy = true;
            if (sMain == null) {
                sMain = new Handler(Looper.getMainLooper());
            }
            String q = question == null ? "" : question.trim();
            if (q.length() == 0) {
                writeTerm(ctx, "--- yuanbao: empty selection ---");
                sBusy = false;
                return;
            }
            if (q.length() > 1200) {
                q = q.substring(0, 1200);
            }
            sAskSeq++;
            int seq = sAskSeq;
            final String fq = q;
            final int fseq = seq;
            writeTerm(ctx, "--- yuanbao [" + seq + "] asking: " + oneLine(fq));
            marker(ctx, "ask#" + seq + " engine=" + sEngineReady + " q=" + oneLine(fq));
            if (sEngineReady && sWeb != null) {
                // Follow-up question: inject into the existing page to keep context.
                sMain.post(new Runnable() {
                    public void run() {
                        sendFollowUp(fseq, fq);
                    }
                });
            } else {
                // First question: load the auto-send URL.
                final Context fctx = ctx;
                sMain.post(new Runnable() {
                    public void run() {
                        startEngine(fctx.getApplicationContext(), fq, fseq);
                    }
                });
            }
        } catch (Throwable t) {
            sBusy = false;
            marker(ctx, "show-failed " + t);
        }
    }

    private static String oneLine(String s) {
        return s.replace("\r", " ").replace("\n", " ");
    }

    /** Create the invisible WebView engine and fire the first auto-send URL. */
    private static void startEngine(Context appCtx, String question, final int seq) {
        try {
            Context hostCtx = sActivity != null ? sActivity : appCtx;
            sMain = new Handler(Looper.getMainLooper());
            WebView w = new WebView(hostCtx);
            sWeb = w;
            WebSettings st = w.getSettings();
            st.setJavaScriptEnabled(true);
            st.setDomStorageEnabled(true);
            st.setDatabaseEnabled(true);
            // Keep images ON: risk-control SDKs use image beacons for device
            // fingerprinting; blocking them breaks guid/qimei initialization.
            st.setBlockNetworkImage(false);
            st.setAllowFileAccess(true);
            st.setLoadWithOverviewMode(true);
            st.setUseWideViewPort(true);
            st.setSupportZoom(false);
            st.setMediaPlaybackRequiresUserGesture(false);
            st.setJavaScriptCanOpenWindowsAutomatically(false);
            st.setSupportMultipleWindows(false);
            try {
                st.setUserAgentString("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                        + "(KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36");
            } catch (Throwable ignored) {
            }
            CookieManager cm = CookieManager.getInstance();
            cm.setAcceptCookie(true);
            try {
                cm.setAcceptThirdPartyCookies(w, true);
            } catch (Throwable ignored) {
            }

            w.setWebChromeClient(new WebChromeClient() {
                @Override
                public boolean onConsoleMessage(ConsoleMessage m) {
                    try {
                        String t = m == null ? "" : m.message();
                        if (t == null || t.length() == 0) {
                            return false;
                        }
                        // Filter noise: generic errors flood the marker file.
                        if (t.startsWith("Error") || t.contains("[object")
                                || t.startsWith("quill") || t.startsWith("Fetch API")) {
                            return false;
                        }
                        if (t.length() > 300) {
                            t = t.substring(0, 300);
                        }
                        marker(appCtxDebug(), "console: " + t);
                    } catch (Throwable ignored) {
                    }
                    return false;
                }
            });

            w.setWebViewClient(new WebViewClient() {
                @Override
                public void onPageFinished(WebView view, String url) {
                    marker(appCtxDebug(), "page-finished " + url);
                    try {
                        CookieManager.getInstance().flush();
                    } catch (Throwable ignored) {
                    }
                    if (!sEngineReady) {
                        sEngineReady = true;
                        // Wait a moment for the SPA to settle, then arm the poller.
                        sMain.postDelayed(new Runnable() {
                            public void run() {
                                beginPolling(seq);
                            }
                        }, 2500L);
                    }
                }
            });

            String url = CHAT_URL + "?prompt=" + URLEncoder.encode(question, "UTF-8") + "&autoSend=1";
            marker(appCtxDebug(), "load " + url);
            w.loadUrl(url);
            sDeadline = System.currentTimeMillis() + TIMEOUT_MS;
            schedulePoll();
        } catch (Throwable t) {
            sBusy = false;
            Context c = appCtxDebug();
            marker(c, "startEngine-failed " + t);
            writeTerm(c, "--- yuanbao failed: " + t + " ---");
        }
    }

    /** Remember an app context for later writes from callbacks. */
    private static Context sAppCtxRef;

    private static Context appCtxDebug() {
        return sAppCtxRef != null ? sAppCtxRef : sActivity;
    }

    /** Follow-up: fill the quill editor and click send, page stays alive. */
    private static void sendFollowUp(final int seq, final String q) {
        try {
            sSnapshot = "";
            sStable = 0;
            sDeadline = System.currentTimeMillis() + TIMEOUT_MS;
            String esc = q.replace("\\", "\\\\").replace("\"", "\\\"")
                    .replace("\n", "\\n").replace("\r", "");
            String js = "(function(){try{var ed=document.querySelector('div.ql-editor');"
                    + "if(!ed){return 'no-editor';}"
                    + "ed.focus();"
                    + "var dt=new DataTransfer();dt.setData('text/plain','" + esc + "');"
                    + "var ev=new ClipboardEvent('paste',{clipboardData:dt,bubbles:true,cancelable:true});"
                    + "ed.dispatchEvent(ev);"
                    + "return 'ok';}catch(e){return 'err:'+e;}})();";
            sWeb.evaluateJavascript(js, new android.webkit.ValueCallback<String>() {
                @Override
                public void onReceiveValue(String v) {
                    Context c = appCtxDebug();
                    marker(c, "followup#" + seq + " -> " + v);
                    if (v != null && v.contains("no-editor")) {
                        // Page was navigated away or lost: rebuild engine with autoSend.
                        sEngineReady = false;
                        try {
                            sWeb.destroy();
                        } catch (Throwable ignored) {
                        }
                        sWeb = null;
                        String qq = q;
                        startEngine(c, qq, seq);
                        return;
                    }
                    if (v != null && v.contains("\"ok\"")) {
                        // Give the editor binding a beat, then click send.
                        sMain.postDelayed(new Runnable() {
                            public void run() {
                                clickSend();
                                beginPolling(seq);
                            }
                        }, 800L);
                    } else {
                        beginPolling(seq);
                    }
                }
            });
        } catch (Throwable t) {
            marker(appCtxDebug(), "followup-failed " + t);
            beginPolling(seq);
        }
    }

    private static void clickSend() {
        try {
            String js = "(function(){try{"
                    + "var sels=['button[class*=\"send\"]','[class*=\"send\" i] .send-btn','.send-btn','button[aria-label*=\"send\" i]'];"
                    + "for(var i=0;i<sels.length;i++){var b=document.querySelector(sels[i]);"
                    + "if(b){b.click();return 'clicked:'+i;}}"
                    + "var ed=document.querySelector('div.ql-editor');"
                    + "if(ed){var kd=new KeyboardEvent('keydown',{key:'Enter',code:'Enter',keyCode:13,which:13,bubbles:true});"
                    + "ed.dispatchEvent(kd);return 'enter';}"
                    + "return 'no-btn';}catch(e){return 'err:'+e;}})();";
            sWeb.evaluateJavascript(js, new android.webkit.ValueCallback<String>() {
                @Override
                public void onReceiveValue(String v) {
                    marker(appCtxDebug(), "clickSend -> " + v);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    /** Start polling the last markdown container until text becomes stable. */
    private static void beginPolling(final int seq) {
        sSnapshot = "";
        sStable = 0;
        sSendFallbackTried = false;
        sDeadline = System.currentTimeMillis() + TIMEOUT_MS;
        schedulePoll();
    }

    private static void schedulePoll() {
        if (sMain == null) {
            sBusy = false;
            return;
        }
        sMain.postDelayed(new Runnable() {
            public void run() {
                pollOnce();
            }
        }, POLL_MS);
    }

    private static void pollOnce() {
        final Context c = appCtxDebug();
        try {
            if (sWeb == null || !sEngineReady) {
                if (System.currentTimeMillis() > sDeadline) {
                    finish(c, null, "timeout before page ready");
                } else {
                    schedulePoll();
                }
                return;
            }
            if (!sSendFallbackTried) {
                sSendFallbackTried = true;
                sMain.postDelayed(new Runnable() {
                    public void run() {
                        checkAutoSent();
                    }
                }, 6000L);
            }
            String js = "(function(){try{"
                    + "var nodes=document.querySelectorAll('.hyc-common-markdown,[class*=\"agent-chat__answer\"] [class*=\"markdown\"],[class*=\"agent-chat__answer\"]');"
                    + "if(!nodes.length)return '';"
                    + "var last=nodes[nodes.length-1];"
                    + "return (last.innerText||'').trim();"
                    + "}catch(e){return '';}})();";
            sWeb.evaluateJavascript(js, new android.webkit.ValueCallback<String>() {
                @Override
                public void onReceiveValue(String v) {
                    try {
                        if (System.currentTimeMillis() > sDeadline) {
                            diagThenFinish(c);
                            return;
                        }
                        String text = unquote(v);
                        if (text == null || text.length() == 0) {
                            schedulePoll();
                            return;
                        }
                        if (text.equals(sSnapshot)) {
                            sStable++;
                        } else {
                            sSnapshot = text;
                            sStable = 0;
                        }
                        if (sStable >= STABLE_NEEDED) {
                            finish(c, sSnapshot, null);
                        } else {
                            schedulePoll();
                        }
                    } catch (Throwable t) {
                        marker(c, "poll-cb-failed " + t);
                        schedulePoll();
                    }
                }
            });
        } catch (Throwable t) {
            marker(c, "poll-failed " + t);
            schedulePoll();
        }
    }

    /** Before giving up on timeout, snapshot the page state for the terminal. */
    private static void diagThenFinish(final Context c) {
        try {
            String js = "(function(){var n=document.querySelectorAll('.hyc-common-markdown').length;"
                    + "var e=document.querySelector('div.ql-editor');"
                    + "var b=document.querySelector('[class*=\"send\"]');"
                    + "return 'answers='+n+' editorChars='+((e&&e.innerText)||'').trim().length"
                    + "+' sendBtn='+(b?'yes':'no');})();";
            sWeb.evaluateJavascript(js, new android.webkit.ValueCallback<String>() {
                @Override
                public void onReceiveValue(String v) {
                    String d = unquote(v);
                    marker(c, "diag " + d);
                    finish(c, null, "no answer in 75s; page: " + d
                            + " (yuanbao risk-control likely blocked the request)");
                }
            });
        } catch (Throwable t) {
            finish(c, null, "timeout");
        }
    }

    /** If autoSend never fired but the prompt sits in the editor, click send. */
    private static void checkAutoSent() {
        try {
            if (sWeb == null) {
                return;
            }
            String js = "(function(){var e=document.querySelector('div.ql-editor');"
                    + "var n=document.querySelectorAll('.hyc-common-markdown').length;"
                    + "return 'ed='+((e&&e.innerText)||'').trim().length+' md='+n;})();";
            sWeb.evaluateJavascript(js, new android.webkit.ValueCallback<String>() {
                @Override
                public void onReceiveValue(String v) {
                    String d = unquote(v);
                    marker(appCtxDebug(), "autoSend-check " + d);
                    // Prompt stuck in the editor and no answer yet: send manually.
                    if (d != null && d.contains("md=0") && !d.contains("ed=0")) {
                        marker(appCtxDebug(), "prompt stuck in editor; clicking send");
                        clickSend();
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    /** Strip the surrounding JSON quotes returned by evaluateJavascript. */
    private static String unquote(String v) {
        if (v == null) {
            return null;
        }
        String s = v.trim();
        if (s.equals("null") || s.equals("\"\"")) {
            return "";
        }
        if (s.length() >= 2 && s.charAt(0) == '"' && s.charAt(s.length() - 1) == '"') {
            s = s.substring(1, s.length() - 1);
        }
        StringBuilder sb = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch == '\\' && i + 1 < s.length()) {
                char n = s.charAt(i + 1);
                if (n == 'n') {
                    sb.append('\n');
                    i++;
                } else if (n == 't') {
                    sb.append('\t');
                    i++;
                } else if (n == '"') {
                    sb.append('"');
                    i++;
                } else if (n == '\\') {
                    sb.append('\\');
                    i++;
                } else if (n == 'u' && i + 5 < s.length()) {
                    try {
                        sb.append((char) Integer.parseInt(s.substring(i + 2, i + 6), 16));
                        i += 5;
                    } catch (NumberFormatException e) {
                        sb.append(ch);
                    }
                } else {
                    sb.append(ch);
                }
            } else {
                sb.append(ch);
            }
        }
        return sb.toString();
    }

    /** Print the answer into the current terminal session (reflection). */
    private static void finish(Context ctx, String answer, String err) {
        sBusy = false;
        try {
            if (ctx == null) {
                marker(nullSafeCtx(), "finish no-ctx");
                return;
            }
            if (err != null) {
                writeTerm(ctx, "--- yuanbao failed: " + err + " (engine kept, ask again) ---");
                return;
            }
            String a = answer == null ? "" : answer.trim();
            if (a.length() == 0) {
                writeTerm(ctx, "--- yuanbao: no answer received; check network or try again ---");
                return;
            }
            StringBuilder sb = new StringBuilder();
            sb.append("\r\n\u001b[36m--- yuanbao answer ---\u001b[0m\r\n");
            String[] lines = a.split("\n");
            for (int i = 0; i < lines.length; i++) {
                sb.append(lines[i].replace("\r", ""));
                if (i < lines.length - 1) {
                    sb.append("\r\n");
                }
            }
            sb.append("\r\n\u001b[36m--- end (select text + ask yuanbao again to follow up) ---\u001b[0m\r\n");
            writeTerm(ctx, sb.toString());
            marker(ctx, "answer#len=" + a.length());
        } catch (Throwable t) {
            marker(nullSafeCtx(), "finish-failed " + t);
        }
    }

    private static Context nullSafeCtx() {
        return sAppCtxRef;
    }

    /** Write bytes into the current TerminalSession via reflection. */
    private static void writeTerm(Context ctx, String text) {
        try {
            android.app.Activity act = sActivity;
            if (act == null && ctx instanceof android.app.Activity) {
                act = (android.app.Activity) ctx;
            }
            if (act == null) {
                return;
            }
            if (sAppCtxRef == null) {
                sAppCtxRef = act.getApplicationContext();
            }
            Class<?> taCls = Class.forName("com.termux.app.TermuxActivity");
            Method cur = taCls.getMethod("getCurrentSession");
            Object session = cur.invoke(act);
            if (session == null) {
                marker(act, "writeTerm: session null");
                return;
            }
            Class<?> tsCls = session.getClass();
            Method wr = null;
            for (Method m : tsCls.getMethods()) {
                Class<?>[] ps = m.getParameterTypes();
                if (m.getName().equals("write") && ps.length == 3
                        && ps[0] == byte[].class && ps[1] == int.class && ps[2] == int.class) {
                    wr = m;
                    break;
                }
            }
            if (wr == null) {
                marker(act, "writeTerm: no write(byte[],int,int) method");
                return;
            }
            byte[] data = text.getBytes("UTF-8");
            wr.invoke(session, data, 0, data.length);
        } catch (Throwable t) {
            try {
                marker(ctx, "writeTerm-failed " + t);
            } catch (Throwable ignored) {
            }
        }
    }
}
