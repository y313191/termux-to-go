package com.termux.app.ux;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * Smart recorder: records what the user taps as <em>widgets</em>, then replays the task by waiting
 * for those widgets and clicking them through the accessibility API.
 *
 * <p>Why not reuse {@link UxClickService}'s coordinate recorder: that one replays pixels. A task
 * like "open the target app, tap the check-in banner, tap 签到" survives neither a slower page
 * load (the tap lands on white space) nor a popup covering the recorded spot (the tap hits the
 * popup). Here every step stores the widget fingerprint (resource id, text, content description,
 * class) plus the window it lived in, and playback waits for the window to change and for the
 * widget to appear before clicking it. The recorded pixel stays as a last resort only.
 *
 * <p>Recording is passive on purpose: no full screen layer is added, so the user operates the
 * target app with their own finger exactly as they normally would and nothing is swallowed.
 * {@code TYPE_VIEW_CLICKED} is delivered for every app, which is where the fingerprints come
 * from. Apps that expose no clickable widgets at all (some hybrid/Flutter screens) can still be
 * recorded with the "记手势" button, which adds a coordinate tap or a swipe from a one-shot
 * transparent layer.
 */
public class UxSmartFlow {

    /** How often playback re-checks for the widget it is waiting for. */
    private static final int POLL_MS = 250;
    /** Longest a single gesture may take, so a stuck playback can always be stopped. */
    private static final int MAX_SWIPE_MS = 3000;
    /** Two clicks on the same widget inside this window are one tap, not two steps. */
    private static final int DEDUPE_MS = 320;
    /** Everything this flow decides ends up here: the only way to explain a replay after the fact. */
    private static final String TAG = "UxSmart";

    public interface Ui {
        void onTasksChanged();

        void onRecordStateChanged(boolean recording);

        void onPlayStateChanged(boolean playing, String taskName);
    }

    private final UxClickService svc;
    private final Context ctx;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private WindowManager wm;

    private static volatile Ui ui;

    public static void bindUi(Ui listener) {
        ui = listener;
    }

    // ------------------------------------------------------------------ recording state

    private boolean recording;
    private final List<UxSmartStore.Step> recSteps = new ArrayList<UxSmartStore.Step>();
    private long lastStepAt;
    private String recPkg = "";
    /** Window key ({@code pkg/class}) of the window the user is currently in. */
    private String curWin = "";

    private LinearLayout recBar;
    private TextView recCount;
    private View gestureLayer;

    /**
     * Named widgets of the screen as it looked <em>before</em> the last action.
     *
     * <p>An accessibility click event is delivered after the app has handled the tap, so by the
     * time the callback runs the next page may already be up: looking the widget up then answers
     * with the wrong screen (recording "存储空间" produced the label "音频", a row that only
     * exists on the page the tap had just opened). Snapshots are refreshed on content changes
     * while recording, so the lookup happens against the page the finger actually touched.
     */
    private final List<Snap> snaps = new ArrayList<Snap>();
    private long lastSnapAt;
    private boolean snapScheduled;

    private static class Snap {
        int l;
        int t;
        int r;
        int b;
        String pkg = "";
        String win = "";
        String viewId = "";
        String text = "";
        String desc = "";
        String cls = "";
    }

    // ------------------------------------------------------------------ playback state

    private boolean playing;
    private UxSmartStore.Task curTask;
    private int stepIdx;
    private int loopDone;
    private int loopsLeft;

    private LinearLayout playBar;
    private TextView playText;

    public UxSmartFlow(UxClickService service) {
        this.svc = service;
        this.ctx = service;
        this.wm = (WindowManager) service.getSystemService(Context.WINDOW_SERVICE);
    }

    // ------------------------------------------------------------------ state queries

    public boolean isRecording() {
        return recording;
    }

    public boolean isPlaying() {
        return playing;
    }

    public boolean isBusy() {
        return recording || playing;
    }

    // ------------------------------------------------------------------ recording

    /** Start a passive recording. Returns false when something else is already running. */
    public boolean startRecording() {
        if (recording) {
            toast("已经在录制");
            return false;
        }
        if (playing) {
            toast("任务正在回放，先停止");
            return false;
        }
        recording = true;
        recSteps.clear();
        snaps.clear();
        lastSnapAt = 0;
        recPkg = "";
        lastStepAt = SystemClock.uptimeMillis();
        curWin = "";
        showRecBar();
        scheduleSnapshot();
        Ui u = ui;
        if (u != null) {
            u.onRecordStateChanged(true);
        }
        toast("开始录制：切到目标 App 正常操作，完成后点「完成」");
        return true;
    }

    /** Finish recording. {@code save == false} throws the steps away. */
    public void stopRecording(boolean save) {
        if (!recording) {
            return;
        }
        recording = false;
        snaps.clear();
        removeGestureLayer();
        removeRecBar();
        List<UxSmartStore.Step> steps = new ArrayList<UxSmartStore.Step>(recSteps);
        int n = steps.size();
        recSteps.clear();
        Ui u = ui;
        if (u != null) {
            u.onRecordStateChanged(false);
        }
        if (!save) {
            toast("已放弃录制");
            return;
        }
        if (n == 0) {
            toast("没有录到任何操作：目标 App 可能没暴露可点击控件，试试「记手势」");
            return;
        }
        UxSmartStore.Task t = new UxSmartStore.Task();
        t.id = System.currentTimeMillis();
        t.name = "任务 " + (UxSmartStore.load(svc).size() + 1);
        t.pkg = recPkg;
        t.steps.addAll(steps);
        UxSmartStore.add(svc, t);
        toast("已保存：" + t.name + " · " + n + " 步");
        if (u != null) {
            u.onTasksChanged();
        }
    }

    /**
     * Feed from {@link UxClickService#onAccessibilityEvent}. Always call it, also while playing:
     * the window key of the current screen is what pins a step to a page.
     */
    public void onEvent(AccessibilityEvent event) {
        if (event == null) {
            return;
        }
        try {
            if (event.getEventType() == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
                String win = windowKeyOf(event);
                // Our own floating bar and gesture layer are windows as well. Letting them
                // overwrite the key would stamp every step recorded right after touching the
                // bar with "com.termux/...", and playback would then wait forever for a window
                // that only exists while recording.
                CharSequence p = event.getPackageName();
                boolean own = p != null && ctx.getPackageName().contentEquals(p);
                if (win.length() > 0 && !own) {
                    curWin = win;
                }
                return;
            }
            if (!recording) {
                return;
            }
            if (event.getEventType() == AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED
                    || event.getEventType() == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
                scheduleSnapshot();
                return;
            }
            if (event.getEventType() != AccessibilityEvent.TYPE_VIEW_CLICKED) {
                return;
            }
            recordClick(event);
        } catch (Throwable ignored) {
        }
    }

    /** Refresh the pre-click snapshot, at most every 150 ms (content changes are chatty). */
    private void scheduleSnapshot() {
        if (snapScheduled || !recording) {
            return;
        }
        long since = SystemClock.uptimeMillis() - lastSnapAt;
        long wait = since >= 150 ? 0 : 150 - since;
        snapScheduled = true;
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                snapScheduled = false;
                if (!recording) {
                    return;
                }
                takeSnapshot();
            }
        }, wait);
    }

    private void takeSnapshot() {
        List<Snap> out = new ArrayList<Snap>();
        for (AccessibilityNodeInfo root : roots()) {
            if (root == null) {
                continue;
            }
            String pkg = str(root.getPackageName());
            if (pkg.equals(ctx.getPackageName())) {
                continue;
            }
            collectSnaps(root, pkg, curWin, out, 0, 0);
        }
        if (!out.isEmpty()) {
            snaps.clear();
            snaps.addAll(out);
            lastSnapAt = SystemClock.uptimeMillis();
        }
    }

    private void collectSnaps(AccessibilityNodeInfo n, String pkg, String win, List<Snap> out,
                              int depth, int budget) {
        if (n == null || depth > 30 || budget > 800 || out.size() > 300) {
            return;
        }
        Rect r = new Rect();
        n.getBoundsInScreen(r);
        String id = str(n.getViewIdResourceName());
        String text = str(n.getText());
        String desc = str(n.getContentDescription());
        if (r.width() > 0 && r.height() > 0 && (id.length() > 0 || text.length() > 0 || desc.length() > 0)) {
            Snap s = new Snap();
            s.l = r.left;
            s.t = r.top;
            s.r = r.right;
            s.b = r.bottom;
            s.pkg = pkg;
            s.win = win;
            s.viewId = id;
            s.text = text;
            s.desc = desc;
            s.cls = str(n.getClassName());
            out.add(s);
        }
        for (int i = 0; i < n.getChildCount(); i++) {
            collectSnaps(n.getChild(i), pkg, win, out, depth + 1, budget + 1);
        }
    }

    /**
     * Named snapshot that best describes what is under the point, or null.
     *
     * <p>Not a plain "smallest rect containing the point": a settings row is a wide container
     * without a name, its title sits on the left and its summary right under it, while the finger
     * lands in the middle of the row. Ranking by "distance from the rect centre" picks the title
     * (4 px away) over the summary (58 px away), which is the label the user recognises.
     */
    private Snap pickSnap(int x, int y, String pkg) {
        Snap best = null;
        double bestScore = Double.MAX_VALUE;
        for (Snap s : snaps) {
            if (pkg.length() > 0 && s.pkg.length() > 0 && !pkg.equals(s.pkg)) {
                continue;
            }
            int w = s.r - s.l;
            int h = s.b - s.t;
            if (w <= 0 || h <= 0) {
                continue;
            }
            double cx = s.l + w / 2.0;
            double cy = s.t + h / 2.0;
            double dx = Math.abs(cx - x);
            double dy = Math.abs(cy - y);
            // Outside the widget (plus a small halo) it cannot be the one that was touched.
            if (dx > w / 2.0 + 220 || dy > h / 2.0 + 90) {
                continue;
            }
            double score = dy + dx * 0.5;
            // A settings/app row is a container whose label sits on the left and whose
            // description sits underneath: the finger lands between the two, and the description
            // often carries values that change ("已使用 85% - 还剩 9.70 GB"). Those would break
            // playback, so an id that says "title" wins and one that says "summary" loses.
            String id = s.viewId.toLowerCase();
            if (id.endsWith("/title") || id.endsWith(":id/title") || id.endsWith("_title")) {
                score -= 120;
            } else if (id.endsWith("/summary") || id.endsWith("_summary")
                    || id.endsWith("/description")) {
                score += 60;
            }
            if (score < bestScore) {
                bestScore = score;
                best = s;
            }
        }
        return best;
    }

    private void recordClick(AccessibilityEvent event) {
        CharSequence pkgSeq = event.getPackageName();
        String pkg = pkgSeq == null ? "" : pkgSeq.toString();
        // Never record our own UI (the floating bar, the panels): those taps are the operator's
        // controls, not part of the task.
        if (pkg.length() == 0 || pkg.equals(ctx.getPackageName())) {
            return;
        }
        AccessibilityNodeInfo node = event.getSource();
        if (node == null) {
            return;
        }
        UxSmartStore.Step s = new UxSmartStore.Step(UxSmartStore.TYPE_CLICK);
        s.pkg = pkg;
        s.win = curWin;
        s.viewId = str(node.getViewIdResourceName());
        s.text = str(node.getText());
        s.desc = str(node.getContentDescription());
        s.cls = str(node.getClassName());
        Rect r = new Rect();
        node.getBoundsInScreen(r);
        s.x = r.centerX();
        s.y = r.centerY();
        // The snapshot was taken before this tap was handled, so it describes the page the user
        // was looking at. Prefer it over anything read from the (possibly already replaced) tree.
        Snap snap = pickSnap(s.x, s.y, pkg);
        if (snap != null && (snap.viewId.length() > 0 || snap.text.length() > 0
                || snap.desc.length() > 0)) {
            s.viewId = snap.viewId;
            s.text = snap.text;
            s.desc = snap.desc;
            s.cls = snap.cls.length() > 0 ? snap.cls : s.cls;
            if (snap.win.length() > 0) {
                s.win = snap.win;
            }
        }
        if (s.viewId.length() == 0 && s.text.length() == 0 && s.desc.length() == 0) {
            // A click event is often delivered for the row container, which carries neither text
            // nor resource id (the label lives on the TextView inside it). Look up the deepest
            // named widget under the finger: that is the fingerprint playback can match.
            AccessibilityNodeInfo hit = nodeAt(s.x, s.y, pkg);
            if (hit != null) {
                s.viewId = str(hit.getViewIdResourceName());
                s.text = str(hit.getText());
                s.desc = str(hit.getContentDescription());
                if (s.text.length() == 0 && s.desc.length() == 0) {
                    String label = nearbyLabel(hit, 0);
                    if (label.length() > 0) {
                        s.text = label;
                    }
                }
            }
        }
        long now = SystemClock.uptimeMillis();
        s.delay = recSteps.isEmpty() ? 600 : clampDelay((int) (now - lastStepAt));
        if (isDuplicate(s, now)) {
            return;
        }
        lastStepAt = now;
        recSteps.add(s);
        Log.i(TAG, "record " + s.describe() + " win=" + s.win + " sel=" + s.selector());
        if (recPkg.length() == 0) {
            recPkg = pkg;
        }
        updateRecBar();
    }

    /** Swallow the double events some apps send for a single tap (child + parent). */
    private boolean isDuplicate(UxSmartStore.Step s, long now) {
        if (recSteps.isEmpty()) {
            return false;
        }
        UxSmartStore.Step last = recSteps.get(recSteps.size() - 1);
        if (now - lastStepAt > DEDUPE_MS) {
            return false;
        }
        if (last.x == s.x && last.y == s.y) {
            return true;
        }
        return last.viewId.length() > 0 && last.viewId.equals(s.viewId);
    }

    private String nearbyLabel(AccessibilityNodeInfo n, int depth) {
        if (n == null || depth > 2) {
            return "";
        }
        String t = str(n.getText());
        if (t.length() > 0) {
            return t;
        }
        String d = str(n.getContentDescription());
        if (d.length() > 0) {
            return d;
        }
        for (int i = 0; i < n.getChildCount(); i++) {
            String c = nearbyLabel(n.getChild(i), depth + 1);
            if (c.length() > 0) {
                return c;
            }
        }
        return "";
    }

    // ------------------------------------------------------------------ manual gesture capture

    /**
     * Let the user draw one gesture on a one-shot transparent layer: a tap becomes a coordinate
     * click step, a drag becomes a swipe step. This is the escape hatch for screens whose widgets
     * are not exposed to accessibility.
     */
    public void captureGesture() {
        if (!recording || gestureLayer != null) {
            return;
        }
        hideRecBar();
        gestureLayer = new GestureCapture();
        int[] screen = UxClickOverlay.realScreenSize(ctx);
        WindowManager.LayoutParams lp = baseLp(screen[0], screen[1]);
        lp.gravity = Gravity.TOP | Gravity.START;
        lp.x = 0;
        lp.y = 0;
        lp.flags |= WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            try {
                lp.setFitInsetsTypes(0);
            } catch (Throwable ignored) {
            }
        }
        try {
            addView(gestureLayer, lp);
        } catch (Throwable t) {
            gestureLayer = null;
            showRecBarAgain();
            toast("手势层无法显示：" + t.getClass().getSimpleName());
            return;
        }
        toast("在屏幕上点一下或划一下");
    }

    private void onGestureCaptured(float x1, float y1, float x2, float y2, int dur, boolean swipe) {
        UxSmartStore.Step s = new UxSmartStore.Step(
                swipe ? UxSmartStore.TYPE_SWIPE : UxSmartStore.TYPE_CLICK);
        s.pkg = curPkg();
        s.win = curWin;
        s.x = Math.round(x1);
        s.y = Math.round(y1);
        if (swipe) {
            s.x2 = Math.round(x2);
            s.y2 = Math.round(y2);
            s.dur = Math.max(80, Math.min(MAX_SWIPE_MS, dur));
        }
        long now = SystemClock.uptimeMillis();
        s.delay = recSteps.isEmpty() ? 600 : clampDelay((int) (now - lastStepAt));
        lastStepAt = now;
        recSteps.add(s);
        if (recPkg.length() == 0) {
            recPkg = s.pkg;
        }
        removeGestureLayer();
        showRecBarAgain();
        updateRecBar();
    }

    private String curPkg() {
        int slash = curWin.indexOf('/');
        return slash > 0 ? curWin.substring(0, slash) : recPkg;
    }

    private void removeGestureLayer() {
        if (gestureLayer != null) {
            removeView(gestureLayer);
            gestureLayer = null;
        }
    }

    /**
     * Gaps are recorded so a task keeps a human rhythm, but a long pause (the operator reading
     * the screen, taking a screenshot) must not become a 20 second stall at playback: waiting for
     * widgets already covers slow pages, so the gap is capped.
     */
    private static int clampDelay(int d) {
        if (d < 120) {
            return 120;
        }
        return Math.min(d, 4000);
    }

    // ------------------------------------------------------------------ playback

    /** Replay a task. {@code loops <= 0} means "until stopped". */
    public boolean play(final UxSmartStore.Task task, int loops) {
        if (task == null || task.steps.isEmpty()) {
            toast("任务没有步骤");
            return false;
        }
        if (recording) {
            toast("先结束录制");
            return false;
        }
        if (playing) {
            stopPlay();
        }
        curTask = UxSmartStore.copyOf(task);
        stepIdx = 0;
        loopDone = 0;
        loopsLeft = loops;
        playing = true;
        showPlayBar(curTask.name);
        Ui u = ui;
        if (u != null) {
            u.onPlayStateChanged(true, curTask.name);
        }
        handler.removeCallbacks(playTick);
        // A task is "do this on that app": if the user is still in Termux, bring the target to
        // the front first, otherwise the first step would wait for a window that is not on screen
        // and then fall back to tapping coordinates on whatever is (that is how a task once
        // switched our own app to another tab).
        String pkg = curTask.pkg == null ? "" : curTask.pkg;
        if (pkg.length() > 0 && !pkg.equals(activePackage())) {
            if (!launchApp(pkg)) {
                stopPlay();
                toast("打不开 " + pkg + "，请先手动打开目标应用");
                return false;
            }
            handler.postDelayed(playTick, 1800);
        } else {
            handler.postDelayed(playTick, 400);
        }
        return true;
    }

    /** Package of the window in front, or "" when unknown. */
    private String activePackage() {
        try {
            AccessibilityNodeInfo root = svc.getRootInActiveWindow();
            if (root != null) {
                String p = str(root.getPackageName());
                if (p.length() > 0) {
                    return p;
                }
            }
        } catch (Throwable ignored) {
        }
        int slash = curWin == null ? -1 : curWin.indexOf('/');
        return slash > 0 ? curWin.substring(0, slash) : "";
    }

    private boolean launchApp(String pkg) {
        try {
            android.content.Intent i = ctx.getPackageManager().getLaunchIntentForPackage(pkg);
            if (i == null) {
                return false;
            }
            i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private final Runnable playTick = new Runnable() {
        @Override
        public void run() {
            if (!playing || curTask == null) {
                return;
            }
            if (stepIdx >= curTask.steps.size()) {
                loopDone++;
                stepIdx = 0;
                if (loopsLeft > 0 && loopDone >= loopsLeft) {
                    String name = curTask.name;
                    stopPlay();
                    toast("任务完成：" + name);
                    return;
                }
                setPlayText("第 " + (loopDone + 1) + " 轮");
            }
            UxSmartStore.Step s = curTask.steps.get(stepIdx);
            setPlayText("运行 " + (stepIdx + 1) + "/" + curTask.steps.size() + " · " + s.describe());
            awaitStep(s, SystemClock.uptimeMillis() + timeoutOf(s));
        }
    };

    private int timeoutOf(UxSmartStore.Step s) {
        if (s.timeout > 0) {
            return s.timeout;
        }
        return curTask != null && curTask.timeout > 0 ? curTask.timeout : 6000;
    }

    /**
     * Wait for the step's preconditions, then run it.
     *
     * <p>Two things can make a step "not ready yet": the app is still on the previous page (the
     * window key does not match), or the widget is not on screen yet. Both are polled until the
     * timeout; only then does the coordinate fallback kick in.
     */
    private void awaitStep(final UxSmartStore.Step s, final long deadline) {
        if (!playing) {
            return;
        }
        boolean windowOk = windowMatches(s);
        if (s.type == UxSmartStore.TYPE_WAIT) {
            advance(Math.max(200, s.delay));
            return;
        }
        if (s.type == UxSmartStore.TYPE_BACK) {
            if (!windowOk && SystemClock.uptimeMillis() < deadline) {
                retry(s, deadline);
                return;
            }
            svc.performGlobalAction(AccessibilityService.GLOBAL_ACTION_BACK);
            advance(Math.max(300, s.delay));
            return;
        }
        if (s.type == UxSmartStore.TYPE_SWIPE) {
            if (!windowOk && SystemClock.uptimeMillis() < deadline) {
                retry(s, deadline);
                return;
            }
            doSwipe(s);
            advance(Math.max(200, s.delay));
            return;
        }
        // click
        if (!windowOk) {
            retry(s, deadline);
            return;
        }
        AccessibilityNodeInfo node = findNode(s);
        if (node != null && clickNode(node, s)) {
            Rect b = new Rect();
            node.getBoundsInScreen(b);
            Log.i(TAG, "step " + stepIdx + " click by widget " + s.selector() + " @ " + b);
            advance(Math.max(120, s.delay));
            return;
        }
        if (SystemClock.uptimeMillis() < deadline) {
            retry(s, deadline);
            return;
        }
        // Timeout: either tap where it used to be, or give up loudly. Silently clicking the wrong
        // place is what makes coordinate recorders so hard to trust.
        if (curTask != null && curTask.fallbackCoord && (s.x > 0 || s.y > 0)) {
            Log.w(TAG, "step " + stepIdx + " widget not found, fallback to " + s.x + "," + s.y
                    + " (" + s.selector() + ")");
            setPlayText("未找到「" + s.describe() + "」，按坐标点击");
            tap(s.x, s.y);
            advance(Math.max(200, s.delay));
        } else {
            String name = curTask == null ? "任务" : curTask.name;
            Log.w(TAG, "step " + stepIdx + " widget not found and fallback is off, stopping");
            stopPlay();
            toast("找不到「" + s.describe() + "」，已停止：" + name);
        }
    }

    private void retry(final UxSmartStore.Step s, final long deadline) {
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                awaitStep(s, deadline);
            }
        }, POLL_MS);
    }

    private void advance(int delayMs) {
        stepIdx++;
        handler.removeCallbacks(playTick);
        handler.postDelayed(playTick, Math.max(60, delayMs));
    }

    private boolean windowMatches(UxSmartStore.Step s) {
        if (s.win == null || s.win.length() == 0) {
            return true;
        }
        if (curWin == null || curWin.length() == 0) {
            // Nothing observed yet (service just (re)connected): trust the widget lookup instead of
            // blocking the task on a window key it never saw.
            return true;
        }
        return curWin.equals(s.win);
    }

    private void doSwipe(UxSmartStore.Step s) {
        Path p = new Path();
        p.moveTo(s.x, s.y);
        p.lineTo(s.x2, s.y2);
        dispatch(p, Math.max(80, Math.min(MAX_SWIPE_MS, s.dur)));
    }

    // ------------------------------------------------------------------ widget lookup

    /**
     * Find the widget a step points at.
     *
     * <p>Order matters: resource id is the most stable, text is what the user sees, description
     * covers icon buttons, and a full tree scan is the last resort. When several nodes match, the
     * one closest to the recorded point wins, so a list of identical "领取" buttons still resolves
     * to the right row.
     */
    /**
     * Deepest named widget under a screen point: used while recording to turn a container click
     * into a matchable selector. "Named" means it has text, a description or a resource id.
     */
    private AccessibilityNodeInfo nodeAt(int x, int y, String pkg) {
        Holder best = new Holder();
        for (AccessibilityNodeInfo root : roots()) {
            if (root == null) {
                continue;
            }
            String rp = str(root.getPackageName());
            if (pkg.length() > 0 && rp.length() > 0 && !pkg.equals(rp)) {
                continue;
            }
            scanAt(root, x, y, best, 0, 0);
        }
        return best.node;
    }

    private static class Holder {
        AccessibilityNodeInfo node;
        long area = Long.MAX_VALUE;
    }

    private void scanAt(AccessibilityNodeInfo n, int x, int y, Holder best, int depth, int budget) {
        if (n == null || depth > 30 || budget > 800) {
            return;
        }
        Rect r = new Rect();
        n.getBoundsInScreen(r);
        boolean contains = r.contains(x, y);
        if (contains) {
            boolean named = str(n.getText()).length() > 0
                    || str(n.getContentDescription()).length() > 0
                    || str(n.getViewIdResourceName()).length() > 0;
            long area = (long) r.width() * r.height();
            if (named && area > 0 && area < best.area) {
                best.area = area;
                best.node = n;
            }
        }
        for (int i = 0; i < n.getChildCount(); i++) {
            scanAt(n.getChild(i), x, y, best, depth + 1, budget + 1);
        }
    }

    private AccessibilityNodeInfo findNode(UxSmartStore.Step s) {
        List<AccessibilityNodeInfo> roots = roots();
        AccessibilityNodeInfo best = null;
        int bestScore = Integer.MIN_VALUE;
        for (AccessibilityNodeInfo root : roots) {
            if (root == null) {
                continue;
            }
            String rootPkg = str(root.getPackageName());
            if (s.pkg.length() > 0 && rootPkg.length() > 0 && !s.pkg.equals(rootPkg)) {
                continue;
            }
            List<AccessibilityNodeInfo> cands = new ArrayList<AccessibilityNodeInfo>();
            if (s.viewId.length() > 0) {
                cands.addAll(safeFindById(root, s.viewId));
            }
            if (cands.isEmpty() && s.text.length() > 0) {
                cands.addAll(safeFindByText(root, s.text));
            }
            if (cands.isEmpty() && s.desc.length() > 0) {
                collectByDesc(root, s.desc, cands, 0, 0);
            }
            if (cands.isEmpty() && s.text.length() > 0) {
                collectByText(root, s.text, cands, 0, 0);
            }
            for (AccessibilityNodeInfo n : cands) {
                int score = scoreNode(n, s);
                if (score > bestScore) {
                    bestScore = score;
                    best = n;
                }
            }
        }
        return best;
    }

    private int scoreNode(AccessibilityNodeInfo n, UxSmartStore.Step s) {
        int score = 0;
        if (!n.isVisibleToUser()) {
            score -= 100;
        }
        if (n.isClickable()) {
            score += 3;
        }
        if (s.viewId.length() > 0 && s.viewId.equals(str(n.getViewIdResourceName()))) {
            score += 40;
        }
        if (s.text.length() > 0) {
            String t = str(n.getText());
            if (s.text.equals(t)) {
                score += 25;
            } else if (t.contains(s.text)) {
                score += 10;
            } else if (s.text.contains(t) && t.length() > 0) {
                score += 5;
            }
        }
        if (s.desc.length() > 0 && s.desc.equals(str(n.getContentDescription()))) {
            score += 18;
        }
        if (s.cls.length() > 0 && s.cls.equals(str(n.getClassName()))) {
            score += 4;
        }
        Rect r = new Rect();
        n.getBoundsInScreen(r);
        if (r.width() <= 0 || r.height() <= 0) {
            score -= 50;
        } else if (s.x > 0 || s.y > 0) {
            double d = Math.hypot(r.centerX() - s.x, r.centerY() - s.y);
            // Near the recorded spot is a tie breaker, never a hard filter: layouts shift.
            score += (int) Math.max(-20, 20 - d / 40.0);
        }
        return score;
    }

    private List<AccessibilityNodeInfo> roots() {
        List<AccessibilityNodeInfo> out = new ArrayList<AccessibilityNodeInfo>();
        try {
            List<AccessibilityWindowInfo> wins = svc.getWindows();
            if (wins != null) {
                for (AccessibilityWindowInfo w : wins) {
                    AccessibilityNodeInfo r = w == null ? null : w.getRoot();
                    if (r != null) {
                        out.add(r);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        try {
            AccessibilityNodeInfo active = svc.getRootInActiveWindow();
            if (active != null) {
                out.add(active);
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private List<AccessibilityNodeInfo> safeFindById(AccessibilityNodeInfo root, String id) {
        try {
            List<AccessibilityNodeInfo> l = root.findAccessibilityNodeInfosByViewId(id);
            return l == null ? Collections.<AccessibilityNodeInfo>emptyList() : l;
        } catch (Throwable t) {
            return Collections.emptyList();
        }
    }

    private List<AccessibilityNodeInfo> safeFindByText(AccessibilityNodeInfo root, String text) {
        try {
            List<AccessibilityNodeInfo> l = root.findAccessibilityNodeInfosByText(text);
            return l == null ? Collections.<AccessibilityNodeInfo>emptyList() : l;
        } catch (Throwable t) {
            return Collections.emptyList();
        }
    }

    private void collectByDesc(AccessibilityNodeInfo n, String desc, List<AccessibilityNodeInfo> out,
                               int depth, int budget) {
        if (n == null || depth > 24 || budget > 500 || out.size() > 40) {
            return;
        }
        if (desc.equals(str(n.getContentDescription()))) {
            out.add(n);
        }
        for (int i = 0; i < n.getChildCount(); i++) {
            collectByDesc(n.getChild(i), desc, out, depth + 1, budget + 1);
        }
    }

    private void collectByText(AccessibilityNodeInfo n, String text, List<AccessibilityNodeInfo> out,
                               int depth, int budget) {
        if (n == null || depth > 24 || budget > 500 || out.size() > 40) {
            return;
        }
        String t = str(n.getText());
        if (t.equals(text) || (t.length() > 0 && t.contains(text))) {
            out.add(n);
        }
        for (int i = 0; i < n.getChildCount(); i++) {
            collectByText(n.getChild(i), text, out, depth + 1, budget + 1);
        }
    }

    /**
     * Click a node. The node itself may not be clickable (the accessibility event is often
     * delivered for the text inside a clickable row), so the parents are walked first, and only
     * then the centre of the bounds is tapped.
     */
    private boolean clickNode(AccessibilityNodeInfo n, UxSmartStore.Step s) {
        AccessibilityNodeInfo cur = n;
        for (int i = 0; i < 8 && cur != null; i++) {
            try {
                if (cur.isClickable() && cur.isEnabled()) {
                    if (cur.performAction(AccessibilityNodeInfo.ACTION_CLICK)) {
                        return true;
                    }
                }
            } catch (Throwable ignored) {
            }
            try {
                cur = cur.getParent();
            } catch (Throwable t) {
                cur = null;
            }
        }
        Rect r = new Rect();
        n.getBoundsInScreen(r);
        int x = r.width() > 0 ? r.centerX() : s.x;
        int y = r.height() > 0 ? r.centerY() : s.y;
        return x > 0 && y > 0 && tap(x, y);
    }

    // ------------------------------------------------------------------ gestures

    private boolean tap(int x, int y) {
        Path p = new Path();
        p.moveTo(x, y);
        return dispatch(p, UxClickService.TAP_MS);
    }

    private boolean dispatch(Path path, int durationMs) {
        try {
            GestureDescription.StrokeDescription stroke =
                    new GestureDescription.StrokeDescription(path, 0, durationMs);
            return svc.dispatchGesture(
                    new GestureDescription.Builder().addStroke(stroke).build(), null, null);
        } catch (Throwable t) {
            return false;
        }
    }

    public void stopPlay() {
        boolean was = playing;
        playing = false;
        handler.removeCallbacks(playTick);
        curTask = null;
        stepIdx = 0;
        removePlayBar();
        if (was) {
            Ui u = ui;
            if (u != null) {
                u.onPlayStateChanged(false, "");
            }
        }
    }

    /** Tear everything down (service unbound). */
    public void dispose() {
        if (recording) {
            stopRecording(false);
        }
        stopPlay();
        removeRecBar();
        removeGestureLayer();
    }

    // ------------------------------------------------------------------ floating bars

    private void showRecBar() {
        removeRecBar();
        LinearLayout bar = new LinearLayout(ctx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xF2101318);
        bg.setCornerRadius(dp(22));
        bar.setBackground(bg);
        bar.setPadding(dp(14), dp(7), dp(7), dp(7));

        recCount = new TextView(ctx);
        recCount.setTextSize(12f);
        recCount.setTextColor(0xFFE5E7EB);
        recCount.setText("● 录制中 0 步");
        bar.addView(recCount);

        bar.addView(barButton("记手势", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                captureGesture();
            }
        }));
        bar.addView(barButton("返回", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!recording) {
                    return;
                }
                // Records "press back" at this point of the task. The user still presses the
                // system back button themselves right after, so the recording matches reality.
                UxSmartStore.Step s = new UxSmartStore.Step(UxSmartStore.TYPE_BACK);
                s.delay = clampDelay((int) (SystemClock.uptimeMillis() - lastStepAt));
                s.pkg = curPkg();
                s.win = curWin;
                recSteps.add(s);
                lastStepAt = SystemClock.uptimeMillis();
                updateRecBar();
                toast("已记一步「返回」");
            }
        }));
        bar.addView(barButton("等 2s", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!recording) {
                    return;
                }
                UxSmartStore.Step s = new UxSmartStore.Step(UxSmartStore.TYPE_WAIT);
                s.delay = 2000;
                s.pkg = curPkg();
                s.win = curWin;
                recSteps.add(s);
                lastStepAt = SystemClock.uptimeMillis();
                updateRecBar();
            }
        }));
        bar.addView(barButton("完成", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                stopRecording(true);
            }
        }));
        bar.addView(barButton("取消", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                stopRecording(false);
            }
        }));

        WindowManager.LayoutParams lp = baseLp(WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT);
        lp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        lp.y = dp(70);
        enableDrag(bar, lp);
        try {
            addView(bar, lp);
        } catch (Throwable t) {
            toast("录制条无法显示：" + t.getClass().getSimpleName());
            return;
        }
        recBar = bar;
    }

    private void hideRecBar() {
        if (recBar != null) {
            recBar.setVisibility(View.GONE);
        }
    }

    private void showRecBarAgain() {
        if (recBar != null) {
            recBar.setVisibility(View.VISIBLE);
        }
    }

    private void updateRecBar() {
        if (recCount != null) {
            recCount.setText("● 录制中 " + recSteps.size() + " 步");
        }
    }

    private void removeRecBar() {
        if (recBar != null) {
            removeView(recBar);
            recBar = null;
            recCount = null;
        }
    }

    private void showPlayBar(String taskName) {
        removePlayBar();
        LinearLayout bar = new LinearLayout(ctx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xF2101318);
        bg.setCornerRadius(dp(22));
        bar.setBackground(bg);
        bar.setPadding(dp(14), dp(7), dp(7), dp(7));

        playText = new TextView(ctx);
        playText.setTextSize(12f);
        playText.setTextColor(0xFFE5E7EB);
        playText.setText("▶ " + taskName);
        playText.setMaxWidth(dp(210));
        playText.setSingleLine(true);
        bar.addView(playText);

        bar.addView(barButton("停止", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                stopPlay();
            }
        }));

        WindowManager.LayoutParams lp = baseLp(WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT);
        lp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        lp.y = dp(70);
        enableDrag(bar, lp);
        try {
            addView(bar, lp);
        } catch (Throwable t) {
            toast("运行条无法显示：" + t.getClass().getSimpleName());
            return;
        }
        playBar = bar;
    }

    private void setPlayText(String s) {
        if (playText != null) {
            playText.setText("▶ " + s);
        }
    }

    private void removePlayBar() {
        if (playBar != null) {
            removeView(playBar);
            playBar = null;
            playText = null;
        }
    }

    private TextView barButton(String label, View.OnClickListener l) {
        TextView b = new TextView(ctx);
        b.setText(label);
        b.setTextSize(12f);
        b.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        b.setTextColor(Color.WHITE);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0x1FFFFFFF);
        bg.setCornerRadius(dp(16));
        b.setBackground(bg);
        b.setPadding(dp(10), dp(5), dp(10), dp(5));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.leftMargin = dp(7);
        b.setLayoutParams(lp);
        b.setOnClickListener(l);
        return b;
    }

    /** Make the bar draggable, so it never sits on top of the button the task needs. */
    private void enableDrag(final View bar, final WindowManager.LayoutParams lp) {
        bar.setOnTouchListener(new View.OnTouchListener() {
            private float downX;
            private float downY;
            private int startY;
            private boolean moved;

            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downX = ev.getRawX();
                        downY = ev.getRawY();
                        startY = lp.y;
                        moved = false;
                        return false;
                    case MotionEvent.ACTION_MOVE:
                        float dy = ev.getRawY() - downY;
                        if (!moved && Math.abs(dy) > dp(6)) {
                            moved = true;
                        }
                        if (moved) {
                            lp.y = Math.max(0, (int) (startY + dy));
                            try {
                                wm.updateViewLayout(bar, lp);
                            } catch (Throwable ignored) {
                            }
                        }
                        return false;
                    default:
                        return false;
                }
            }
        });
    }

    // ------------------------------------------------------------------ windows

    private WindowManager.LayoutParams baseLp(int w, int h) {
        return new WindowManager.LayoutParams(w, h,
                WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT);
    }

    private void addView(View v, WindowManager.LayoutParams lp) {
        v.setLayoutParams(lp);
        wm.addView(v, lp);
    }

    private void removeView(View v) {
        try {
            if (wm != null && v != null && v.getParent() != null) {
                wm.removeViewImmediate(v);
            }
        } catch (Throwable ignored) {
        }
    }

    private void toast(String s) {
        try {
            Toast.makeText(ctx, s, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }

    private int dp(float v) {
        return (int) (v * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static String str(CharSequence s) {
        return s == null ? "" : s.toString().trim();
    }

    private static String windowKeyOf(AccessibilityEvent e) {
        String pkg = e.getPackageName() == null ? "" : e.getPackageName().toString();
        String cls = e.getClassName() == null ? "" : e.getClassName().toString();
        if (pkg.length() == 0) {
            return "";
        }
        return pkg + "/" + cls;
    }

    /** One-shot layer that captures a tap or a drag and then removes itself. */
    private class GestureCapture extends View {
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private float x0;
        private float y0;
        private float x1;
        private float y1;
        private long t0;
        private boolean drawing;

        GestureCapture() {
            super(ctx);
            fill.setStyle(Paint.Style.STROKE);
            fill.setStrokeWidth(dp(3));
            fill.setColor(0xFF3B82F6);
            setBackgroundColor(0x0D000000);
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    x0 = ev.getRawX();
                    y0 = ev.getRawY();
                    x1 = x0;
                    y1 = y0;
                    t0 = SystemClock.uptimeMillis();
                    drawing = true;
                    path.reset();
                    path.moveTo(ev.getX(), ev.getY());
                    invalidate();
                    return true;
                case MotionEvent.ACTION_MOVE:
                    if (drawing) {
                        x1 = ev.getRawX();
                        y1 = ev.getRawY();
                        path.lineTo(ev.getX(), ev.getY());
                        invalidate();
                    }
                    return true;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    if (!drawing) {
                        return true;
                    }
                    drawing = false;
                    x1 = ev.getRawX();
                    y1 = ev.getRawY();
                    int dur = (int) (SystemClock.uptimeMillis() - t0);
                    boolean swipe = Math.hypot(x1 - x0, y1 - y0) > dp(24);
                    onGestureCaptured(x0, y0, x1, y1, dur, swipe);
                    return true;
                default:
                    return true;
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (drawing) {
                canvas.drawPath(path, fill);
            }
        }
    }
}
