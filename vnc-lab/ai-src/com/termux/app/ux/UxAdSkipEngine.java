package com.termux.app.ux;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.graphics.Rect;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;

import java.util.ArrayDeque;
import java.util.Locale;

/**
 * Splash ad skipper driven by the existing {@link UxClickService} accessibility connection.
 *
 * <p>Why this is folded into the clicker service instead of registering a second one: MIUI drops
 * every accessibility binding after an APK reinstall, and each extra service means another trip
 * through system settings. Reusing the one service the user already granted keeps the permission
 * flow at five items and lets the two tools share the same gesture pipeline.
 *
 * <p><b>Detection policy — false positives are worse than missed ads.</b> A tap is only allowed
 * when ALL of these hold: the target reads like an explicit "skip" control (never a generic
 * "close"/"cancel"/"×"), it sits in the splash-button zone (top band or right edge, small), and
 * the scan window was opened by entering a <i>different</i> package. In-app dialogs and Activity
 * transitions inside the same package never re-arm the scanner — that was the bug that made the
 * tool tap "取消" inside normal apps.
 */
public final class UxAdSkipEngine {

    /**
     * Only explicit skip semantics. Generic close words ("close", "关闭", "×", "dismiss",
     * "close_ad") were REMOVED: they match the cancel/close buttons of ordinary dialogs, and
     * resource-ids such as btn_close/dialog_dismiss were being folded into the match text.
     */
    private static final String[] SKIP_WORDS = {
            "跳过", "跳過", "跳过广告", "跳過廣告", "skip", "skip ad", "skip ads",
            "btn_skip", "tv_skip", "iv_skip", "ad_skip", "splash_skip",
            "skip_button", "skip_view", "tt_splash_skip_btn", "pangle_skip"
    };
    /**
     * Negative words matched against VISIBLE TEXT and content-description only — never against
     * resource ids. IDs like "btn_close_ad" / "ad_skip_close" are legitimate skip buttons, so
     * matching "close" on an id would kill real ads (that was a regression). A node whose label
     * reads like a cancel/close command is never pressed, even if its id contains "skip".
     */
    private static final String[] BLOCK_WORDS = {
            "取消", "关闭", "暂不", "以后再说", "不用了", "返回", "跳过取消",
            "cancel", "close", "dismiss", "not now", "no thanks"
    };
    /** Packages that must never receive an injected click. */
    private static final String[] IGNORED = {
            "com.termux", "com.android.systemui", "com.android.launcher", "com.android.launcher3",
            "com.miui.home", "com.android.settings", "com.android.keyguard", "com.android.inputmethod",
            "com.sohu.inputmethod.sogou", "com.baidu.input", "com.google.android.gms",
            // The Google search bar emits WINDOW_STATE_CHANGED while another app is opening.
            // v7 logs showed it stealing the scan window from Coolapk within 2 seconds.
            "com.google.android.googlequicksearchbox"
    };
    /**
     * Activity names that look like a splash screen. Mature rule engines (GKD) scope a rule to a
     * package + activity; without a 13000-rule subscription we approximate that by requiring the
     * window class to look like a launch/splash page. A file manager's "RemoteManagerActivity"
     * or a dialog never matches, so its in-app buttons can never be reached.
     *
     * <p>NOTE: this is a heuristic — obfuscated activities without any of these tokens will not
     * be skipped. False negatives are acceptable; false positives (pressing in-app buttons) are
     * not.
     */
    private static final String[] SPLASH_ACTIVITY_HINTS = {
            "splash", "launch", "welcome", "startup", "startactivity", "adactivity",
            "adsactivity", "flash", "guide", "loadpage", "opening"
    };

    private static final int MAX_NODES = 400;
    private static final int MAX_DEPTH = 14;

    private final AccessibilityService service;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable scanRunnable = new Runnable() {
        @Override
        public void run() {
            scan();
            // Re-arm unconditionally. An earlier version routed this through the throttled
            // schedule(), which saw the just-written lastScanAt and returned without posting —
            // the poll died after one pass, so a skip button that rendered late was never seen.
            arm(scanCfg.scanIntervalMs, true);
        }
    };

    private UxAdSkipStore.Config scanCfg;

    private String windowPkg = "";
    private long scanUntil = 0;
    /** Means "this window is done" — either we skipped an ad, or the user took over. */
    private boolean pressedThisWindow = false;
    private long lastScanAt = 0;
    private long lastDiagAt = 0;
    private long lastEventAt = 0;
    /** Own bookkeeping of a queued scan (Handler.hasCallbacks is API 24+, min here is 21). */
    private boolean scanQueued = false;
    /**
     * Silent period after our own injected click: ACTION_CLICK / dispatchGesture also emit
     * TYPE_VIEW_CLICKED, which must not be mistaken for the user taking over the app.
     */
    private long selfClickUntil = 0;

    public UxAdSkipEngine(AccessibilityService svc) {
        this.service = svc;
        reload();
    }

    /** Read the persisted switch/config; call after the settings panel changes them. */
    public void reload() {
        scanCfg = UxAdSkipStore.load(service);
    }

    /** Stop scanning immediately (called when the service unbinds). */
    public void shutdown() {
        handler.removeCallbacks(scanRunnable);
        scanQueued = false;
        scanUntil = 0;
    }

    /**
     * Apply the full accessibility configuration at runtime as well as in the service xml.
     *
     * <p>An APK update does not always make the system re-read the xml meta-data while the service
     * stays bound. Setting it here guarantees window-content access and content-change events
     * without asking the user to toggle the service off and on again. Gestures are re-declared on
     * Android 8+; on older versions the manifest value remains authoritative.
     */
    public static void applyServiceInfo(AccessibilityService svc) {
        try {
            AccessibilityServiceInfo info = new AccessibilityServiceInfo();
            // Keep only the three event types the engine actually consumes.
            // VIEW_SCROLLED / VIEW_LONG_CLICKED were left over from v3's interaction
            // cut-off, but v4 removed them from the logic — they only woke the service
            // on every scroll anywhere in the system.
            info.eventTypes = AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED
                    | AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED
                    | AccessibilityEvent.TYPE_VIEW_CLICKED;
            info.feedbackType = AccessibilityServiceInfo.FEEDBACK_GENERIC;
            // FLAG_REPORT_VIEW_IDS makes getViewIdResourceName() return "pkg:id/name";
            // without it the smart recorder can only match widgets by text, which breaks on
            // icon-only buttons and on pages with several identical labels.
            info.flags = AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS
                    | AccessibilityServiceInfo.FLAG_REPORT_VIEW_IDS;
            info.notificationTimeout = 100;
            if (Build.VERSION.SDK_INT >= 26) {
                // canPerformGestures is only on the runtime class; setting it through reflection
                // keeps the compile-time stub happy while preserving the auto clicker's gestures.
                try {
                    java.lang.reflect.Field f =
                            AccessibilityServiceInfo.class.getField("canPerformGestures");
                    f.setBoolean(info, true);
                } catch (Throwable ignored) {
                }
            }
            svc.setServiceInfo(info);
        } catch (Throwable ignored) {
        }
    }

    /** Feed from {@link UxClickService#onAccessibilityEvent(AccessibilityEvent)}. */
    public void onEvent(AccessibilityEvent event) {
        if (event == null || scanCfg == null || !scanCfg.enabled) {
            return;
        }
        // A running click loop owns the gesture channel; two simultaneous gestures can cancel
        // each other and the user expects the explicit tool to take priority.
        UxClickService svc = UxClickService.get();
        if (svc != null && svc.isRunning()) {
            return;
        }
        int type = event.getEventType();
        CharSequence raw = event.getPackageName();
        if (raw == null) {
            return;
        }
        String pkg = raw.toString();
        if (ignored(pkg) || scanCfg.isBlacklisted(pkg)) {
            return;
        }
        long now = SystemClock.uptimeMillis();

        // ---- Defence 1: an explicit user click ends the splash phase ----
        // Only TYPE_VIEW_CLICKED counts. SCROLLED/LONG_CLICKED were removed: a splash page's
        // auto-scrolling RecyclerView emitted VIEW_SCROLLED and killed the scan window before the
        // skip button ever got scanned — that was a direct cause of "skipping stopped working".
        // ACTION_CLICK / gestures we inject also produce VIEW_CLICKED, so the silent period set
        // by press() keeps those from cutting the window prematurely.
        if (type == AccessibilityEvent.TYPE_VIEW_CLICKED) {
            if (pkg.equals(windowPkg) && now >= selfClickUntil && !pressedThisWindow
                    && now < scanUntil) {
                android.util.Log.d("UxAdSkip", "CUT user click cls=" + event.getClassName());
                stopWindow();
            }
            return;
        }
        if (type == AccessibilityEvent.TYPE_VIEW_SCROLLED
                || type == AccessibilityEvent.TYPE_VIEW_LONG_CLICKED) {
            return;
        }

        if (type != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED
                && type != AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED) {
            return;
        }
        if (type == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
            // ---- Defence 2: only a genuine package switch opens a scan window ----
            // The old condition also re-armed on `now >= scanUntil`, so a dialog or Activity
            // opened inside a running app started a fresh window and tapped in-app "取消".
            if (!pkg.equals(windowPkg)) {
                // A background package's window event must not steal an open scan window.
                // v7 logs: Coolapk OPEN at :16.885, Google search bar OPEN at :18.938,
                // after which every scan targeted the search bar and the ad was ignored.
                if (!canStealWindow(pkg)) {
                    android.util.Log.d("UxAdSkip", "SKIP bg event pkg=" + pkg);
                    return;
                }
                windowPkg = pkg;
                scanUntil = now + scanCfg.scanWindowMs;
                pressedThisWindow = false;
                // A clear in-app Activity (not a splash) means the user has already navigated
                // into the app — do not open a scan window for it at all. We only hard-filter
                // obvious cases with a rich class name; obfuscated short names are still scanned
                // so ads in obfuscated apps are not lost, and the interaction cut-off protects
                // those cases.
                // NOTE: the earlier version had this condition inverted — it closed the scan
                // window for splash pages and kept it for in-app pages, which disabled skipping
                // entirely. Now we only skip opening a window for a clearly in-app Activity.
                CharSequence cls = event.getClassName();
                android.util.Log.d("UxAdSkip", "OPEN pkg=" + pkg + " cls=" + cls);
                if (cls != null && looksLikeInAppActivity(cls.toString())) {
                    android.util.Log.d("UxAdSkip", "  FILTERED as in-app");
                    scanUntil = 0;
                    return;
                }
                // OEM startup windows show the previous session's snapshot for the first
                // ~500ms; scanning earlier can tap a stale button from the old screen.
                arm(550, true);
            }
            // Same-package Activity/window switches are intentionally NOT acted on: many apps
            // transition SplashActivity -> AdActivity inside one package, and ending the window
            // there killed those ads. The interaction cut-off (Defence 1) protects in-app pages.
        } else if (pkg.equals(windowPkg) && !pressedThisWindow && now < scanUntil) {
            // Splash ads are often rendered after the window-state event and never emit another
            // one. Content changes are the signal that something (the skip button) just appeared:
            // pull the next scan forward, but coalesce bursts so a busy view cannot starve the
            // loop or hammer the main thread.
            if (now - lastEventAt >= 120) {
                lastEventAt = now;
                arm(80, false);
            }
        }
    }

    /**
     * Guard against background windows stealing the scan window. A real foreground app
     * transition is accepted; a window event from a package that is not on screen is not.
     * When the active root is null (common during MIUI splash) we let it through, otherwise
     * Coolapk's own OPEN event would be rejected before its window appears.
     */
    private boolean canStealWindow(String pkg) {
        try {
            AccessibilityNodeInfo root = service.getRootInActiveWindow();
            if (root == null) {
                return true;
            }
            CharSequence rp = root.getPackageName();
            String active = rp == null ? "" : rp.toString();
            root.recycle();
            if (active.length() == 0 || active.equals(pkg)) {
                return true;
            }
            // Launcher / system / our own app are not real foreground competitors.
            return ignored(active);
        } catch (Throwable t) {
            return true;
        }
    }

    /**
     * True only for a clearly-named in-app Activity — one that mentions settings, files,
     * profiles, etc. in its class name. Splash-like names and short/obfuscated names are NOT
     * filtered out (we still scan those, relying on the interaction cut-off). This keeps the
     * heuristic from killing coverage while removing the obvious false-positive surfaces.
     */
    private static boolean looksLikeInAppActivity(String cls) {
        String lower = cls.toLowerCase(Locale.ROOT);
        // An explicit splash/launch class name always wins — even if it also contains a token
        // like "manager" (e.g. SplashActivityManager).
        for (int i = 0; i < SPLASH_ACTIVITY_HINTS.length; i++) {
            if (lower.contains(SPLASH_ACTIVITY_HINTS[i])) {
                return false;
            }
        }
        String[] inApp = {
                "setting", "preference", "profile", "file", "browser", "remote", "manager",
                "detail", "list", "chat", "contact", "album", "gallery", "player", "reader",
                "search", "download", "transfer", "camera", "editor", "folder", "document"
        };
        for (int i = 0; i < inApp.length; i++) {
            if (lower.contains(inApp[i])) {
                return true;
            }
        }
        return false;
    }

    /** End scanning for the current window (ad skipped, user took over, or app navigated on). */
    private void stopWindow() {
        pressedThisWindow = true;
        scanUntil = 0;
        handler.removeCallbacks(scanRunnable);
        scanQueued = false;
    }

    /**
     * Post the next scan.
     *
     * @param fromLoop true for the self-rearm at the end of {@link #scan()}; always posted.
     *                 false for an event-driven scan, which must not cancel the loop.
     */
    private void arm(long delay, boolean fromLoop) {
        if (pressedThisWindow || scanCfg == null || !scanCfg.enabled) {
            handler.removeCallbacks(scanRunnable);
            scanQueued = false;
            return;
        }
        long now = SystemClock.uptimeMillis();
        if (now >= scanUntil) {
            handler.removeCallbacks(scanRunnable);
            scanQueued = false;
            return;
        }
        if (!fromLoop && scanQueued) {
            // A scan is already queued; let it run rather than pushing it further out.
            return;
        }
        handler.removeCallbacks(scanRunnable);
        scanQueued = true;
        handler.postDelayed(scanRunnable, Math.max(0, delay));
    }

    private void scan() {
        scanQueued = false;
        if (scanCfg == null || !scanCfg.enabled || pressedThisWindow) {
            return;
        }
        long now = SystemClock.uptimeMillis();
        if (now >= scanUntil) {
            handler.removeCallbacks(scanRunnable);
            return;
        }
        lastScanAt = now;
        try {
            AccessibilityNodeInfo hit = null;
            AccessibilityNodeInfo active = service.getRootInActiveWindow();
            String activePkg = active != null && active.getPackageName() != null
                    ? active.getPackageName().toString() : "null";

            // Coolapk's Pangle splash ad lives in a secondary window: the active root still
            // belongs to the app's main page and the skip button is not in that tree. The old
            // code only walked getWindows() when the active root was null, so that ad was never
            // seen at all. Scan every interactive window owned by the target package.
            java.util.List<android.view.accessibility.AccessibilityWindowInfo> wins =
                    service.getWindows();
            if (wins != null) {
                for (int i = 0; i < wins.size() && hit == null; i++) {
                    android.view.accessibility.AccessibilityWindowInfo w = wins.get(i);
                    if (w == null || w.getType() == android.view.accessibility.AccessibilityWindowInfo.TYPE_INPUT_METHOD) {
                        continue;
                    }
                    AccessibilityNodeInfo wr = w.getRoot();
                    if (wr == null) {
                        continue;
                    }
                    boolean wanted = isTargetWindowPackage(wr.getPackageName());
                    if (wanted) {
                        hit = find(wr);
                    }
                    wr.recycle();
                }
            }
            // Some ROMs omit secondary windows from getWindows(); keep the active-root path too.
            if (hit == null && active != null && isTargetWindowPackage(active.getPackageName())) {
                hit = find(active);
            }
            if (active != null) {
                active.recycle();
            }

            if (hit != null) {
                android.util.Log.d("UxAdSkip", "HIT node pkg=" + windowPkg);
                press(hit);
            } else if (now - lastDiagAt > 2500) {
                // Low-frequency diagnostic: which window tree was actually scanned.
                android.util.Log.d("UxAdSkip", "SCAN target=" + windowPkg + " active=" + activePkg
                        + " wins=" + (wins == null ? 0 : wins.size()));
                lastDiagAt = now;
            }
        } catch (Throwable t) {
            android.util.Log.d("UxAdSkip", "scan error: " + t);
        }
    }

    /** Target app windows, plus the Pangle host window only while Coolapk is being scanned. */
    private boolean isTargetWindowPackage(CharSequence pkg) {
        if (pkg == null || windowPkg == null || windowPkg.length() == 0) {
            return false;
        }
        String p = pkg.toString();
        if (p.equals(windowPkg)) {
            return true;
        }
        return "com.coolapk.market".equals(windowPkg) && p.startsWith("com.byted.pangle");
    }

    /**
     * Breadth-first walk of the visible tree. A queue with a hard node/depth cap survives ad SDKs
     * that build deep WebView trees without risking a stack overflow or an event-loop stall.
     */
    private AccessibilityNodeInfo find(AccessibilityNodeInfo root) {
        ArrayDeque<AccessibilityNodeInfo> queue = new ArrayDeque<AccessibilityNodeInfo>();
        ArrayDeque<Integer> depths = new ArrayDeque<Integer>();
        queue.add(root);
        depths.add(0);
        int seen = 0;
        while (!queue.isEmpty() && seen < MAX_NODES) {
            AccessibilityNodeInfo node = queue.poll();
            int depth = depths.poll();
            if (node == null) {
                continue;
            }
            seen++;
            try {
                AccessibilityNodeInfo target = skipTarget(node);
                if (target != null) {
                    return target;
                }
                if (depth < MAX_DEPTH) {
                    for (int i = 0; i < node.getChildCount() && seen < MAX_NODES; i++) {
                        AccessibilityNodeInfo child = node.getChild(i);
                        if (child != null) {
                            queue.add(child);
                            depths.add(depth + 1);
                        }
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        return null;
    }

    /** Return the node to press when it is an explicit, well-placed skip control, else null. */
    private AccessibilityNodeInfo skipTarget(AccessibilityNodeInfo node) {
        String text = "";
        CharSequence t = node.getText();
        CharSequence d = node.getContentDescription();
        if (t != null) {
            text += t.toString() + " ";
        }
        if (d != null) {
            text += d.toString() + " ";
        }
        String probe = text.toLowerCase(Locale.ROOT).replaceAll("\\s+", "");
        if (probe.contains("跳过") || probe.contains("skip")) {
            android.util.Log.d("UxAdSkip", "SEE text=[" + text.trim() + "] id="
                    + node.getViewIdResourceName() + " visible=" + node.isVisibleToUser()
                    + " clickable=" + node.isClickable());
        }
        // A hidden / off-screen node must never be pressed. Ad SDKs keep cached skip buttons in
        // the tree with visibility=false; without this check a previous screen's button can be
        // tapped long after it disappeared.
        if (!node.isVisibleToUser()) {
            return null;
        }
        // Text length cap (GKD uses <10): a skip label is short. Long sentences that happen to
        // contain "skip" are descriptions, not buttons. The resource-id is checked separately
        // below so its length cannot disqualify a legitimate short label.
        if (text.trim().length() > 20) {
            return null;
        }
        String lower = text.toLowerCase(Locale.ROOT);
        String compact = lower.replaceAll("\\s+", "");
        // Negative words are checked against the VISIBLE LABEL only. Checking resource ids here
        // was a regression: skip buttons with ids like "btn_close_ad" were wrongly excluded.
        for (int i = 0; i < BLOCK_WORDS.length; i++) {
            String word = BLOCK_WORDS[i].toLowerCase(Locale.ROOT);
            if (lower.contains(word) || compact.contains(word)) {
                return null;
            }
        }
        String id = node.getViewIdResourceName();
        String idLower = id == null ? "" : id.toLowerCase(Locale.ROOT);
        boolean match = false;
        for (int i = 0; i < SKIP_WORDS.length; i++) {
            String word = SKIP_WORDS[i].toLowerCase(Locale.ROOT);
            if (lower.contains(word) || compact.contains(word)
                    || idLower.contains(word)) {
                match = true;
                break;
            }
        }
        if (match) {
            Rect rr = new Rect();
            node.getBoundsInScreen(rr);
            android.util.Log.d("UxAdSkip", "MATCH text=[" + text.trim() + "] id=" + id
                    + " clickable=" + node.isClickable() + " bounds=" + rr.toShortString()
                    + " zone=" + splashZoneBounds(node));
        }
        if (!match || !splashZoneBounds(node)) {
            return null;
        }
        if (node.isClickable()) {
            return node;
        }
        // Text is often on a non-clickable TextView inside a clickable container.
        AccessibilityNodeInfo p = node.getParent();
        for (int i = 0; i < 4 && p != null; i++) {
            if (p.isClickable() && splashZoneBounds(p)) {
                return p;
            }
            p = p.getParent();
        }
        // Explicit skip words are unambiguous enough that a custom-drawn, non-clickable view
        // can be tapped by coordinate gesture. Generic close words are gone entirely, so this
        // fallback can no longer press a dialog's cancel button by mistake.
        return node;
    }

    /**
     * Splash skip buttons are small and live in the top band or along the right edge. Requiring
     * this zone (in addition to explicit "skip" text) keeps bottom-centre dialog buttons and
     * in-app controls out of reach even during an active window.
     */
    private boolean splashZoneBounds(AccessibilityNodeInfo node) {
        Rect r = new Rect();
        node.getBoundsInScreen(r);
        if (r.width() <= 0 || r.height() <= 0) {
            return false;
        }
        int w = service.getResources().getDisplayMetrics().widthPixels;
        int h = service.getResources().getDisplayMetrics().heightPixels;
        if (w <= 0 || h <= 0) {
            return false;
        }
        // Off-screen nodes are never pressed.
        if (r.right <= 0 || r.bottom <= 0 || r.left >= w || r.top >= h) {
            return false;
        }
        // A full-screen ad container or a wide banner must never be pressed.
        if (r.width() > w * 0.35f || r.height() > h * 0.18f) {
            return false;
        }
        int cx = r.centerX();
        int cy = r.centerY();
        boolean topBand = cy < h * 0.45f;
        boolean rightEdge = cx > w * 0.62f;
        // Coolapk puts its Pangle skip button at the BOTTOM-LEFT corner
        // (observed bounds [36,1769][102,1819] on 1080x2340). Accept only a tiny control
        // hugging a bottom corner — never a bottom-centre dialog button ("取消"/"关闭"),
        // which is already excluded by BLOCK_WORDS but is kept out geometrically too.
        boolean bottomCorner = cy > h * 0.70f && (cx < w * 0.25f || cx > w * 0.75f)
                && r.width() < w * 0.18f && r.height() < h * 0.10f;
        return topBand || rightEdge || bottomCorner;
    }

    private void press(AccessibilityNodeInfo node) {
        // Set the silent period BEFORE injecting: dispatchGesture (and sometimes ACTION_CLICK)
        // emits TYPE_VIEW_CLICKED, which would otherwise instantly trip the user-interaction
        // cut-off in onEvent(). A real touch from the user in the next 1.2s is still caught by
        // the later scan window, because press() also ends the current window below.
        selfClickUntil = SystemClock.uptimeMillis() + 1200;
        boolean done = false;
        try {
            done = node.performAction(AccessibilityNodeInfo.ACTION_CLICK);
        } catch (Throwable ignored) {
        }
        android.util.Log.d("UxAdSkip", "PRESS actionClick=" + done);
        Rect r = new Rect();
        node.getBoundsInScreen(r);
        if (!done && r.width() > 0 && r.height() > 0) {
            // Some ad SDK views advertise clickable=true but ignore ACTION_CLICK; a real gesture
            // at their centre is the fallback used by most open-source skip tools.
            UxClickService svc = UxClickService.get();
            if (svc != null) {
                done = svc.tapAt(r.centerX(), r.centerY());
                android.util.Log.d("UxAdSkip", "TAP fallback x=" + r.centerX()
                        + " y=" + r.centerY() + " ok=" + done);
            }
        }
        if (!done) {
            return;
        }
        pressedThisWindow = true;
        handler.removeCallbacks(scanRunnable);
        scanQueued = false;
        scanCfg.skippedCount++;
        scanCfg.lastSkipPkg = windowPkg;
        scanCfg.lastSkipAt = System.currentTimeMillis();
        UxAdSkipStore.save(service, scanCfg);
    }

    private static boolean ignored(String pkg) {
        for (int i = 0; i < IGNORED.length; i++) {
            if (pkg.startsWith(IGNORED[i])) {
                return true;
            }
        }
        return false;
    }
}
