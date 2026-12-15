package com.termux.app.ux;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.BackgroundColorSpan;
import android.text.style.ClickableSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoRuntime;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.WebExtension;

import java.lang.ref.WeakReference;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * In-app web debugger ("F12") for the embedded GeckoView browser, shown as a floating window.
 *
 * <p>The bundled WebExtension {@code webdebug@termux.app} (assets/webdebug/) injects a content
 * script at document_start into every page. The script connects to native with
 * {@code browser.runtime.connectNative("webdebug")}; because the extension declares
 * {@code geckoViewAddons} + {@code nativeMessagingFromContent}, GeckoView routes that port
 * through {@link org.mozilla.geckoview.WebExtension.MessageDelegate} and the port's sender
 * carries the {@link GeckoSession}, giving one debug channel per tab.
 *
 * <p>The floating window is styled after desktop DevTools (Chinese) with five tabs:
 * 元素 (DOM tree + CSS rules/computed styles), 控制台 (console + JS REPL), 源代码 (scripts and
 * page HTML), 网络 (document/resources/fetch/XHR) and 应用 (storage/cookies/page info). Everything
 * runs on-device through the content-script bridge — no desktop remote debugging.
 */
public final class UxWebDebug {

    private static final String TAG = "UXWEBDEBUG";
    private static final int MAX_LOGS = 500;
    private static final int MAX_NET = 200;

    private static final Object LOCK = new Object();
    private static final IdentityHashMap<GeckoSession, Channel> CHANNELS = new IdentityHashMap<>();
    private static final List<Panel> PANELS = new ArrayList<>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final AtomicInteger NEXT_ID = new AtomicInteger(1);
    private static final HashMap<Integer, Reply> PENDING = new HashMap<Integer, Reply>();

    /** Extension object once installed; needed to bind the per-session message delegate. */
    private static volatile WebExtension sExt;
    /** Live GeckoSessions whose WebExtension.SessionController should receive our delegate. */
    private static final List<WeakReference<GeckoSession>> SESSIONS = new ArrayList<>();
    private static final WebExtension.MessageDelegate DELEGATE = new WebExtension.MessageDelegate() {
        @Override
        public void onConnect(final WebExtension.Port port) {
            handleConnect(port);
        }
    };

    private UxWebDebug() {
    }

    // ------------------------------------------------------------------ data

    public static final class Entry {
        public final String level;
        public final String text;

        public Entry(String level, String text) {
            this.level = level;
            this.text = text == null ? "" : text;
        }
    }

    static final class Channel {
        final GeckoSession session;
        volatile WebExtension.Port port;
        volatile String url = "";
        final ArrayDeque<Entry> logs = new ArrayDeque<Entry>();
        /** Network entries, newest first (raw JSON objects from the content script). */
        final ArrayList<JSONObject> net = new ArrayList<JSONObject>();

        Channel(GeckoSession session) {
            this.session = session;
        }
    }

    interface Reply {
        void onReply(boolean ok, String value);
    }

    // ------------------------------------------------------------------ install

    /** Install the bundled extension and listen for its native debug ports. */
    public static void install(final GeckoRuntime rt) {
        try {
            rt.getWebExtensionController()
                    .installBuiltIn("resource://android/assets/webdebug/")
                    .accept(new GeckoResult.Consumer<WebExtension>() {
                        public void accept(final WebExtension ext) {
                            Log.i(TAG, "installed " + ext.id + " " + ext.location);
                            sExt = ext;
                            try {
                                // Session-less sender (background page) path.
                                ext.setMessageDelegate(DELEGATE, "webdebug");
                            } catch (Throwable t) {
                                Log.e(TAG, "delegate err", t);
                            }
                            bindPendingSessions();
                        }
                    }, new GeckoResult.Consumer<Throwable>() {
                        public void accept(Throwable e) {
                            Log.e(TAG, "install failed", e);
                        }
                    });
        } catch (Throwable t) {
            Log.e(TAG, "install err", t);
        }
    }

    /**
     * Register our native message delegate on a session's WebExtension controller. Content-script
     * ports carry a GeckoSession, and GeckoView looks the delegate up per session (not on the
     * extension object), so this must be called for every session/tab.
     */
    public static void bindSession(final GeckoSession session) {
        if (session == null) {
            return;
        }
        WebExtension ext = sExt;
        synchronized (LOCK) {
            boolean known = false;
            Iterator<WeakReference<GeckoSession>> it = SESSIONS.iterator();
            while (it.hasNext()) {
                GeckoSession s = it.next().get();
                if (s == null) {
                    it.remove();
                } else if (s == session) {
                    known = true;
                }
            }
            if (!known) {
                SESSIONS.add(new WeakReference<GeckoSession>(session));
            }
        }
        if (ext != null) {
            applySessionDelegate(ext, session);
        }
    }

    private static void bindPendingSessions() {
        WebExtension ext = sExt;
        if (ext == null) {
            return;
        }
        List<GeckoSession> live = new ArrayList<GeckoSession>();
        synchronized (LOCK) {
            Iterator<WeakReference<GeckoSession>> it = SESSIONS.iterator();
            while (it.hasNext()) {
                GeckoSession s = it.next().get();
                if (s == null) {
                    it.remove();
                } else {
                    live.add(s);
                }
            }
        }
        for (GeckoSession s : live) {
            applySessionDelegate(ext, s);
        }
    }

    private static void applySessionDelegate(WebExtension ext, GeckoSession session) {
        try {
            session.getWebExtensionController().setMessageDelegate(ext, DELEGATE, "webdebug");
            Log.i(TAG, "bound session delegate");
        } catch (Throwable t) {
            Log.e(TAG, "bind session err", t);
        }
    }

    private static void handleConnect(final WebExtension.Port port) {
        try {
            WebExtension.MessageSender sender = port.sender;
            final GeckoSession session = sender == null ? null : sender.session;
            final String url = sender == null || sender.url == null ? "" : sender.url;
            Log.i(TAG, "connect session=" + (session != null) + " url=" + url);
            if (session == null) {
                try {
                    port.disconnect();
                } catch (Throwable ignored) {
                }
                return;
            }
            final Channel ch;
            synchronized (LOCK) {
                Channel c = CHANNELS.get(session);
                if (c == null) {
                    c = new Channel(session);
                    CHANNELS.put(session, c);
                }
                ch = c;
                if (ch.port != null && ch.port != port) {
                    try {
                        ch.port.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
                ch.port = port;
                ch.url = url;
            }
            port.setDelegate(new WebExtension.PortDelegate() {
                @Override
                public void onPortMessage(Object message, WebExtension.Port p) {
                    handlePortMessage(ch, message);
                }

                @Override
                public void onDisconnect(WebExtension.Port p) {
                    synchronized (LOCK) {
                        if (ch.port == p) {
                            ch.port = null;
                        }
                    }
                    Log.i(TAG, "disconnect " + ch.url);
                    dispatch(ch, new Entry("system", "调试通道已断开（页面跳转或关闭）"), true);
                }
            });
            dispatch(ch, new Entry("system", "调试通道已连接 · " + shortUrl(url)), true);
        } catch (Throwable t) {
            Log.e(TAG, "connect err", t);
        }
    }

    private static JSONObject toJson(Object message) {
        try {
            if (message instanceof JSONObject) {
                return (JSONObject) message;
            }
            if (message instanceof String) {
                return new JSONObject((String) message);
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static void handlePortMessage(Channel ch, Object message) {
        try {
            JSONObject o = toJson(message);
            if (o == null) {
                return;
            }
            String type = o.optString("type", "");
            if ("log".equals(type)) {
                String level = o.optString("level", "log");
                String text = o.optString("text", "");
                dispatch(ch, new Entry(level, text), false);
            } else if ("result".equals(type)) {
                boolean ok = o.optBoolean("ok", false);
                String value = o.optString("value", "");
                Entry e = ok ? new Entry("result", "← " + value) : new Entry("error", value);
                dispatch(ch, e, false);
            } else if ("ready".equals(type)) {
                String url = o.optString("url", ch.url);
                synchronized (LOCK) {
                    if (ch.url.isEmpty() || "about:blank".equals(ch.url)) {
                        ch.url = url;
                    }
                }
                dispatch(ch, new Entry("system", "页面已接入 · " + shortUrl(url)), true);
            } else if ("net".equals(type)) {
                JSONObject entry = o.optJSONObject("entry");
                if (entry != null) {
                    synchronized (LOCK) {
                        ch.net.add(0, entry);
                        while (ch.net.size() > MAX_NET) {
                            ch.net.remove(ch.net.size() - 1);
                        }
                    }
                    dispatchNet(ch);
                }
            } else if ("reply".equals(type)) {
                int id = o.optInt("id", -1);
                Reply cb;
                synchronized (LOCK) {
                    cb = PENDING.remove(Integer.valueOf(id));
                }
                if (cb != null) {
                    final boolean ok = o.optBoolean("ok", false);
                    final String value = o.optString("value", "");
                    final Reply fcb = cb;
                    MAIN.post(new Runnable() {
                        public void run() {
                            try {
                                fcb.onReply(ok, value);
                            } catch (Throwable t) {
                                Log.e(TAG, "reply err", t);
                            }
                        }
                    });
                }
            }
        } catch (Throwable t) {
            Log.e(TAG, "port msg err", t);
        }
    }

    /** Append to the channel buffer, then fan out to any panel looking at that session (main thread). */
    private static void dispatch(final Channel ch, final Entry e, final boolean stateChanged) {
        synchronized (LOCK) {
            ch.logs.addLast(e);
            while (ch.logs.size() > MAX_LOGS) {
                ch.logs.removeFirst();
            }
        }
        MAIN.post(new Runnable() {
            public void run() {
                List<Panel> copy;
                synchronized (LOCK) {
                    copy = new ArrayList<Panel>(PANELS);
                }
                for (Panel p : copy) {
                    if (p.session == ch.session) {
                        p.onEntry(e);
                        if (stateChanged) {
                            p.onState();
                        }
                    }
                }
            }
        });
    }

    private static void dispatchNet(final Channel ch) {
        MAIN.post(new Runnable() {
            public void run() {
                List<Panel> copy;
                synchronized (LOCK) {
                    copy = new ArrayList<Panel>(PANELS);
                }
                for (Panel p : copy) {
                    if (p.session == ch.session) {
                        p.onNetChanged();
                    }
                }
            }
        });
    }

    // ------------------------------------------------------------------ commands

    private static boolean sendCmd(GeckoSession session, JSONObject cmd, Reply cb) {
        if (session == null) {
            return false;
        }
        WebExtension.Port port;
        synchronized (LOCK) {
            Channel ch = CHANNELS.get(session);
            port = ch == null ? null : ch.port;
        }
        if (port == null) {
            return false;
        }
        try {
            int id = NEXT_ID.getAndIncrement();
            if (id <= 0) {
                NEXT_ID.set(2);
                id = 1;
            }
            cmd.put("id", id);
            if (cb != null) {
                synchronized (LOCK) {
                    PENDING.put(Integer.valueOf(id), cb);
                }
            }
            port.postMessage(cmd);
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "cmd send err", t);
            return false;
        }
    }

    public static boolean requestDom(GeckoSession session, Reply cb) {
        try {
            JSONObject o = new JSONObject();
            o.put("cmd", "dom");
            return sendCmd(session, o, cb);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean requestStyles(GeckoSession session, String path, Reply cb) {
        try {
            JSONObject o = new JSONObject();
            o.put("cmd", "styles");
            o.put("path", path == null ? "" : path);
            return sendCmd(session, o, cb);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean requestNet(GeckoSession session, Reply cb) {
        try {
            JSONObject o = new JSONObject();
            o.put("cmd", "net");
            return sendCmd(session, o, cb);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean requestStorage(GeckoSession session, Reply cb) {
        try {
            JSONObject o = new JSONObject();
            o.put("cmd", "storage");
            return sendCmd(session, o, cb);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean requestSources(GeckoSession session, Reply cb) {
        try {
            JSONObject o = new JSONObject();
            o.put("cmd", "sources");
            return sendCmd(session, o, cb);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean requestSource(GeckoSession session, int index, Reply cb) {
        try {
            JSONObject o = new JSONObject();
            o.put("cmd", "source");
            o.put("index", index);
            return sendCmd(session, o, cb);
        } catch (Throwable t) {
            return false;
        }
    }

    // ------------------------------------------------------------------ queries

    public static boolean isConnected(GeckoSession session) {
        if (session == null) {
            return false;
        }
        synchronized (LOCK) {
            Channel ch = CHANNELS.get(session);
            return ch != null && ch.port != null;
        }
    }

    public static String urlFor(GeckoSession session) {
        if (session == null) {
            return "";
        }
        synchronized (LOCK) {
            Channel ch = CHANNELS.get(session);
            return ch == null ? "" : ch.url;
        }
    }

    public static List<Entry> logsFor(GeckoSession session) {
        synchronized (LOCK) {
            Channel ch = session == null ? null : CHANNELS.get(session);
            if (ch == null) {
                return new ArrayList<Entry>();
            }
            return new ArrayList<Entry>(ch.logs);
        }
    }

    public static List<JSONObject> netFor(GeckoSession session) {
        synchronized (LOCK) {
            Channel ch = session == null ? null : CHANNELS.get(session);
            if (ch == null) {
                return new ArrayList<JSONObject>();
            }
            return new ArrayList<JSONObject>(ch.net);
        }
    }

    /** Run {@code code} in the page's global scope via the content-script bridge. */
    public static boolean eval(GeckoSession session, String code) {
        if (session == null) {
            return false;
        }
        WebExtension.Port port;
        synchronized (LOCK) {
            Channel ch = CHANNELS.get(session);
            port = ch == null ? null : ch.port;
        }
        if (port == null) {
            return false;
        }
        try {
            JSONObject o = new JSONObject();
            o.put("cmd", "eval");
            o.put("id", System.currentTimeMillis() & 0x7fffffff);
            o.put("code", code == null ? "" : code);
            port.postMessage(o);
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "eval send err", t);
            return false;
        }
    }

    private static void clearLogs(GeckoSession session) {
        synchronized (LOCK) {
            Channel ch = session == null ? null : CHANNELS.get(session);
            if (ch != null) {
                ch.logs.clear();
            }
        }
    }

    // ------------------------------------------------------------------ panel

    /** Callbacks from the debug panel back into the browser page. */
    public interface Host {
        GeckoSession session();

        void closePanel();
    }

    private static String shortUrl(String url) {
        if (url == null || url.isEmpty()) {
            return "about:blank";
        }
        try {
            if (url.length() > 72) {
                return url.substring(0, 69) + "…";
            }
        } catch (Throwable ignored) {
        }
        return url;
    }

    private static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    private static int colorFor(String level, int textMain, int textDim, int accent) {
        if ("error".equals(level)) {
            return UxTokens.isNight() ? 0xFFFF7A7A : 0xFFD93025;
        }
        if ("warn".equals(level)) {
            return UxTokens.isNight() ? 0xFFFFC46B : 0xFFB26A00;
        }
        if ("system".equals(level) || "debug".equals(level)) {
            return textDim;
        }
        if ("input".equals(level)) {
            return accent;
        }
        if ("result".equals(level)) {
            return UxTokens.isNight() ? 0xFF8FD18B : 0xFF1E7A34;
        }
        return textMain;
    }

    private static String humanSize(long bytes) {
        if (bytes <= 0) {
            return "—";
        }
        if (bytes < 1024) {
            return bytes + " B";
        }
        double kb = bytes / 1024.0;
        if (kb < 1024) {
            return (kb >= 100 ? String.format("%.0f", kb) : String.format("%.1f", kb)) + " KB";
        }
        double mb = kb / 1024.0;
        return (mb >= 100 ? String.format("%.0f", mb) : String.format("%.1f", mb)) + " MB";
    }

    private static String humanDuration(double ms) {
        if (ms < 0) {
            ms = 0;
        }
        if (ms < 1) {
            return String.format("%.1f ms", ms);
        }
        if (ms < 1000) {
            return String.format("%.0f ms", ms);
        }
        return String.format("%.2f s", ms / 1000.0);
    }

    /** Build the floating DevTools window; returns a full-screen transparent wrapper view. */
    public static View buildPanel(final Activity act, final Host host,
                                  final int pageBg, final int barBg, final int stroke,
                                  final int textMain, final int textDim, final int accent) {
        Panel p = new Panel(act, host, pageBg, barBg, stroke, textMain, textDim, accent);
        return p.wrapper;
    }

    private static final class Panel {
        static final int TAB_ELEMENTS = 0;
        static final int TAB_CONSOLE = 1;
        static final int TAB_SOURCES = 2;
        static final int TAB_NETWORK = 3;
        static final int TAB_APPLICATION = 4;
        static final String[] TAB_LABELS = {"元素", "控制台", "源代码", "网络", "应用"};

        final Activity act;
        final Host host;
        final GeckoSession session;
        final int pageBg;
        final int barBg;
        final int stroke;
        final int textMain;
        final int textDim;
        final int accent;

        // syntax palette (day/night)
        final int colTag;
        final int colAttr;
        final int colValue;
        final int colSel;
        final int colProp;
        final int colCssVal;
        final int colComment;
        final int colOK;
        final int colErr;
        final int colWarn;

        FrameLayout wrapper;
        LinearLayout card;
        FrameLayout.LayoutParams cardLp;
        TextView statusText;
        View dot;

        LinearLayout tabsRow;
        final TextView[] tabViews = new TextView[TAB_LABELS.length];
        final View[] tabBars = new View[TAB_LABELS.length];
        FrameLayout tabContent;
        final View[] tabPages = new View[TAB_LABELS.length];
        int currentTab = -1;

        // console
        ScrollView consoleScroll;
        LinearLayout consoleBox;
        EditText consoleInput;

        // elements
        TextView domInfo;
        ScrollView treeScroll;
        TextView treeText;
        TextView stylesTitle;
        ScrollView stylesScroll;
        TextView stylesText;
        JSONArray domNodes;
        String selectedPath;
        boolean domLoading;
        boolean stylesLoading;
        String lastStylesFor;

        // network
        LinearLayout netBox;
        TextView netSummary;
        final ArrayList<JSONObject> netShown = new ArrayList<JSONObject>();

        // sources
        ScrollView srcListScroll;
        LinearLayout srcBox;
        LinearLayout srcViewer;
        TextView srcViewerTitle;
        TextView srcViewerText;

        // application
        LinearLayout appBox;

        boolean registered;

        // minimize-to-edge (small floating bubble docked on the screen edge)
        boolean minimized;
        TextView bubble;
        FrameLayout.LayoutParams bubbleLp;
        int savedLeft;
        int savedTop;
        int savedW;
        int savedH;
        boolean trackingBubble;
        boolean bubbleMoved;
        float bubbleDownX;
        float bubbleDownY;
        int bubbleStartLeft;
        int bubbleStartTop;

        Panel(Activity act, Host host, int pageBg, int barBg, int stroke,
              int textMain, int textDim, int accent) {
            this.act = act;
            this.host = host;
            this.session = host.session();
            this.pageBg = pageBg;
            this.barBg = barBg;
            this.stroke = stroke;
            this.textMain = textMain;
            this.textDim = textDim;
            this.accent = accent;

            boolean night = UxTokens.isNight();
            colTag = night ? 0xFF7FB8FF : 0xFF1B5FBF;
            colAttr = night ? 0xFFE0A56B : 0xFFA85D00;
            colValue = night ? 0xFF8FD18B : 0xFF2E7D32;
            colSel = night ? 0xFFD9B3FF : 0xFF7B3FB5;
            colProp = night ? 0xFF9CDCFE : 0xFF0B6E99;
            colCssVal = night ? 0xFFCE9178 : 0xFFB35C00;
            colComment = textDim;
            colOK = night ? 0xFF6BCB77 : 0xFF1E9E4A;
            colErr = night ? 0xFFFF7A7A : 0xFFD93025;
            colWarn = night ? 0xFFFFC46B : 0xFFB26A00;

            build();
            synchronized (LOCK) {
                PANELS.add(this);
            }
            registered = true;
            wrapper.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                @Override
                public void onViewAttachedToWindow(View v) {
                }

                @Override
                public void onViewDetachedFromWindow(View v) {
                    unregister();
                }
            });
            loadConsoleHistory();
            onState();
            switchTab(TAB_CONSOLE);
        }

        private int dp(float v) {
            return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
        }

        private void unregister() {
            if (!registered) {
                return;
            }
            registered = false;
            synchronized (LOCK) {
                PANELS.remove(this);
            }
        }

        private Drawable rippleCircle(int color) {
            GradientDrawable mask = new GradientDrawable();
            mask.setShape(GradientDrawable.OVAL);
            mask.setColor(0xFFFFFFFF);
            return new RippleDrawable(ColorStateList.valueOf(color), null, mask);
        }

        private Drawable selectableBg() {
            try {
                TypedValue tv = new TypedValue();
                if (act.getTheme().resolveAttribute(
                        android.R.attr.selectableItemBackground, tv, true) && tv.resourceId != 0) {
                    return act.getResources().getDrawable(tv.resourceId, act.getTheme());
                }
            } catch (Throwable ignored) {
            }
            return null;
        }

        private TextView chip(String label, View.OnClickListener click) {
            TextView tv = new TextView(act);
            tv.setText(label);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            tv.setTextColor(textMain);
            tv.setGravity(Gravity.CENTER);
            tv.setPadding(dp(10), dp(5), dp(10), dp(5));
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(barBg);
            bg.setCornerRadius(dp(999));
            bg.setStroke(Math.max(1, dp(1)), stroke);
            tv.setBackground(bg);
            tv.setClickable(true);
            tv.setOnClickListener(click);
            return tv;
        }

        // ---------------------------------------------------------- root layout

        private void build() {
            wrapper = new FrameLayout(act) {
                @Override
                public boolean dispatchTouchEvent(MotionEvent ev) {
                    // The docked bubble is driven here (wrapper receives every touch that lands
                    // on the overlay) so hit-testing does not depend on child Z-order/animation.
                    if (minimized && bubble != null && bubble.getVisibility() == View.VISIBLE) {
                        int act2 = ev.getActionMasked();
                        if (act2 == MotionEvent.ACTION_DOWN) {
                            android.graphics.Rect hr = new android.graphics.Rect();
                            bubble.getHitRect(hr);
                            if (hr.contains((int) ev.getX(), (int) ev.getY())) {
                                trackingBubble = true;
                                bubbleMoved = false;
                                bubbleDownX = ev.getRawX();
                                bubbleDownY = ev.getRawY();
                                bubbleStartLeft = bubbleLp.leftMargin;
                                bubbleStartTop = bubbleLp.topMargin;
                                bubble.setPressed(true);
                                return true;
                            }
                        } else if (trackingBubble) {
                            if (act2 == MotionEvent.ACTION_MOVE) {
                                int dx = (int) (ev.getRawX() - bubbleDownX);
                                int dy = (int) (ev.getRawY() - bubbleDownY);
                                if (!bubbleMoved && (Math.abs(dx) > dp(6) || Math.abs(dy) > dp(6))) {
                                    bubbleMoved = true;
                                }
                                if (bubbleMoved) {
                                    int pw = getWidth() > 0 ? getWidth()
                                            : act.getResources().getDisplayMetrics().widthPixels;
                                    int ph = getHeight() > 0 ? getHeight()
                                            : act.getResources().getDisplayMetrics().heightPixels;
                                    int nx = Math.max(dp(4),
                                            Math.min(pw - bubbleLp.width - dp(4), bubbleStartLeft + dx));
                                    int ny = Math.max(dp(40),
                                            Math.min(ph - dp(110), bubbleStartTop + dy));
                                    bubbleLp.leftMargin = nx;
                                    bubbleLp.topMargin = ny;
                                    bubble.setLayoutParams(bubbleLp);
                                }
                                return true;
                            }
                            if (act2 == MotionEvent.ACTION_UP || act2 == MotionEvent.ACTION_CANCEL) {
                                bubble.setPressed(false);
                                trackingBubble = false;
                                if (act2 == MotionEvent.ACTION_UP) {
                                    if (bubbleMoved) {
                                        snapBubbleToEdge();
                                    } else {
                                        restoreFromEdge();
                                    }
                                }
                                return true;
                            }
                        }
                    }
                    return super.dispatchTouchEvent(ev);
                }
            };
            wrapper.setClipChildren(false);
            wrapper.setLayoutParams(new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            int dmW = act.getResources().getDisplayMetrics().widthPixels;
            int dmH = act.getResources().getDisplayMetrics().heightPixels;
            int maxW = Math.min(dmW - dp(16), dp(460));
            int w = Math.max(dp(260), dmW - dp(16));
            if (w > maxW) {
                w = maxW;
            }
            int h = (int) (dmH * 0.68f);
            int topY = dp(74);

            card = new LinearLayout(act);
            card.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable cbg = new GradientDrawable();
            cbg.setColor(UxTokens.SURFACE);
            cbg.setCornerRadius(dp(16));
            cbg.setStroke(Math.max(1, dp(1)), stroke);
            card.setBackground(cbg);
            card.setClipToOutline(true);
            try {
                card.setElevation(dp(16));
            } catch (Throwable ignored) {
            }
            cardLp = new FrameLayout.LayoutParams(w, h);
            cardLp.leftMargin = Math.max(0, (dmW - w) / 2);
            cardLp.topMargin = topY;
            wrapper.addView(card, cardLp);

            // ---- title bar (draggable): 网页调试 + host + status, 最小化, × ----
            LinearLayout top = new LinearLayout(act);
            top.setOrientation(LinearLayout.HORIZONTAL);
            top.setGravity(Gravity.CENTER_VERTICAL);
            top.setPadding(dp(12), dp(8), dp(8), dp(6));

            LinearLayout titleCol = new LinearLayout(act);
            titleCol.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams tclp = new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            top.addView(titleCol, tclp);

            TextView title = new TextView(act);
            title.setText("网页调试");
            title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14.5f);
            title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            title.setTextColor(textMain);
            title.setSingleLine(true);
            titleCol.addView(title);

            LinearLayout statusRow = new LinearLayout(act);
            statusRow.setOrientation(LinearLayout.HORIZONTAL);
            statusRow.setGravity(Gravity.CENTER_VERTICAL);
            statusRow.setPadding(0, dp(2), 0, 0);
            dot = new View(act);
            LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(dp(6), dp(6));
            dotLp.rightMargin = dp(5);
            statusRow.addView(dot, dotLp);
            statusText = new TextView(act);
            statusText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
            statusText.setTextColor(textDim);
            statusText.setSingleLine(true);
            statusText.setEllipsize(TextUtils.TruncateAt.MIDDLE);
            statusRow.addView(statusText, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            titleCol.addView(statusRow);

            TextView minimize = chip("最小化", new View.OnClickListener() {
                public void onClick(View v) {
                    minimizeToEdge();
                }
            });
            minimize.setContentDescription("最小化靠边");
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            mlp.rightMargin = dp(4);
            top.addView(minimize, mlp);

            TextView close = new TextView(act);
            close.setText("×");
            close.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f);
            close.setTextColor(textDim);
            close.setGravity(Gravity.CENTER);
            close.setPadding(dp(8), 0, dp(8), 0);
            close.setContentDescription("关闭");
            close.setClickable(true);
            close.setBackground(selectableBg());
            close.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    host.closePanel();
                }
            });
            top.addView(close, new LinearLayout.LayoutParams(dp(34), dp(34)));

            top.setOnTouchListener(new View.OnTouchListener() {
                float downX;
                float downY;
                int startLeft;
                int startTop;

                public boolean onTouch(View v, MotionEvent e) {
                    switch (e.getActionMasked()) {
                        case MotionEvent.ACTION_DOWN:
                            downX = e.getRawX();
                            downY = e.getRawY();
                            startLeft = cardLp.leftMargin;
                            startTop = cardLp.topMargin;
                            return true;
                        case MotionEvent.ACTION_MOVE:
                            int pw = wrapper.getWidth() > 0 ? wrapper.getWidth()
                                    : act.getResources().getDisplayMetrics().widthPixels;
                            int ph = wrapper.getHeight() > 0 ? wrapper.getHeight()
                                    : act.getResources().getDisplayMetrics().heightPixels;
                            int nx = startLeft + (int) (e.getRawX() - downX);
                            int ny = startTop + (int) (e.getRawY() - downY);
                            nx = Math.max(-cardLp.width / 3, Math.min(pw - cardLp.width / 2, nx));
                            ny = Math.max(0, Math.min(ph - dp(80), ny));
                            cardLp.leftMargin = nx;
                            cardLp.topMargin = ny;
                            card.setLayoutParams(cardLp);
                            return true;
                        default:
                            return true;
                    }
                }
            });
            card.addView(top, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // ---- tab bar ----
            tabsRow = new LinearLayout(act);
            tabsRow.setOrientation(LinearLayout.HORIZONTAL);
            tabsRow.setGravity(Gravity.CENTER_VERTICAL);
            tabsRow.setBackgroundColor(withAlpha(textDim, 0x0E));
            for (int i = 0; i < TAB_LABELS.length; i++) {
                final int idx = i;
                LinearLayout tab = new LinearLayout(act);
                tab.setOrientation(LinearLayout.VERTICAL);
                tab.setGravity(Gravity.CENTER_HORIZONTAL);
                tab.setClickable(true);
                tab.setBackground(selectableBg());
                TextView tv = new TextView(act);
                tv.setText(TAB_LABELS[i]);
                tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
                tv.setGravity(Gravity.CENTER);
                tv.setSingleLine(true);
                tv.setPadding(0, dp(8), 0, dp(5));
                tab.addView(tv, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                View bar = new View(act);
                GradientDrawable bbg = new GradientDrawable();
                bbg.setColor(accent);
                bbg.setCornerRadius(dp(1.5f));
                bar.setBackground(bbg);
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(dp(22), dp(2.5f));
                blp.bottomMargin = dp(4);
                tab.addView(bar, blp);
                tab.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        switchTab(idx);
                    }
                });
                LinearLayout.LayoutParams tabLp = new LinearLayout.LayoutParams(0,
                        ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                tabsRow.addView(tab, tabLp);
                tabViews[i] = tv;
                tabBars[i] = bar;
            }
            card.addView(tabsRow, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // view layers
            FrameLayout contentWrap = new FrameLayout(act);
            tabContent = new FrameLayout(act);
            contentWrap.addView(tabContent, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            card.addView(contentWrap, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

            tabPages[TAB_ELEMENTS] = buildElementsTab();
            tabPages[TAB_CONSOLE] = buildConsoleTab();
            tabPages[TAB_SOURCES] = buildSourcesTab();
            tabPages[TAB_NETWORK] = buildNetworkTab();
            tabPages[TAB_APPLICATION] = buildApplicationTab();
            for (int i = 0; i < tabPages.length; i++) {
                tabPages[i].setVisibility(View.GONE);
                tabContent.addView(tabPages[i], new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            }

            // ---- resize grip (bottom-right) ----
            TextView grip = new TextView(act);
            grip.setText("◢");
            grip.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            grip.setTextColor(textDim);
            grip.setGravity(Gravity.CENTER);
            grip.setPadding(dp(6), dp(2), dp(4), dp(2));
            grip.setContentDescription("调整窗口大小");
            FrameLayout.LayoutParams glp = new FrameLayout.LayoutParams(dp(30), dp(24));
            glp.gravity = Gravity.BOTTOM | Gravity.END;
            glp.bottomMargin = dp(2);
            glp.rightMargin = dp(2);
            grip.setOnTouchListener(new View.OnTouchListener() {
                float downX;
                float downY;
                int startW;
                int startH;

                public boolean onTouch(View v, MotionEvent e) {
                    switch (e.getActionMasked()) {
                        case MotionEvent.ACTION_DOWN:
                            downX = e.getRawX();
                            downY = e.getRawY();
                            startW = cardLp.width;
                            startH = cardLp.height;
                            return true;
                        case MotionEvent.ACTION_MOVE:
                            int pw = wrapper.getWidth() > 0 ? wrapper.getWidth()
                                    : act.getResources().getDisplayMetrics().widthPixels;
                            int ph = wrapper.getHeight() > 0 ? wrapper.getHeight()
                                    : act.getResources().getDisplayMetrics().heightPixels;
                            int nw = startW + (int) (e.getRawX() - downX);
                            int nh = startH + (int) (e.getRawY() - downY);
                            nw = Math.max(dp(260), Math.min(pw - cardLp.leftMargin, nw));
                            nh = Math.max(dp(260), Math.min(ph - cardLp.topMargin, nh));
                            cardLp.width = nw;
                            cardLp.height = nh;
                            card.setLayoutParams(cardLp);
                            return true;
                        default:
                            return true;
                    }
                }
            });
            wrapper.addView(grip, glp);

            // ---- docked bubble shown while the window is minimized to the screen edge ----
            bubble = new TextView(act);
            bubble.setText("调试");
            bubble.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            bubble.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            bubble.setTextColor(0xFFFFFFFF);
            bubble.setGravity(Gravity.CENTER);
            GradientDrawable bbg = new GradientDrawable();
            bbg.setShape(GradientDrawable.OVAL);
            bbg.setColor(accent);
            bbg.setStroke(Math.max(1, dp(1.5f)), stroke);
            bubble.setBackground(bbg);
            bubble.setContentDescription("恢复网页调试窗口");
            bubble.setClickable(true);
            bubble.setVisibility(View.GONE);
            try {
                bubble.setElevation(dp(12));
            } catch (Throwable ignored) {
            }
            bubbleLp = new FrameLayout.LayoutParams(dp(46), dp(46));
            bubbleLp.leftMargin = 0;
            bubbleLp.topMargin = dp(200);
            wrapper.addView(bubble, bubbleLp);
        }

        // ---------------------------------------------------------- minimize / restore

        /** Collapse the card into a small bubble docked on the nearest screen edge. */
        private void minimizeToEdge() {
            if (minimized || card == null || bubble == null) {
                return;
            }
            int pw = wrapper.getWidth() > 0 ? wrapper.getWidth()
                    : act.getResources().getDisplayMetrics().widthPixels;
            int ph = wrapper.getHeight() > 0 ? wrapper.getHeight()
                    : act.getResources().getDisplayMetrics().heightPixels;
            savedLeft = cardLp.leftMargin;
            savedTop = cardLp.topMargin;
            savedW = cardLp.width;
            savedH = cardLp.height;
            int bw = bubbleLp.width;
            int targetLeft = Math.max(dp(4), pw - bw - dp(6));
            int centerY = cardLp.topMargin + cardLp.height / 2;
            int targetTop = Math.max(dp(60), Math.min(ph - dp(150), centerY - bw / 2));
            bubbleLp.leftMargin = targetLeft;
            bubbleLp.topMargin = targetTop;
            bubble.setLayoutParams(bubbleLp);
            bubble.setVisibility(View.VISIBLE);
            bubble.setAlpha(0f);
            bubble.setScaleX(0.4f);
            bubble.setScaleY(0.4f);
            bubble.setTranslationX(0f);
            bubble.setTranslationY(0f);

            float cardCx = cardLp.leftMargin + cardLp.width / 2f;
            float cardCy = cardLp.topMargin + cardLp.height / 2f;
            float tgtCx = targetLeft + bw / 2f;
            float tgtCy = targetTop + bw / 2f;
            final View c = card;
            c.animate().cancel();
            c.animate()
                    .alpha(0f)
                    .scaleX(0.18f)
                    .scaleY(0.18f)
                    .translationX(tgtCx - cardCx)
                    .translationY(tgtCy - cardCy)
                    .setDuration(200)
                    .setInterpolator(new AccelerateInterpolator(1.5f))
                    .withEndAction(new Runnable() {
                        public void run() {
                            if (!minimized) {
                                return;
                            }
                            c.setVisibility(View.GONE);
                            c.setAlpha(1f);
                            c.setScaleX(1f);
                            c.setScaleY(1f);
                            c.setTranslationX(0f);
                            c.setTranslationY(0f);
                        }
                    })
                    .start();
            bubble.animate().cancel();
            bubble.animate()
                    .alpha(1f)
                    .scaleX(1f)
                    .scaleY(1f)
                    .setStartDelay(90)
                    .setDuration(180)
                    .setInterpolator(new DecelerateInterpolator(1.6f))
                    .start();
            minimized = true;
        }

        /** Expand the card back from its docked bubble to the previous position and size. */
        private void restoreFromEdge() {
            if (!minimized || card == null || bubble == null) {
                return;
            }
            minimized = false;
            int pw = wrapper.getWidth() > 0 ? wrapper.getWidth()
                    : act.getResources().getDisplayMetrics().widthPixels;
            int ph = wrapper.getHeight() > 0 ? wrapper.getHeight()
                    : act.getResources().getDisplayMetrics().heightPixels;
            int w = Math.max(dp(260), Math.min(savedW > 0 ? savedW : pw - dp(16), pw - dp(8)));
            int h = Math.max(dp(260), Math.min(savedH > 0 ? savedH : (int) (ph * 0.68f), ph - dp(80)));
            cardLp.width = w;
            cardLp.height = h;
            cardLp.leftMargin = Math.max(0, Math.min(pw - w, savedLeft));
            cardLp.topMargin = Math.max(0, Math.min(ph - dp(80), savedTop));
            card.setLayoutParams(cardLp);

            float bubCx = bubbleLp.leftMargin + bubbleLp.width / 2f;
            float bubCy = bubbleLp.topMargin + bubbleLp.height / 2f;
            float cardCx = cardLp.leftMargin + w / 2f;
            float cardCy = cardLp.topMargin + h / 2f;
            final View c = card;
            c.animate().cancel();
            c.setVisibility(View.VISIBLE);
            c.setAlpha(0f);
            c.setScaleX(0.18f);
            c.setScaleY(0.18f);
            c.setTranslationX(bubCx - cardCx);
            c.setTranslationY(bubCy - cardCy);
            c.animate()
                    .alpha(1f)
                    .scaleX(1f)
                    .scaleY(1f)
                    .translationX(0f)
                    .translationY(0f)
                    .setDuration(210)
                    .setInterpolator(new DecelerateInterpolator(1.6f))
                    .start();

            final View b = bubble;
            b.animate().cancel();
            b.animate()
                    .alpha(0f)
                    .scaleX(0.4f)
                    .scaleY(0.4f)
                    .setDuration(120)
                    .withEndAction(new Runnable() {
                        public void run() {
                            if (!minimized) {
                                b.setVisibility(View.GONE);
                                b.setAlpha(1f);
                                b.setScaleX(1f);
                                b.setScaleY(1f);
                            }
                        }
                    })
                    .start();
        }

        /** Animate the docked bubble horizontally to whichever screen edge is nearer. */
        private void snapBubbleToEdge() {
            if (bubble == null || bubbleLp == null) {
                return;
            }
            int pw = wrapper.getWidth() > 0 ? wrapper.getWidth()
                    : act.getResources().getDisplayMetrics().widthPixels;
            int left = dp(6);
            int right = Math.max(left, pw - bubbleLp.width - dp(6));
            boolean toLeft = (bubbleLp.leftMargin + bubbleLp.width / 2f) < pw / 2f;
            ValueAnimator va = ValueAnimator.ofInt(bubbleLp.leftMargin, toLeft ? left : right);
            va.setDuration(160);
            va.setInterpolator(new DecelerateInterpolator(1.6f));
            va.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                public void onAnimationUpdate(ValueAnimator a) {
                    bubbleLp.leftMargin = (Integer) a.getAnimatedValue();
                    bubble.setLayoutParams(bubbleLp);
                }
            });
            va.start();
        }

        // ---------------------------------------------------------- tabs

        private void switchTab(int idx) {
            if (idx < 0 || idx >= TAB_LABELS.length) {
                return;
            }
            currentTab = idx;
            for (int i = 0; i < TAB_LABELS.length; i++) {
                boolean on = i == idx;
                tabViews[i].setTextColor(on ? textMain : textDim);
                tabViews[i].setTypeface(Typeface.create(on ? "sans-serif-medium" : "sans-serif",
                        Typeface.NORMAL));
                tabBars[i].setVisibility(on ? View.VISIBLE : View.INVISIBLE);
                tabPages[i].setVisibility(on ? View.VISIBLE : View.GONE);
            }
            if (idx == TAB_ELEMENTS) {
                ensureDom();
            } else if (idx == TAB_CONSOLE) {
                scrollConsoleToBottom();
            } else if (idx == TAB_SOURCES) {
                loadSources();
            } else if (idx == TAB_NETWORK) {
                if (netShown.isEmpty()) {
                    refreshNetworkList();
                }
                requestNetRefresh();
            } else if (idx == TAB_APPLICATION) {
                loadStorage();
            }
        }

        // ---------------------------------------------------------- console tab

        private View buildConsoleTab() {
            LinearLayout root = new LinearLayout(act);
            root.setOrientation(LinearLayout.VERTICAL);

            consoleScroll = new ScrollView(act);
            consoleScroll.setFillViewport(true);
            consoleBox = new LinearLayout(act);
            consoleBox.setOrientation(LinearLayout.VERTICAL);
            consoleBox.setPadding(dp(10), dp(8), dp(10), dp(8));
            consoleScroll.addView(consoleBox, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(consoleScroll, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

            LinearLayout chips = new LinearLayout(act);
            chips.setOrientation(LinearLayout.HORIZONTAL);
            chips.setGravity(Gravity.CENTER_VERTICAL);
            chips.setPadding(dp(10), dp(2), dp(10), dp(4));
            TextView clear = chip("清空", new View.OnClickListener() {
                public void onClick(View v) {
                    clearConsole();
                }
            });
            LinearLayout.LayoutParams c1 = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            c1.rightMargin = dp(6);
            chips.addView(clear, c1);
            TextView copy = chip("复制全部", new View.OnClickListener() {
                public void onClick(View v) {
                    copyConsole();
                }
            });
            LinearLayout.LayoutParams c2 = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            c2.rightMargin = dp(6);
            chips.addView(copy, c2);
            TextView bottom = chip("回到底部", new View.OnClickListener() {
                public void onClick(View v) {
                    scrollConsoleToBottom();
                }
            });
            chips.addView(bottom, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(chips, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout inputRow = new LinearLayout(act);
            inputRow.setOrientation(LinearLayout.HORIZONTAL);
            inputRow.setGravity(Gravity.CENTER_VERTICAL);
            inputRow.setPadding(dp(10), dp(4), dp(10), dp(10));

            consoleInput = new EditText(act);
            consoleInput.setSingleLine(true);
            consoleInput.setHint("输入 JavaScript，回车执行");
            consoleInput.setHintTextColor(textDim);
            consoleInput.setTextColor(textMain);
            consoleInput.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            consoleInput.setTypeface(Typeface.MONOSPACE);
            consoleInput.setInputType(InputType.TYPE_CLASS_TEXT
                    | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
            consoleInput.setImeOptions(EditorInfo.IME_ACTION_GO);
            GradientDrawable fieldBg = new GradientDrawable();
            fieldBg.setColor(barBg);
            fieldBg.setCornerRadius(dp(10));
            fieldBg.setStroke(Math.max(1, dp(1)), stroke);
            consoleInput.setBackground(fieldBg);
            consoleInput.setPadding(dp(10), dp(8), dp(10), dp(8));
            consoleInput.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                    if (actionId == EditorInfo.IME_ACTION_GO
                            || (event != null && event.getKeyCode() == KeyEvent.KEYCODE_ENTER)) {
                        submitConsole();
                        return true;
                    }
                    return false;
                }
            });
            inputRow.addView(consoleInput, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView send = new TextView(act);
            send.setText("执行");
            send.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            send.setTextColor(0xFFFFFFFF);
            send.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            send.setGravity(Gravity.CENTER);
            send.setPadding(dp(14), dp(8), dp(14), dp(8));
            GradientDrawable sbg = new GradientDrawable();
            sbg.setColor(accent);
            sbg.setCornerRadius(dp(999));
            send.setBackground(sbg);
            send.setClickable(true);
            send.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    submitConsole();
                }
            });
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.leftMargin = dp(8);
            inputRow.addView(send, slp);

            root.addView(inputRow, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            return root;
        }

        private void loadConsoleHistory() {
            List<Entry> logs = logsFor(session);
            if (logs.isEmpty()) {
                addConsoleLine(new Entry("system",
                        "页面 console 输出与运行时报错会显示在这里；下方可输入 JavaScript 在页面执行。"));
            } else {
                for (Entry e : logs) {
                    addConsoleLine(e);
                }
            }
            scrollConsoleToBottom();
        }

        private void addConsoleLine(Entry e) {
            if (e == null || consoleBox == null) {
                return;
            }
            TextView tv = new TextView(act);
            tv.setText(e.text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            tv.setTypeface(Typeface.MONOSPACE);
            tv.setTextColor(colorFor(e.level, textMain, textDim, accent));
            tv.setLineSpacing(dp(1), 1.12f);
            tv.setPadding(0, dp(3), 0, dp(3));
            consoleBox.addView(tv, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            while (consoleBox.getChildCount() > 600) {
                consoleBox.removeViewAt(0);
            }
        }

        private void scrollConsoleToBottom() {
            if (consoleScroll == null) {
                return;
            }
            consoleScroll.post(new Runnable() {
                public void run() {
                    consoleScroll.fullScroll(View.FOCUS_DOWN);
                }
            });
        }

        void onEntry(final Entry e) {
            addConsoleLine(e);
            if (currentTab == TAB_CONSOLE) {
                scrollConsoleToBottom();
            }
        }

        private void clearConsole() {
            consoleBox.removeAllViews();
            clearLogs(session);
            addConsoleLine(new Entry("system", "已清空"));
        }

        private void copyConsole() {
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < consoleBox.getChildCount(); i++) {
                View c = consoleBox.getChildAt(i);
                if (c instanceof TextView) {
                    CharSequence t = ((TextView) c).getText();
                    if (t != null && t.length() > 0) {
                        if (sb.length() > 0) {
                            sb.append('\n');
                        }
                        sb.append(t);
                    }
                }
            }
            copyText("控制台日志", sb.toString());
        }

        private void submitConsole() {
            if (consoleInput == null) {
                return;
            }
            CharSequence cs = consoleInput.getText();
            String code = cs == null ? "" : cs.toString().trim();
            if (code.length() == 0) {
                return;
            }
            addConsoleLine(new Entry("input", "› " + code));
            boolean sent = eval(session, code);
            if (!sent) {
                addConsoleLine(new Entry("warn",
                        "当前页面还没有调试通道（about:blank 或页面尚未加载完成），请等页面加载完成后再试。"));
            } else {
                consoleInput.setText("");
            }
            scrollConsoleToBottom();
        }

        // ---------------------------------------------------------- elements tab

        private View buildElementsTab() {
            LinearLayout root = new LinearLayout(act);
            root.setOrientation(LinearLayout.VERTICAL);

            LinearLayout bar = new LinearLayout(act);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setGravity(Gravity.CENTER_VERTICAL);
            bar.setPadding(dp(10), dp(6), dp(10), dp(4));
            bar.addView(chip("刷新 DOM", new View.OnClickListener() {
                public void onClick(View v) {
                    domNodes = null;
                    ensureDom();
                }
            }));
            domInfo = new TextView(act);
            domInfo.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            domInfo.setTextColor(textDim);
            domInfo.setSingleLine(true);
            domInfo.setEllipsize(TextUtils.TruncateAt.END);
            domInfo.setPadding(dp(8), 0, 0, 0);
            bar.addView(domInfo, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            root.addView(bar, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            treeScroll = new ScrollView(act);
            treeText = new TextView(act);
            treeText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            treeText.setTypeface(Typeface.MONOSPACE);
            treeText.setTextColor(textMain);
            treeText.setLineSpacing(dp(1), 1.12f);
            treeText.setPadding(dp(10), dp(4), dp(10), dp(6));
            treeText.setMovementMethod(LinkMovementMethod.getInstance());
            treeText.setHighlightColor(0x00000000);
            treeScroll.addView(treeText, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(treeScroll, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 0.58f));

            View divider = new View(act);
            divider.setBackgroundColor(stroke);
            root.addView(divider, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));

            stylesTitle = new TextView(act);
            stylesTitle.setText("样式");
            stylesTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            stylesTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            stylesTitle.setTextColor(textMain);
            stylesTitle.setSingleLine(true);
            stylesTitle.setEllipsize(TextUtils.TruncateAt.END);
            stylesTitle.setPadding(dp(10), dp(6), dp(10), dp(2));
            root.addView(stylesTitle, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            stylesScroll = new ScrollView(act);
            stylesText = new TextView(act);
            stylesText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            stylesText.setTypeface(Typeface.MONOSPACE);
            stylesText.setTextColor(textMain);
            stylesText.setLineSpacing(dp(1), 1.12f);
            stylesText.setPadding(dp(10), dp(2), dp(10), dp(10));
            stylesScroll.addView(stylesText, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(stylesScroll, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 0.42f));

            return root;
        }

        private void ensureDom() {
            if (domLoading) {
                return;
            }
            if (domNodes != null) {
                renderDomTree();
                return;
            }
            domLoading = true;
            if (domInfo != null) {
                domInfo.setText("加载 DOM 中…");
            }
            boolean sent = requestDom(session, new Reply() {
                public void onReply(boolean ok, String value) {
                    domLoading = false;
                    if (!ok) {
                        if (domInfo != null) {
                            domInfo.setText("读取 DOM 失败");
                        }
                        return;
                    }
                    try {
                        JSONObject data = new JSONObject(value);
                        domNodes = data.optJSONArray("nodes");
                        int total = domNodes == null ? 0 : domNodes.length();
                        boolean truncated = data.optBoolean("truncated", false);
                        if (domInfo != null) {
                            domInfo.setText("节点 " + total + (truncated ? "（已截断）" : ""));
                        }
                    } catch (Throwable t) {
                        domNodes = new JSONArray();
                        if (domInfo != null) {
                            domInfo.setText("DOM 解析失败");
                        }
                    }
                    if (selectedPath == null) {
                        selectedPath = "";
                    }
                    renderDomTree();
                    inspectSelected();
                }
            });
            if (!sent) {
                domLoading = false;
                if (domInfo != null) {
                    domInfo.setText("调试通道未连接，稍后点「刷新 DOM」重试");
                }
            }
        }

        private void renderDomTree() {
            if (treeText == null || domNodes == null) {
                return;
            }
            final SpannableStringBuilder sb = new SpannableStringBuilder();
            for (int i = 0; i < domNodes.length(); i++) {
                JSONObject n = domNodes.optJSONObject(i);
                if (n == null) {
                    continue;
                }
                int depth = n.optInt("d", 0);
                if (depth > 40) {
                    depth = 40;
                }
                int lineStart = sb.length();
                for (int s = 0; s < depth; s++) {
                    sb.append("  ");
                }
                String kind = n.optString("k", "el");
                String path = n.optString("p", "");
                boolean clickable = false;
                if ("el".equals(kind)) {
                    clickable = true;
                    sb.append("<");
                    sb.setSpan(new ForegroundColorSpan(colComment), lineStart, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    String tag = n.optString("tag", "div");
                    int ts = sb.length();
                    sb.append(tag);
                    sb.setSpan(new ForegroundColorSpan(colTag), ts, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    JSONArray attrs = n.optJSONArray("attrs");
                    if (attrs != null) {
                        for (int a = 0; a < attrs.length(); a++) {
                            JSONArray kv = attrs.optJSONArray(a);
                            if (kv == null || kv.length() < 2) {
                                continue;
                            }
                            String an = kv.optString(0, "");
                            String av = kv.optString(1, "");
                            if ("…".equals(an)) {
                                int ds = sb.length();
                                sb.append(" …");
                                sb.setSpan(new ForegroundColorSpan(colComment), ds, sb.length(),
                                        Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                                continue;
                            }
                            int sp = sb.length();
                            sb.append(" ");
                            sb.setSpan(new ForegroundColorSpan(colComment), sp, sb.length(),
                                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                            int ns = sb.length();
                            sb.append(an);
                            sb.setSpan(new ForegroundColorSpan(colAttr), ns, sb.length(),
                                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                            int es = sb.length();
                            sb.append("=\"");
                            sb.setSpan(new ForegroundColorSpan(colComment), es, sb.length(),
                                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                            int vs = sb.length();
                            sb.append(av);
                            sb.setSpan(new ForegroundColorSpan(colValue), vs, sb.length(),
                                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                            int qs = sb.length();
                            sb.append("\"");
                            sb.setSpan(new ForegroundColorSpan(colComment), qs, sb.length(),
                                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                        }
                    }
                    int ce = sb.length();
                    sb.append(n.optInt("sc", 0) == 1 ? " />" : ">");
                    sb.setSpan(new ForegroundColorSpan(colComment), ce, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                } else if ("text".equals(kind)) {
                    int ts = sb.length();
                    sb.append(n.optString("t", ""));
                    sb.setSpan(new ForegroundColorSpan(textMain), ts, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                } else if ("comment".equals(kind)) {
                    int cs = sb.length();
                    sb.append("<!-- ").append(n.optString("t", "")).append(" -->");
                    sb.setSpan(new ForegroundColorSpan(colComment), cs, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                }
                int lineEnd = sb.length();
                sb.append("\n");
                if (clickable) {
                    if (path.equals(selectedPath)) {
                        sb.setSpan(new BackgroundColorSpan(withAlpha(accent, 0x2E)),
                                lineStart, lineEnd, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    }
                    final String fpath = path;
                    sb.setSpan(new ClickableSpan() {
                        @Override
                        public void onClick(View widget) {
                            if (!fpath.equals(selectedPath)) {
                                selectedPath = fpath;
                                renderDomTree();
                                inspectSelected();
                            }
                        }

                        @Override
                        public void updateDrawState(TextPaint ds) {
                            ds.setUnderlineText(false);
                        }
                    }, lineStart, lineEnd, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                }
            }
            treeText.setText(sb);
            treeText.setMovementMethod(LinkMovementMethod.getInstance());
        }

        private void inspectSelected() {
            if (stylesText == null) {
                return;
            }
            if (selectedPath == null || !isConnected(session)) {
                stylesText.setText("选择上方元素查看样式");
                return;
            }
            if (stylesLoading) {
                return;
            }
            stylesLoading = true;
            lastStylesFor = selectedPath;
            boolean sent = requestStyles(session, selectedPath, new Reply() {
                public void onReply(boolean ok, String value) {
                    stylesLoading = false;
                    if (!ok) {
                        stylesText.setText("读取样式失败");
                        return;
                    }
                    try {
                        JSONObject data = new JSONObject(value);
                        renderStyles(data);
                    } catch (Throwable t) {
                        stylesText.setText("样式解析失败");
                    }
                }
            });
            if (!sent) {
                stylesLoading = false;
                stylesText.setText("调试通道未连接");
            }
        }

        private void renderStyles(JSONObject data) {
            if (stylesText == null) {
                return;
            }
            SpannableStringBuilder sb = new SpannableStringBuilder();
            if (!data.optBoolean("ok", false)) {
                stylesTitle.setText("样式");
                stylesText.setText(data.optString("reason", "节点已不存在（页面可能已刷新）"));
                return;
            }
            String tag = data.optString("tag", "");
            String id = data.optString("id", "");
            String cls = data.optString("cls", "");
            StringBuilder sel = new StringBuilder(tag);
            if (id.length() > 0) {
                sel.append('#').append(id);
            }
            if (cls.trim().length() > 0) {
                String[] parts = cls.trim().split("\\s+");
                for (int i = 0; i < parts.length && i < 3; i++) {
                    if (parts[i].length() > 0) {
                        sel.append('.').append(parts[i]);
                    }
                }
            }
            stylesTitle.setText("样式 · " + sel);

            int s0 = sb.length();
            sb.append(sel).append(" {");
            sb.setSpan(new ForegroundColorSpan(colSel), s0, sb.length(),
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            sb.setSpan(new StyleSpan(Typeface.BOLD), s0, sb.length(),
                    Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            sb.append('\n');

            String inline = data.optString("inline", "");
            JSONArray rules = data.optJSONArray("rules");
            boolean anyRule = false;
            if (inline.trim().length() > 0) {
                anyRule = true;
                appendCssDecls(sb, inline, "  ");
            }
            if (rules != null) {
                for (int i = 0; i < rules.length(); i++) {
                    JSONObject r = rules.optJSONObject(i);
                    if (r == null) {
                        continue;
                    }
                    anyRule = true;
                    int rs = sb.length();
                    sb.append(r.optString("s", ""));
                    sb.setSpan(new ForegroundColorSpan(colSel), rs, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    sb.append(" {\n");
                    appendCssDecls(sb, r.optString("c", ""), "  ");
                    sb.append("}\n");
                }
            }
            if (!anyRule) {
                int ns = sb.length();
                sb.append("  （暂无匹配的 CSS 规则，可能来自跨域样式表或阴影 DOM）");
                sb.setSpan(new ForegroundColorSpan(textDim), ns, sb.length(),
                        Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                sb.append('\n');
            }
            sb.append("}\n");

            JSONArray computed = data.optJSONArray("computed");
            if (computed != null && computed.length() > 0) {
                sb.append('\n');
                int hs = sb.length();
                sb.append("计算样式");
                sb.setSpan(new ForegroundColorSpan(textDim), hs, sb.length(),
                        Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                sb.setSpan(new StyleSpan(Typeface.BOLD), hs, sb.length(),
                        Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                sb.append('\n');
                for (int i = 0; i < computed.length(); i++) {
                    JSONArray kv = computed.optJSONArray(i);
                    if (kv == null || kv.length() < 2) {
                        continue;
                    }
                    int ps = sb.length();
                    sb.append("  ").append(kv.optString(0, "")).append(": ");
                    sb.setSpan(new ForegroundColorSpan(colProp), ps + 2, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    int vs = sb.length();
                    sb.append(kv.optString(1, "")).append(";\n");
                    sb.setSpan(new ForegroundColorSpan(textMain), vs, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                }
            }
            stylesText.setText(sb);
            stylesScroll.post(new Runnable() {
                public void run() {
                    stylesScroll.scrollTo(0, 0);
                }
            });
        }

        private void appendCssDecls(SpannableStringBuilder sb, String css, String indent) {
            if (css == null) {
                return;
            }
            String[] decls = css.split(";");
            for (int d = 0; d < decls.length; d++) {
                String decl = decls[d].trim();
                if (decl.length() == 0) {
                    continue;
                }
                int colon = decl.indexOf(':');
                if (colon <= 0) {
                    int as = sb.length();
                    sb.append(indent).append(decl).append(";\n");
                    sb.setSpan(new ForegroundColorSpan(colCssVal), as, sb.length(),
                            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    continue;
                }
                String prop = decl.substring(0, colon).trim();
                String val = decl.substring(colon + 1).trim();
                int ps = sb.length();
                sb.append(indent).append(prop).append(": ");
                sb.setSpan(new ForegroundColorSpan(colProp), ps + indent.length(), sb.length(),
                        Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                int vs = sb.length();
                sb.append(val).append(";\n");
                sb.setSpan(new ForegroundColorSpan(colCssVal), vs, sb.length(),
                        Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
        }

        // ---------------------------------------------------------- network tab

        private View buildNetworkTab() {
            LinearLayout root = new LinearLayout(act);
            root.setOrientation(LinearLayout.VERTICAL);

            LinearLayout bar = new LinearLayout(act);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setGravity(Gravity.CENTER_VERTICAL);
            bar.setPadding(dp(10), dp(6), dp(10), dp(4));
            bar.addView(chip("刷新", new View.OnClickListener() {
                public void onClick(View v) {
                    requestNetRefresh();
                }
            }));
            netSummary = new TextView(act);
            netSummary.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            netSummary.setTextColor(textDim);
            netSummary.setSingleLine(true);
            netSummary.setPadding(dp(8), 0, 0, 0);
            bar.addView(netSummary, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            root.addView(bar, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // header row
            LinearLayout head = new LinearLayout(act);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setPadding(dp(10), dp(2), dp(10), dp(3));
            addNetCell(head, "名称", 0, textDim, Gravity.START);
            addNetCell(head, "状态", dp(36), textDim, Gravity.CENTER);
            addNetCell(head, "类型", dp(46), textDim, Gravity.START);
            addNetCell(head, "大小", dp(60), textDim, Gravity.END);
            addNetCell(head, "耗时", dp(52), textDim, Gravity.END);
            root.addView(head, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            View divider = new View(act);
            divider.setBackgroundColor(stroke);
            root.addView(divider, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));

            ScrollView sv = new ScrollView(act);
            netBox = new LinearLayout(act);
            netBox.setOrientation(LinearLayout.VERTICAL);
            netBox.setPadding(dp(0), dp(2), dp(0), dp(8));
            sv.addView(netBox, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(sv, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            return root;
        }

        private void addNetCell(LinearLayout row, String text, int widthDp,
                                int color, int gravity) {
            TextView tv = new TextView(act);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
            tv.setTypeface(Typeface.MONOSPACE);
            tv.setTextColor(color);
            tv.setGravity(gravity | Gravity.CENTER_VERTICAL);
            tv.setSingleLine(true);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams lp;
            if (widthDp <= 0) {
                lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            } else {
                lp = new LinearLayout.LayoutParams(widthDp, ViewGroup.LayoutParams.WRAP_CONTENT);
            }
            row.addView(tv, lp);
        }

        private void requestNetRefresh() {
            boolean sent = requestNet(session, new Reply() {
                public void onReply(boolean ok, String value) {
                    if (!ok) {
                        return;
                    }
                    try {
                        JSONObject o = new JSONObject(value);
                        JSONArray es = o.optJSONArray("entries");
                        if (es != null) {
                            ArrayList<JSONObject> list = new ArrayList<JSONObject>();
                            for (int i = 0; i < es.length() && i < MAX_NET; i++) {
                                JSONObject e = es.optJSONObject(i);
                                if (e != null) {
                                    list.add(e);
                                }
                            }
                            synchronized (LOCK) {
                                Channel ch = CHANNELS.get(session);
                                if (ch != null) {
                                    ch.net.clear();
                                    ch.net.addAll(list);
                                }
                            }
                            refreshNetworkList();
                        }
                    } catch (Throwable ignored) {
                    }
                }
            });
            if (!sent && netShown.isEmpty()) {
                netSummary.setText("调试通道未连接");
            }
        }

        void onNetChanged() {
            if (currentTab == TAB_NETWORK) {
                refreshNetworkList();
            }
        }

        private void refreshNetworkList() {
            if (netBox == null) {
                return;
            }
            netShown.clear();
            netShown.addAll(netFor(session));
            netBox.removeAllViews();
            netSummary.setText("共 " + netShown.size() + " 个请求");
            if (netShown.isEmpty()) {
                TextView empty = new TextView(act);
                empty.setText("暂无网络请求（页面加载或发请求后点「刷新」）");
                empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
                empty.setTextColor(textDim);
                empty.setPadding(dp(12), dp(14), dp(12), dp(14));
                netBox.addView(empty);
                return;
            }
            for (int i = 0; i < netShown.size(); i++) {
                final JSONObject e = netShown.get(i);
                if (e == null) {
                    continue;
                }
                netBox.addView(netRow(e));
            }
        }

        private View netRow(final JSONObject e) {
            String url = e.optString("url", "");
            String name = shortPath(url);
            int status = e.optInt("status", 0);
            String type = shortType(e.optString("type", e.optString("kind", "")));
            long size = e.optLong("size", 0);
            double dur = e.optDouble("duration", 0);

            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setPadding(dp(10), dp(7), dp(10), dp(7));
            row.setClickable(true);
            row.setBackground(selectableBg());
            row.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    showNetDetail(e);
                }
            });

            int statusColor = textDim;
            if (status >= 200 && status < 300) {
                statusColor = colOK;
            } else if (status >= 400) {
                statusColor = colErr;
            } else if (status >= 300) {
                statusColor = colProp;
            }
            addNetCell(row, name, 0, textMain, Gravity.START);
            addNetCell(row, status > 0 ? String.valueOf(status) : "—", dp(36), statusColor,
                    Gravity.CENTER);
            addNetCell(row, type, dp(46), textDim, Gravity.START);
            addNetCell(row, humanSize(size), dp(60), textDim, Gravity.END);
            addNetCell(row, humanDuration(dur), dp(52), textDim, Gravity.END);

            View sep = new View(act);
            sep.setBackgroundColor(withAlpha(stroke, 0x80));
            LinearLayout wrap = new LinearLayout(act);
            wrap.setOrientation(LinearLayout.VERTICAL);
            wrap.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            wrap.addView(sep, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));
            return wrap;
        }

        private String shortType(String raw) {
            if (raw == null) {
                return "";
            }
            String t = raw.toLowerCase();
            if ("document".equals(t) || "doc".equals(t)) {
                return "文档";
            }
            if ("script".equals(t) || "js".equals(t)) {
                return "脚本";
            }
            if ("stylesheet".equals(t) || "css".equals(t) || "link".equals(t)) {
                return "样式";
            }
            if ("img".equals(t) || "image".equals(t)) {
                return "图片";
            }
            if ("xmlhttprequest".equals(t) || "xhr".equals(t)) {
                return "XHR";
            }
            if ("font".equals(t) || "fonts".equals(t)) {
                return "字体";
            }
            if ("media".equals(t) || "video".equals(t) || "audio".equals(t)) {
                return "媒体";
            }
            if ("fetch".equals(t)) {
                return "fetch";
            }
            if ("other".equals(t) || "resource".equals(t) || "res".equals(t)) {
                return "资源";
            }
            return raw;
        }

        private String shortPath(String url) {
            if (url == null) {
                return "";
            }
            try {
                String s = url;
                int q = s.indexOf('?');
                if (q > 0) {
                    s = s.substring(0, q) + "?…";
                }
                int sl = s.lastIndexOf('/');
                if (s.startsWith("http") && sl > 8) {
                    String host = s.substring(0, s.indexOf('/', 8));
                    String tail = s.substring(sl);
                    if (host.length() + tail.length() < s.length() - 2) {
                        s = host + "/…" + tail;
                    }
                }
                return s;
            } catch (Throwable t) {
                return url;
            }
        }

        private void showNetDetail(JSONObject e) {
            try {
                String url = e.optString("url", "");
                String msg = "网址：" + url
                        + "\n请求方法：" + e.optString("method", "GET")
                        + "\n状态码：" + (e.optInt("status", 0) > 0
                        ? String.valueOf(e.optInt("status", 0)) : "—")
                        + "\n类型：" + shortType(e.optString("type", e.optString("kind", "—")))
                        + "\n大小：" + humanSize(e.optLong("size", 0))
                        + "\n耗时：" + humanDuration(e.optDouble("duration", 0))
                        + (e.optBoolean("failed", false) ? "\n结果：请求失败" : "")
                        + (e.optBoolean("fromPerf", false) ? "\n来源：资源计时（状态码为估算）" : "");
                UxDialog.Opts o = new UxDialog.Opts();
                o.positive = "复制网址";
                o.negative = "关闭";
                final String furl = url;
                o.onPositive = new android.content.DialogInterface.OnClickListener() {
                    public void onClick(android.content.DialogInterface d, int which) {
                        copyText("请求网址", furl);
                    }
                };
                UxDialog.message(act, "请求详情", msg, o);
            } catch (Throwable ignored) {
            }
        }

        // ---------------------------------------------------------- sources tab

        private View buildSourcesTab() {
            FrameLayout root = new FrameLayout(act);

            srcListScroll = new ScrollView(act);
            srcBox = new LinearLayout(act);
            srcBox.setOrientation(LinearLayout.VERTICAL);
            srcBox.setPadding(dp(8), dp(6), dp(8), dp(10));
            srcListScroll.addView(srcBox, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(srcListScroll, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            srcViewer = new LinearLayout(act);
            srcViewer.setOrientation(LinearLayout.VERTICAL);
            srcViewer.setBackgroundColor(UxTokens.SURFACE);
            srcViewer.setVisibility(View.GONE);

            LinearLayout vbar = new LinearLayout(act);
            vbar.setOrientation(LinearLayout.HORIZONTAL);
            vbar.setGravity(Gravity.CENTER_VERTICAL);
            vbar.setPadding(dp(10), dp(6), dp(10), dp(4));
            vbar.addView(chip("← 返回列表", new View.OnClickListener() {
                public void onClick(View v) {
                    srcViewer.setVisibility(View.GONE);
                    srcListScroll.setVisibility(View.VISIBLE);
                }
            }));
            srcViewerTitle = new TextView(act);
            srcViewerTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            srcViewerTitle.setTextColor(textDim);
            srcViewerTitle.setSingleLine(true);
            srcViewerTitle.setEllipsize(TextUtils.TruncateAt.START);
            srcViewerTitle.setPadding(dp(8), 0, dp(8), 0);
            vbar.addView(srcViewerTitle, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            vbar.addView(chip("复制", new View.OnClickListener() {
                public void onClick(View v) {
                    copyText("源代码", srcViewerText == null ? "" : srcViewerText.getText().toString());
                }
            }));
            srcViewer.addView(vbar, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            ScrollView codeScroll = new ScrollView(act);
            srcViewerText = new TextView(act);
            srcViewerText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
            srcViewerText.setTypeface(Typeface.MONOSPACE);
            srcViewerText.setTextColor(textMain);
            srcViewerText.setLineSpacing(dp(1), 1.1f);
            srcViewerText.setPadding(dp(10), dp(4), dp(10), dp(10));
            codeScroll.addView(srcViewerText, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            srcViewer.addView(codeScroll, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

            root.addView(srcViewer, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            return root;
        }

        private void loadSources() {
            if (srcBox == null) {
                return;
            }
            srcViewer.setVisibility(View.GONE);
            srcListScroll.setVisibility(View.VISIBLE);
            srcBox.removeAllViews();
            TextView loading = new TextView(act);
            loading.setText("加载源文件列表…");
            loading.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            loading.setTextColor(textDim);
            loading.setPadding(dp(6), dp(10), 0, 0);
            srcBox.addView(loading);
            boolean sent = requestSources(session, new Reply() {
                public void onReply(boolean ok, String value) {
                    if (!ok) {
                        renderSources(null);
                        return;
                    }
                    try {
                        renderSources(new JSONObject(value).optJSONArray("items"));
                    } catch (Throwable t) {
                        renderSources(null);
                    }
                }
            });
            if (!sent) {
                renderSources(null);
            }
        }

        private void renderSources(JSONArray items) {
            if (srcBox == null) {
                return;
            }
            srcBox.removeAllViews();
            if (items == null) {
                TextView err = new TextView(act);
                err.setText("调试通道未连接，无法读取源文件");
                err.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
                err.setTextColor(textDim);
                err.setPadding(dp(6), dp(10), 0, 0);
                srcBox.addView(err);
                return;
            }
            for (int i = 0; i < items.length(); i++) {
                final JSONObject it = items.optJSONObject(i);
                if (it == null) {
                    continue;
                }
                final int index = it.optInt("i", i);
                String kind = it.optString("kind", "js");
                String name = it.optString("name", "");
                long size = it.optLong("size", 0);
                LinearLayout row = new LinearLayout(act);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(8), dp(9), dp(8), dp(9));
                row.setClickable(true);
                row.setBackground(selectableBg());
                row.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        openSource(index);
                    }
                });
                TextView badge = new TextView(act);
                badge.setText("html".equals(kind) ? "HTML" : ("css".equals(kind) ? "CSS" : "JS"));
                badge.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9f);
                badge.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
                badge.setTextColor("html".equals(kind) ? colTag : ("css".equals(kind) ? colSel : colWarn));
                badge.setGravity(Gravity.CENTER);
                badge.setPadding(dp(5), dp(1), dp(5), dp(1));
                GradientDrawable bbg = new GradientDrawable();
                bbg.setColor(withAlpha(textDim, 0x1A));
                bbg.setCornerRadius(dp(4));
                badge.setBackground(bbg);
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                blp.rightMargin = dp(8);
                row.addView(badge, blp);

                TextView nm = new TextView(act);
                nm.setText(name);
                nm.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
                nm.setTypeface(Typeface.MONOSPACE);
                nm.setTextColor(textMain);
                nm.setSingleLine(true);
                nm.setEllipsize(TextUtils.TruncateAt.MIDDLE);
                row.addView(nm, new LinearLayout.LayoutParams(0,
                        ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

                if (size > 0) {
                    TextView sz = new TextView(act);
                    sz.setText(humanSize(size));
                    sz.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
                    sz.setTextColor(textDim);
                    sz.setPadding(dp(8), 0, 0, 0);
                    row.addView(sz);
                }
                srcBox.addView(row, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
        }

        private void openSource(int index) {
            srcListScroll.setVisibility(View.GONE);
            srcViewer.setVisibility(View.VISIBLE);
            srcViewerTitle.setText("加载中…");
            srcViewerText.setText("");
            boolean sent = requestSource(session, index, new Reply() {
                public void onReply(boolean ok, String value) {
                    try {
                        JSONObject o = new JSONObject(value);
                        String name = o.optString("name", "");
                        String text = o.optString("text", "");
                        srcViewerTitle.setText(name);
                        if (text.length() > 220000) {
                            text = text.substring(0, 220000) + "\n…（内容过长，已截断）";
                        }
                        srcViewerText.setText(text);
                    } catch (Throwable t) {
                        srcViewerTitle.setText("读取失败");
                        srcViewerText.setText("无法读取该源文件");
                    }
                }
            });
            if (!sent) {
                srcViewerTitle.setText("未连接");
                srcViewerText.setText("调试通道未连接，无法读取源文件");
            }
        }

        // ---------------------------------------------------------- application tab

        private View buildApplicationTab() {
            ScrollView sv = new ScrollView(act);
            appBox = new LinearLayout(act);
            appBox.setOrientation(LinearLayout.VERTICAL);
            appBox.setPadding(dp(10), dp(6), dp(10), dp(12));
            sv.addView(appBox, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            return sv;
        }

        private void loadStorage() {
            if (appBox == null) {
                return;
            }
            appBox.removeAllViews();
            addAppSection("加载中…", null);
            boolean sent = requestStorage(session, new Reply() {
                public void onReply(boolean ok, String value) {
                    if (!ok) {
                        renderStorage(null);
                        return;
                    }
                    try {
                        renderStorage(new JSONObject(value));
                    } catch (Throwable t) {
                        renderStorage(null);
                    }
                }
            });
            if (!sent) {
                renderStorage(null);
            }
        }

        private void addAppSection(String title, String subtitle) {
            LinearLayout head = new LinearLayout(act);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            head.setPadding(dp(2), dp(10), dp(2), dp(4));
            TextView tv = new TextView(act);
            tv.setText(title);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            tv.setTextColor(accent);
            head.addView(tv);
            if (subtitle != null && subtitle.length() > 0) {
                TextView sub = new TextView(act);
                sub.setText(subtitle);
                sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10f);
                sub.setTextColor(textDim);
                sub.setPadding(dp(6), 0, 0, 0);
                head.addView(sub);
            }
            appBox.addView(head, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        private void addAppRow(final String key, final String value, boolean copyable) {
            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.TOP);
            row.setPadding(dp(4), dp(5), dp(4), dp(5));
            if (copyable) {
                row.setClickable(true);
                row.setBackground(selectableBg());
                row.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        copyText(key, value);
                    }
                });
            }
            TextView k = new TextView(act);
            k.setText(key);
            k.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            k.setTypeface(Typeface.MONOSPACE);
            k.setTextColor(textDim);
            row.addView(k, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 0.42f));
            TextView v = new TextView(act);
            v.setText(value);
            v.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            v.setTypeface(Typeface.MONOSPACE);
            v.setTextColor(textMain);
            row.addView(v, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 0.58f));
            appBox.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        private void addAppEmpty(String text) {
            TextView tv = new TextView(act);
            tv.setText(text);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            tv.setTextColor(textDim);
            tv.setPadding(dp(6), dp(4), dp(4), dp(6));
            appBox.addView(tv);
        }

        private void renderStorage(JSONObject data) {
            if (appBox == null) {
                return;
            }
            appBox.removeAllViews();
            if (data == null) {
                addAppEmpty("调试通道未连接，无法读取页面数据");
                return;
            }
            JSONObject info = data.optJSONObject("info");
            addAppSection("页面信息", null);
            if (info != null) {
                addAppRow("标题", info.optString("title", ""), true);
                addAppRow("网址", info.optString("url", ""), true);
                addAppRow("来源", info.optString("origin", ""), true);
                addAppRow("视口", info.optString("viewport", ""), false);
                addAppRow("UA", info.optString("ua", ""), true);
                String ref = info.optString("referrer", "");
                addAppRow("来源页", ref.length() == 0 ? "（无）" : ref, ref.length() > 0);
            }

            JSONArray local = data.optJSONArray("local");
            addAppSection("本地存储 localStorage", "共 " + (local == null ? 0 : local.length()) + " 项");
            if (local == null || local.length() == 0) {
                addAppEmpty("（空）");
            } else {
                for (int i = 0; i < local.length(); i++) {
                    JSONArray kv = local.optJSONArray(i);
                    if (kv != null && kv.length() >= 2) {
                        addAppRow(kv.optString(0), kv.optString(1), true);
                    }
                }
            }

            JSONArray sess = data.optJSONArray("session");
            addAppSection("会话存储 sessionStorage", "共 " + (sess == null ? 0 : sess.length()) + " 项");
            if (sess == null || sess.length() == 0) {
                addAppEmpty("（空）");
            } else {
                for (int i = 0; i < sess.length(); i++) {
                    JSONArray kv = sess.optJSONArray(i);
                    if (kv != null && kv.length() >= 2) {
                        addAppRow(kv.optString(0), kv.optString(1), true);
                    }
                }
            }

            JSONArray cookies = data.optJSONArray("cookies");
            addAppSection("Cookie", "共 " + (cookies == null ? 0 : cookies.length()) + " 项（仅可见非 httpOnly）");
            if (cookies == null || cookies.length() == 0) {
                addAppEmpty("（空）");
            } else {
                for (int i = 0; i < cookies.length(); i++) {
                    JSONArray kv = cookies.optJSONArray(i);
                    if (kv != null && kv.length() >= 2) {
                        addAppRow(kv.optString(0), kv.optString(1), true);
                    }
                }
            }
        }

        // ---------------------------------------------------------- misc

        private void copyText(String label, String text) {
            if (text == null || text.length() == 0) {
                Toast.makeText(act, "没有可复制的内容", Toast.LENGTH_SHORT).show();
                return;
            }
            try {
                ClipboardManager cm = (ClipboardManager)
                        act.getSystemService(Context.CLIPBOARD_SERVICE);
                if (cm != null) {
                    cm.setPrimaryClip(android.content.ClipData.newPlainText(label, text));
                    Toast.makeText(act, "已复制" + label, Toast.LENGTH_SHORT).show();
                }
            } catch (Throwable ignored) {
            }
        }

        void onState() {
            if (statusText == null || dot == null) {
                return;
            }
            boolean on = isConnected(session);
            String url = urlFor(session);
            statusText.setText(on ? "已连接 · " + shortUrl(url) : "等待页面调试通道…");
            GradientDrawable d = new GradientDrawable();
            d.setShape(GradientDrawable.OVAL);
            d.setColor(on ? 0xFF2EAD5B : withAlpha(textDim, 0x66));
            dot.setBackground(d);
        }
    }
}
