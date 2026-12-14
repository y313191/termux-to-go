package com.termux.app.ux;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityService.GestureResultCallback;
import android.accessibilityservice.GestureDescription;
import android.content.Context;
import android.content.Intent;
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
import android.provider.Settings;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

/**
 * Non-root auto clicker: records taps in a transparent accessibility overlay and replays them with
 * {@link AccessibilityService#dispatchGesture}.
 *
 * <p>Two reasons this has to be an accessibility service instead of a plain activity:
 * <ul>
 *   <li>only the accessibility API may inject touches into other apps without root;</li>
 *   <li>{@code TYPE_ACCESSIBILITY_OVERLAY} windows need no "display over other apps" grant, so the
 *       recorder and the stop bubble work on a stock device with a single toggle.</li>
 * </ul>
 *
 * <p>Recording is two-phase on purpose: a 3 second countdown pill (touch-through) lets the user
 * switch to the target app first, then a full-screen capture layer collects coordinates. The
 * control bar can pause the capture layer (it becomes touch-through) so the user may navigate
 * mid-recording and resume afterwards.
 */
public class UxClickService extends AccessibilityService {

    /** How long one injected tap stays pressed; 60 ms reads as a normal tap everywhere. */
    public static final int TAP_MS = 60;
    private static final int COUNTDOWN_STEPS = 3;
    private static final int MAX_GAP = 20000;
    private static final int MIN_GAP = 40;

    /**
     * {@code MotionEvent.FLAG_IS_ACCESSIBILITY_EVENT}: the event was produced by an
     * accessibility service. The constant only became public API in Android 11, but the value
     * is stable, so it is spelled out here to keep the check working on older releases too.
     */
    private static final int FLAG_ACCESSIBILITY_EVENT = 0x00000800;
    /** Uptime time of the last injected gesture, used to recognise the taps we made. */
    private static volatile long lastInjectUptime = 0;
    /** Screen coordinates of the last injected gesture. */
    private static volatile int lastInjectX = -1;
    private static volatile int lastInjectY = -1;

    private static volatile UxClickService instance;

    public interface Ui {
        /** A recording finished (saved or discarded). */
        void onScriptsChanged();

        /** Playback started or stopped. */
        void onPlayStateChanged(boolean playing);
    }

    private static volatile Ui ui;

    private final Handler handler = new Handler(Looper.getMainLooper());

    private WindowManager wm;
    private Context uiCtx;

    // floating controller
    private UxClickOverlay overlay;
    private UxClickStore.Settings settings;
    private UxClickStore.Script activeScript;
    private String lastOverlayError;

    // recording
    private boolean recording;
    private boolean paused;
    private CaptureView capture;
    private LinearLayout recordBar;
    private View countdownPill;
    private final List<UxClickStore.Point> recorded = new ArrayList<UxClickStore.Point>();
    private long lastTapAt;

    /** True once the capture layer sits exactly on the screen origin. */
    private boolean captureAligned;

    // splash ad skipper (shares this service's accessibility connection)
    private UxAdSkipEngine adSkip;

    // playback
    private boolean playing;
    private UxClickStore.Script current;
    private int loopsLeft;
    private int pointIndex;
    private int loopDone;

    // single point mode: repeatedly tap the marker position at a fixed interval
    private boolean singleMode;
    private int singleRuns;

    /** Whether the floating menu was visible before a recording started. */
    private boolean menuVisibleBeforeRecording;

    // ------------------------------------------------------------------ static helpers

    public static UxClickService get() {
        return instance;
    }

    public static void bindUi(Ui listener) {
        ui = listener;
    }

    public static boolean isEnabled(Context c) {
        if (instance != null) {
            return true;
        }
        try {
            String enabled = Settings.Secure.getString(c.getContentResolver(),
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (TextUtils.isEmpty(enabled)) {
                return false;
            }
            String me = c.getPackageName() + "/com.termux.app.ux.UxClickService";
            return enabled.contains(me);
        } catch (Throwable t) {
            return false;
        }
    }

    public static void openSettings(Context c) {
        try {
            Intent i = new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) {
            try {
                Intent i = new Intent(Settings.ACTION_SETTINGS);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                c.startActivity(i);
            } catch (Throwable ignored) {
            }
        }
    }

    // ------------------------------------------------------------------ lifecycle

    @Override
    protected void onServiceConnected() {
        super.onServiceConnected();
        instance = this;
        wm = (WindowManager) getSystemService(WINDOW_SERVICE);
        uiCtx = this;
        settings = UxClickStore.loadSettings(this);
        // Re-declare the config at runtime: an in-place APK update may keep the old xml meta-data
        // alive, which would leave window-content access disabled and make ad skipping a no-op.
        UxAdSkipEngine.applyServiceInfo(this);
        adSkip = new UxAdSkipEngine(this);
        overlay = new UxClickOverlay(this, new UxClickOverlay.Host() {
            @Override
            public void onMarkerMoved(int x, int y) {
                settings.markerX = x;
                settings.markerY = y;
                UxClickStore.saveSettings(UxClickService.this, settings);
            }

            @Override
            public void onMenuMoved(int x, int y) {
                settings.menuX = x;
                settings.menuY = y;
                UxClickStore.saveSettings(UxClickService.this, settings);
            }

            @Override
            public void onMarkerTapped(int x, int y) {
                tap(x, y, null);
            }

            @Override
            public void onIntervalChanged(long ms) {
                settings.intervalMs = ms;
                UxClickStore.saveSettings(UxClickService.this, settings);
            }

            @Override
            public void onLoopChanged(boolean forever, int count) {
                // The floating menu edits the loop of whichever mode is currently active.
                // Writing both fields here used to let one mode overwrite the other.
                if (settings.mode == UxClickOverlay.MODE_MULTI) {
                    settings.loopForever = forever;
                    settings.loopCount = count;
                } else {
                    settings.singleLoopForever = forever;
                    settings.singleLoopCount = count;
                }
                UxClickStore.saveSettings(UxClickService.this, settings);
            }

            @Override
            public void onConfigPicked(long scriptId) {
                settings.selectedConfigId = scriptId;
                UxClickStore.saveSettings(UxClickService.this, settings);
                activeScript = UxClickStore.find(UxClickService.this, scriptId);
                if (overlay != null) {
                    overlay.setScripts(UxClickStore.load(UxClickService.this));
                }
            }

            @Override
            public void onRecordRequested() {
                startRecording();
            }

            @Override
            public void onMarkerVisibilityChanged(boolean show) {
                settings.showMarker = show;
                UxClickStore.saveSettings(UxClickService.this, settings);
            }

            @Override
            public void onModeChanged(int mode) {
                // switchMode() stops a running loop and persists the choice, so the menu and the
                // app page can never disagree about the mode.
                switchMode(mode);
            }

            @Override
            public void onToggleRun() {
                toggleRun();
            }
        });
    }

    /**
     * Show the floating controller. Returns false when the overlay permission is missing, so the
     * caller can guide the user to the system settings.
     */
    public boolean showOverlay() {
        if (overlay == null) {
            lastOverlayError = "无障碍服务还没连上";
            return false;
        }
        if (settings == null) {
            settings = UxClickStore.loadSettings(this);
        }
        lastOverlayError = null;
        try {
            overlay.show(settings.markerX, settings.markerY);
        } catch (Throwable t) {
            lastOverlayError = "内部错误：" + t;
            return false;
        }
        if (!overlay.isVisible()) {
            String why = overlay.getLastError();
            lastOverlayError = why == null ? "窗口没有真正添加到屏幕上" : why;
            return false;
        }
        pushSettingsToOverlay();
        overlay.setMode(settings.mode);
        overlay.setScripts(UxClickStore.load(this));
        overlay.setRunning(false);
        activeScript = UxClickStore.find(this, settings.selectedConfigId);
        return true;
    }

    /**
     * Start the single point loop. The floating controller has to be up, because it holds the
     * stop button and the draggable marker.
     */
    public boolean startSingleMode() {
        UxClickService svc = this;
        if (svc.overlay == null || !svc.overlay.isVisible()) {
            if (!svc.showOverlay()) {
                return false;
            }
        }
        svc.switchMode(UxClickOverlay.MODE_SINGLE);
        svc.startSingle();
        return true;
    }

    /** Replay the selected config. Returns false when there is nothing to play. */
    public boolean startMultiMode() {
        UxClickService svc = this;
        if (svc.overlay == null || !svc.overlay.isVisible()) {
            if (!svc.showOverlay()) {
                return false;
            }
        }
        svc.switchMode(UxClickOverlay.MODE_MULTI);
        if (svc.activeScript == null || svc.activeScript.points.isEmpty()) {
            svc.toast("请先选一个配置，或录制一个新的");
            return false;
        }
        svc.play(svc.activeScript, svc.settings.loopForever ? 0 : svc.settings.loopCount);
        return true;
    }

    /** Why the last {@link #showOverlay()} failed. */
    public String getOverlayError() {
        return lastOverlayError;
    }

    /**
     * Remove the floating controller.
     *
     * <p>This always stops the run first. The injected taps live in this service, not in the
     * overlay windows, so tearing the windows down without stopping the loop would leave the
     * clicker running with nothing on screen to stop it.
     */
    public void hideOverlay() {
        stopRun();
        if (overlay != null) {
            overlay.hide();
        }
    }

    public boolean isOverlayVisible() {
        return overlay != null && overlay.isVisible();
    }

    /** Push a new interval into the floating menu. */
    public void applyInterval(long ms, boolean unitIsMs) {
        if (settings == null) {
            settings = UxClickStore.loadSettings(this);
        }
        settings.intervalMs = ms;
        settings.unitIsMs = unitIsMs;
        UxClickStore.saveSettings(this, settings);
        pushSettingsToOverlay();
    }

    /** Push a new loop setting into the floating menu (multi point mode). */
    public void applyLoop(boolean forever, int count) {
        if (settings == null) {
            settings = UxClickStore.loadSettings(this);
        }
        settings.loopForever = forever;
        settings.loopCount = count;
        UxClickStore.saveSettings(this, settings);
        pushSettingsToOverlay();
    }

    /** Push a new loop setting into the floating menu (single point mode). */
    public void applySingleLoop(boolean forever, int count) {
        if (settings == null) {
            settings = UxClickStore.loadSettings(this);
        }
        settings.singleLoopForever = forever;
        settings.singleLoopCount = count;
        UxClickStore.saveSettings(this, settings);
        pushSettingsToOverlay();
    }

    /**
     * Send the loop values of the active mode to the floating menu.
     *
     * <p>Single point and config playback keep separate loop settings. Sending the shared
     * values made the menu show "repeat 10" in single point mode after the multi point mode
     * had been configured that way, and the reverse as well.
     */
    private void pushSettingsToOverlay() {
        if (overlay == null || settings == null) {
            return;
        }
        boolean forever;
        int count;
        if (settings.mode == UxClickOverlay.MODE_MULTI) {
            forever = settings.loopForever;
            count = settings.loopCount;
        } else {
            forever = settings.singleLoopForever;
            count = settings.singleLoopCount;
        }
        overlay.applySettings(settings.intervalMs, settings.unitIsMs, forever, count,
                settings.selectedConfigId);
        overlay.setMarkerVisible(settings.showMarker);
    }

    /**
     * Switch between single point and multi point mode.
     *
     * <p>A running job is stopped first: the two modes run completely different things, so a
     * job that was started in the other mode must not keep going.
     */
    public void switchMode(int mode) {
        int want = (mode == UxClickOverlay.MODE_MULTI) ? UxClickOverlay.MODE_MULTI
                : UxClickOverlay.MODE_SINGLE;
        if (settings == null) {
            settings = UxClickStore.loadSettings(this);
        }
        if (settings.mode == want && overlay != null && overlay.getMode() == want) {
            return;
        }
        stopRun();
        settings.mode = want;
        UxClickStore.saveSettings(this, settings);
        if (overlay != null) {
            overlay.setMode(want);
            // Refresh the menu's loop fields for the mode we just switched to.
            pushSettingsToOverlay();
        }
        Ui u = ui;
        if (u != null) {
            u.onPlayStateChanged(false);
        }
    }

    /** The mode the clicker currently runs in. */
    public int getMode() {
        if (settings == null) {
            settings = UxClickStore.loadSettings(this);
        }
        return settings.mode;
    }

    /**
     * Start or stop whatever the current mode runs.
     *
     * <p>The two modes are fully separated: single point repeats one click at the marker,
     * multi point replays the selected config.
     */
    private void toggleRun() {
        if (playing || singleMode) {
            stopRun();
            return;
        }
        if (getMode() == UxClickOverlay.MODE_MULTI) {
            if (activeScript == null || activeScript.points.isEmpty()) {
                toast("请先选一个配置，或录制一个新的");
                return;
            }
            play(activeScript, settings.loopForever ? 0 : settings.loopCount);
            return;
        }
        startSingle();
    }

    /** Repeatedly tap the marker position until stopped. */
    private void startSingle() {
        if (settings == null) {
            settings = UxClickStore.loadSettings(this);
        }
        int x = settings.markerX;
        int y = settings.markerY;
        if (x < 0 || y < 0) {
            if (overlay != null) {
                x = overlay.getMarkerX();
                y = overlay.getMarkerY();
            }
        }
        if (x < 0 || y < 0) {
            toast("还没有设置点击位置");
            return;
        }
        // Keep the stored target in sync with the one actually used. The loop reads the
        // position from the settings on every tick, so a stale value there would make the
        // run stop immediately.
        if (settings.markerX != x || settings.markerY != y) {
            settings.markerX = x;
            settings.markerY = y;
            UxClickStore.saveSettings(this, settings);
        }
        singleMode = true;
        singleRuns = 0;
        if (overlay != null) {
            overlay.setRunning(true);
        }
        Ui u = ui;
        if (u != null) {
            u.onPlayStateChanged(true);
        }
        handler.postDelayed(singleStep, Math.max(50, settings.intervalMs));
    }

    private final Runnable singleStep = new Runnable() {
        @Override
        public void run() {
            if (!singleMode || settings == null) {
                return;
            }
            // Safety net: the injected taps must never outlive the controller. If the floating
            // layer is gone (closed, crashed, service restarted) there is nothing left on screen
            // to stop the run, so the loop has to terminate by itself.
            if (overlay == null || !overlay.isVisible()) {
                stopRun();
                return;
            }
            int x = settings.markerX;
            int y = settings.markerY;
            // Follow the marker while the run is active: dragging the floating circle should
            // move the click target, not just the picture.
            if (overlay != null) {
                int ox = overlay.getMarkerX();
                int oy = overlay.getMarkerY();
                if (ox >= 0 && oy >= 0) {
                    x = ox;
                    y = oy;
                }
            }
            if (x < 0 || y < 0) {
                stopRun();
                return;
            }
            tap(x, y, null);
            singleRuns++;
            if (!settings.singleLoopForever && singleRuns >= settings.singleLoopCount) {
                stopRun();
                toast("执行完成：" + singleRuns + " 次");
                return;
            }
            handler.postDelayed(this, Math.max(50, settings.intervalMs));
        }
    };

    /** Stop both the single point loop and the config playback. */
    public void stopRun() {
        boolean was = playing || singleMode;
        singleMode = false;
        handler.removeCallbacks(singleStep);
        stopPlay();
        if (overlay != null) {
            overlay.setRunning(false);
            // Give the menu its touch handling back: a menu stuck in the touch-through state
            // would swallow the tap on the "stop" button of a later run.
            overlay.setMenuTouchThrough(false);
        }
        if (was) {
            Ui u = ui;
            if (u != null) {
                u.onPlayStateChanged(false);
            }
        }
    }

    @Override
    public void onAccessibilityEvent(AccessibilityEvent event) {
        if (adSkip != null) {
            adSkip.onEvent(event);
        }
    }

    /** Reload the ad skipper after its settings changed in the tool panel. */
    public void reloadAdSkip() {
        if (adSkip != null) {
            adSkip.reload();
        }
    }

    @Override
    public void onInterrupt() {
        stopRun();
        if (recording) {
            stopRecording(false);
        }
    }

    @Override
    public boolean onUnbind(Intent intent) {
        instance = null;
        if (adSkip != null) {
            adSkip.shutdown();
            adSkip = null;
        }
        stopRun();
        hideOverlay();
        if (recording) {
            stopRecording(false);
        }
        return super.onUnbind(intent);
    }

    // ------------------------------------------------------------------ recording

    public boolean isRecording() {
        return recording;
    }

    public boolean isPlaying() {
        return playing;
    }

    /**
     * True while the clicker injects taps, in either mode.
     *
     * <p>{@link #isPlaying()} only covers the config playback; the single point loop is a
     * separate flag. Both have to be reported, otherwise the stop button would stay hidden while
     * the single point loop is running.
     */
    public boolean isRunning() {
        return playing || singleMode;
    }

    /** Countdown, then arm the capture layer. Call from the UI thread. */
    public void startRecording() {
        if (recording || isRunning()) {
            toast(isRunning() ? "正在自动点击，先停止再录制" : "已经在录制中");
            return;
        }
        recording = true;
        paused = false;
        recorded.clear();
        // The capture layer sits above every other overlay, so the menu would be invisible and
        // unreachable while recording. Hide it for the duration.
        menuVisibleBeforeRecording = overlay != null && overlay.isVisible();
        if (overlay != null) {
            overlay.hide();
        }
        countdown(COUNTDOWN_STEPS);
    }

    private void countdown(final int left) {
        if (!recording) {
            return;
        }
        if (left <= 0) {
            removeCountdown();
            armCapture();
            return;
        }
        showCountdown(left);
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                countdown(left - 1);
            }
        }, 1000);
    }

    private void showCountdown(int left) {
        removeCountdown();
        TextView t = new TextView(uiCtx);
        t.setText(left + " 秒后开始录制\n点一下=点击 · 划一下=滑动");
        t.setTextSize(13f);
        t.setTextColor(Color.WHITE);
        t.setGravity(Gravity.CENTER);
        t.setLineSpacing(dp(2), 1f);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xE6101318);
        bg.setCornerRadius(dp(16));
        t.setBackground(bg);
        t.setPadding(dp(18), dp(12), dp(18), dp(12));

        WindowManager.LayoutParams lp = baseLp(WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT);
        lp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        lp.y = dp(110);
        // touch-through: the user must be able to switch apps during the countdown
        lp.flags |= WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
        addWindow(t, lp);
        countdownPill = t;
    }

    private void removeCountdown() {
        if (countdownPill != null) {
            removeWindow(countdownPill);
            countdownPill = null;
        }
    }

    /**
     * Move the capture layer so that its top left corner sits exactly on the screen origin.
     *
     * <p>Android lays an accessibility overlay out inside the status bar (104 px on this
     * device), so the layer would start below it and end 104 px above the bottom of the
     * screen. The recorded points are absolute screen coordinates, so a shifted layer draws
     * every marker at the wrong place and pushes the bottom of the screen out of reach.
     *
     * <p>The offset is measured with {@link View#getLocationOnScreen(int[])}, which reports the
     * real position of the view on the display, so cutouts are covered as well. The measurement
     * has to happen after the first layout pass, otherwise the view is not placed yet and the
     * correction would be a no-op. That is why this runs from {@link #onCaptureSized()} and from
     * a delayed retry.
     */
    private void alignCaptureToScreen() {
        if (capture == null || wm == null || captureAligned) {
            return;
        }
        try {
            final int[] loc = new int[2];
            capture.getLocationOnScreen(loc);
            final WindowManager.LayoutParams lp =
                    (WindowManager.LayoutParams) capture.getLayoutParams();
            if (lp == null) {
                return;
            }
            if (loc[0] != 0 || loc[1] != 0) {
                // NO_LIMITS allows the negative offset, otherwise the window manager would
                // push the layer back below the status bar.
                lp.x -= loc[0];
                lp.y -= loc[1];
                wm.updateViewLayout(capture, lp);
            } else {
                captureAligned = true;
            }
        } catch (Throwable ignored) {
        }
    }

    /** Called by the capture layer once it has been laid out for the first time. */
    private void onCaptureSized() {
        alignCaptureToScreen();
    }

    private void armCapture() {
        capture = new CaptureView();
        captureAligned = false;
        // The capture layer needs its own layout: the shared baseLp() centres its windows
        // horizontally, which is wrong for a full screen layer, and Android insets an
        // accessibility overlay below the status bar. That inset shifts the whole layer
        // down by the status bar height (104 px on this device), so a tap on the number 7
        // was drawn on top of the 4, and taps near the bottom of the screen ended up outside
        // of the visible area.
        //
        // The layer is therefore anchored at the physical screen origin and sized to the
        // full screen. NO_LIMITS is what allows the negative offset that the alignment
        // below applies.
        int[] screen = UxClickOverlay.realScreenSize(this);
        WindowManager.LayoutParams clp = baseLp(screen[0], screen[1]);
        clp.gravity = Gravity.TOP | Gravity.START;
        clp.x = 0;
        clp.y = 0;
        clp.flags |= WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
        // Without this the window manager still cuts the layer at the navigation bar
        // (1080x2254 instead of 1080x2400), so the bottom of the screen stays unreachable.
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            try {
                clp.setFitInsetsTypes(0);
            } catch (Throwable ignored) {
            }
        }
        capture.setBackgroundColor(0x14000000);
        addWindow(capture, clp);
        // The window manager may still shift the layer (status bar, cutout). Measure where it
        // really landed and pull it back to the screen origin.
        capture.post(new Runnable() {
            @Override
            public void run() {
                alignCaptureToScreen();
            }
        });
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                alignCaptureToScreen();
            }
        }, 300);

        recordBar = buildRecordBar();
        WindowManager.LayoutParams blp = baseLp(WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT);
        blp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        blp.y = dp(70);
        addWindow(recordBar, blp);

        lastTapAt = SystemClock.uptimeMillis();
        updateBarText();
    }
    private LinearLayout buildRecordBar() {
        LinearLayout bar = new LinearLayout(uiCtx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xF2101318);
        bg.setCornerRadius(dp(22));
        bar.setBackground(bg);
        bar.setPadding(dp(14), dp(8), dp(8), dp(8));

        TextView count = new TextView(uiCtx);
        count.setTag("uxclick_count");
        count.setTextSize(12.5f);
        count.setTextColor(UxTokens.SURFACE_2);
        count.setText("0 点");
        bar.addView(count);

        bar.addView(barButton("暂停", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                togglePause();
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
        return bar;
    }

    private TextView barButton(String label, View.OnClickListener l) {
        TextView b = new TextView(uiCtx);
        b.setText(label);
        b.setTextSize(12.5f);
        b.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        b.setTextColor(Color.WHITE);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0x1FFFFFFF);
        bg.setCornerRadius(dp(16));
        b.setBackground(bg);
        b.setPadding(dp(12), dp(6), dp(12), dp(6));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.leftMargin = dp(8);
        b.setLayoutParams(lp);
        b.setOnClickListener(l);
        return b;
    }

    private void togglePause() {
        if (capture == null) {
            return;
        }
        paused = !paused;
        WindowManager.LayoutParams lp = (WindowManager.LayoutParams) capture.getLayoutParams();
        if (paused) {
            lp.flags |= WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
        } else {
            lp.flags &= ~WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
            lastTapAt = SystemClock.uptimeMillis();
        }
        try {
            wm.updateViewLayout(capture, lp);
        } catch (Throwable ignored) {
        }
        if (recordBar != null && recordBar.getChildCount() > 1) {
            ((TextView) recordBar.getChildAt(1)).setText(paused ? "继续" : "暂停");
        }
        updateBarText();
        toast(paused ? "已暂停，可自由切换页面" : "继续录制");
    }

    private void updateBarText() {
        if (recordBar == null) {
            return;
        }
        TextView count = recordBar.findViewWithTag("uxclick_count");
        if (count != null) {
            int swipes = 0;
            for (UxClickStore.Point p : recorded) {
                if (p.isSwipe()) {
                    swipes++;
                }
            }
            String text = recorded.size() + " 步" + (swipes > 0 ? "（" + swipes + " 滑）" : "")
                    + (paused ? " · 已暂停" : "");
            count.setText(text);
        }
    }

    private void onCapturedTap(float x, float y) {
        long now = SystemClock.uptimeMillis();
        int gap = (int) Math.max(MIN_GAP, Math.min(MAX_GAP, now - lastTapAt));
        lastTapAt = now;
        recorded.add(new UxClickStore.Point(Math.round(x), Math.round(y), gap));
        updateBarText();
    }

    /**
     * A drag on the capture layer becomes a swipe step: start, end, how long it took, and — when
     * the finger actually moved — the dense trajectory it followed.
     *
     * @param trail flat [x,y,...] screen coordinates sampled during the drag, or null when the
     *              finger barely moved (replay then falls back to a straight line).
     */
    private void onCapturedSwipe(float x1, float y1, float x2, float y2, int dur, int[] trail) {
        long now = SystemClock.uptimeMillis();
        int gap = (int) Math.max(MIN_GAP, Math.min(MAX_GAP, now - lastTapAt));
        lastTapAt = now;
        UxClickStore.Point p = new UxClickStore.Point(Math.round(x1), Math.round(y1), gap,
                UxClickStore.Point.TYPE_SWIPE, Math.round(x2), Math.round(y2),
                Math.max(80, Math.min(3000, dur)));
        if (trail != null && trail.length >= 4) {
            p.trail = trail;
        }
        recorded.add(p);
        updateBarText();
    }

    /** A multi-finger sweep: one trail per finger, replayed as simultaneous strokes. */
    private void onCapturedMultiSwipe(List<int[]> fingers, int dur) {
        if (fingers == null || fingers.size() < 2) {
            return;
        }
        long now = SystemClock.uptimeMillis();
        int gap = (int) Math.max(MIN_GAP, Math.min(MAX_GAP, now - lastTapAt));
        lastTapAt = now;
        int[] primary = fingers.get(0);
        UxClickStore.Point p = new UxClickStore.Point(primary[0], primary[1], gap,
                UxClickStore.Point.TYPE_SWIPE,
                primary[primary.length - 2], primary[primary.length - 1],
                Math.max(80, Math.min(3000, dur)));
        p.trail = primary;
        p.multiTrail = fingers.toArray(new int[fingers.size()][]);
        recorded.add(p);
        updateBarText();
    }

    public void stopRecording(boolean save) {
        if (!recording) {
            return;
        }
        recording = false;
        removeCountdown();
        if (capture != null) {
            removeWindow(capture);
            capture = null;
        }
        if (recordBar != null) {
            removeWindow(recordBar);
            recordBar = null;
        }
        // bring the floating menu back
        if (menuVisibleBeforeRecording && overlay != null) {
            menuVisibleBeforeRecording = false;
            overlay.show(settings != null ? settings.markerX : -1,
                    settings != null ? settings.markerY : -1);
            if (!overlay.isVisible()) {
                toast("悬浮层没能恢复：" + overlay.getLastError());
            }
            // Recording made every overlay window touch-through; restore the menu.
            overlay.setTouchThrough(false);
            pushSettingsToOverlay();
            overlay.setScripts(UxClickStore.load(this));
        }
        int n = recorded.size();
        if (save && n > 0) {
            // ask for a name before storing the script
            final List<UxClickStore.Point> points = new ArrayList<UxClickStore.Point>(recorded);
            final int[] screen = UxClickOverlay.realScreenSize(UxClickService.this);
            final int w = screen[0];
            final int h = screen[1];
            if (overlay != null) {
                overlay.showNamePrompt("配置 " + (UxClickStore.load(this).size() + 1),
                        new UxClickOverlay.NameListener() {
                            @Override
                            public void onNameConfirmed(String name) {
                                String n2 = name == null ? "" : name.trim();
                                if (n2.length() == 0) {
                                    n2 = "配置 " + (UxClickStore.load(UxClickService.this).size() + 1);
                                }
                                UxClickStore.Script s = new UxClickStore.Script();
                                s.id = System.currentTimeMillis();
                                s.name = n2;
                                s.w = w;
                                s.h = h;
                                s.points.addAll(points);
                                UxClickStore.add(UxClickService.this, s);
                                if (settings != null) {
                                    settings.selectedConfigId = s.id;
                                    UxClickStore.saveSettings(UxClickService.this, settings);
                                }
                                activeScript = s;
                                toast("已保存：" + n2);
                                afterScriptsChanged();
                            }

                            @Override
                            public void onNameCancelled() {
                                toast("已丢弃录制");
                                afterScriptsChanged();
                            }
                        });
            } else {
                UxClickStore.Script s = new UxClickStore.Script();
                s.id = System.currentTimeMillis();
                s.name = "配置 " + (UxClickStore.load(this).size() + 1);
                s.w = w;
                s.h = h;
                s.points.addAll(recorded);
                UxClickStore.add(this, s);
                toast("已保存：" + n + " 个点");
                afterScriptsChanged();
            }
        } else if (save) {
            toast("没有录制到点击");
        }
        recorded.clear();
        paused = false;
        afterScriptsChanged();
    }

    /** Push the fresh config list into the overlay menu. */
    private void afterScriptsChanged() {
        if (overlay != null) {
            overlay.setScripts(UxClickStore.load(this));
            pushSettingsToOverlay();
        }
        Ui u = ui;
        if (u != null) {
            u.onScriptsChanged();
        }
    }

    /** Transparent full screen layer that collects taps while recording. */
    private class CaptureView extends View {
        private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Rect r = new Rect();

        /**
         * Where the taps landed, in the coordinate system of this view.
         *
         * <p>The canvas of a view is always drawn at the position of the window, so the local
         * coordinates are exactly what the user sees: the marker ends up right below the
         * finger, no matter where the window manager placed the layer. The absolute screen
         * coordinates are kept separately in {@link UxClickService#recorded}, because those
         * are the ones {@link AccessibilityService#dispatchGesture} needs.
         */
        private final List<float[]> marks = new ArrayList<float[]>();

        /** Gesture in progress: raw + local start, latest point and timestamp. */
        private float downRawX;
        private float downRawY;
        private float downX;
        private float downY;
        private float curX;
        private float curY;
        private long downAt;
        private boolean tracking;

        /**
         * Dense trajectory of each finger during the current gesture, keyed by pointer id and
         * stored as a flat [x,y,x,y,...] list in view (= screen, because the capture layer is
         * pinned to the screen origin) coordinates.
         *
         * <p>This is what fixes the "stiff" replay: the old code only remembered the first and
         * last point of a drag, so a curve, a bend or a variable-speed scroll came back as one
         * straight line. Here every {@link MotionEvent} sample, including the historical points
         * Android batches between frames, is appended, then downsampled on release.
         */
        private final java.util.HashMap<Integer, List<Integer>> fingerTrails =
                new java.util.HashMap<Integer, List<Integer>>();
        /** Order in which pointers went down, so multi-finger trails keep a stable order. */
        private final List<Integer> pointerOrder = new ArrayList<Integer>();
        /** Safety cap so a long scribble can never bloat the saved script. */
        private static final int MAX_TRAIL_POINTS = 240;
        /** Drop samples closer than this (px) to the previous one; removes jitter, saves space. */
        private static final float TRAIL_MIN_STEP_PX = 2f;

        CaptureView() {
            super(uiCtx);
            ring.setStyle(Paint.Style.STROKE);
            ring.setStrokeWidth(dp(2));
            ring.setColor(0xFFFF6B35);
            fill.setStyle(Paint.Style.FILL);
            fill.setColor(0x33FF6B6B);
            text.setColor(0xFFFFFFFF);
            text.setTextSize(dp(11));
            text.setTextAlign(Paint.Align.CENTER);
        }

        @Override
        protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            // The first layout pass is the earliest moment at which the real position of the
            // layer on the display is known.
            onCaptureSized();
        }

        /**
         * Record on release, not on press: a finger that slides is a swipe, and treating its
         * landing point as a tap would turn every scroll into a stray click.
         *
         * <p>getRawX/getRawY are absolute screen coordinates, which is what dispatchGesture
         * expects. getX/getY are relative to this view, which is what the canvas works in.
         */
        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN: {
                    downRawX = ev.getRawX();
                    downRawY = ev.getRawY();
                    downX = ev.getX();
                    downY = ev.getY();
                    curX = downX;
                    curY = downY;
                    downAt = SystemClock.uptimeMillis();
                    tracking = true;
                    pointerOrder.clear();
                    fingerTrails.clear();
                    pointerOrder.add(ev.getPointerId(0));
                    List<Integer> t0 = new ArrayList<Integer>();
                    appendSample(t0, downX, downY);
                    fingerTrails.put(ev.getPointerId(0), t0);
                    invalidate();
                    return true;
                }
                case MotionEvent.ACTION_POINTER_DOWN: {
                    int idx = ev.getActionIndex();
                    int pid = ev.getPointerId(idx);
                    if (!pointerOrder.contains(pid)) {
                        pointerOrder.add(pid);
                    }
                    List<Integer> t = new ArrayList<Integer>();
                    appendSample(t, ev.getX(idx), ev.getY(idx));
                    fingerTrails.put(pid, t);
                    invalidate();
                    return true;
                }
                case MotionEvent.ACTION_MOVE: {
                    if (tracking) {
                        // One event carries several timestamped samples; the current position is
                        // the last one. Walking the historical ones keeps curves smooth.
                        for (int p = 0; p < ev.getPointerCount(); p++) {
                            int pid = ev.getPointerId(p);
                            List<Integer> t = fingerTrails.get(pid);
                            if (t == null) {
                                t = new ArrayList<Integer>();
                                fingerTrails.put(pid, t);
                            }
                            int hs = ev.getHistorySize();
                            for (int h = 0; h < hs; h++) {
                                appendSample(t, ev.getHistoricalX(p, h), ev.getHistoricalY(p, h));
                            }
                            appendSample(t, ev.getX(p), ev.getY(p));
                        }
                        curX = ev.getX(0);
                        curY = ev.getY(0);
                        invalidate();
                    }
                    return true;
                }
                case MotionEvent.ACTION_POINTER_UP: {
                    int idx = ev.getActionIndex();
                    int pid = ev.getPointerId(idx);
                    List<Integer> t = fingerTrails.get(pid);
                    if (t != null) {
                        appendSample(t, ev.getX(idx), ev.getY(idx));
                    }
                    invalidate();
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL: {
                    if (!tracking) {
                        return true;
                    }
                    tracking = false;
                    // Final sample for every finger still down at the release.
                    for (int p = 0; p < ev.getPointerCount(); p++) {
                        List<Integer> t = fingerTrails.get(ev.getPointerId(p));
                        if (t != null) {
                            appendSample(t, ev.getX(p), ev.getY(p));
                        }
                    }
                    float endRawX = ev.getRawX();
                    float endRawY = ev.getRawY();
                    int dur = (int) (SystemClock.uptimeMillis() - downAt);
                    // Distance check uses the primary finger; other fingers only exist in the
                    // multi-touch path.
                    float primaryStartX = downRawX;
                    float primaryStartY = downRawY;
                    if (fingerTrails.containsKey(ev.getPointerId(0)) && !pointerOrder.isEmpty()) {
                        List<Integer> p0 = fingerTrails.get(pointerOrder.get(0));
                        if (p0 != null && p0.size() >= 4) {
                            primaryStartX = p0.get(0);
                            primaryStartY = p0.get(1);
                        }
                    }
                    boolean swipe = Math.hypot(endRawX - primaryStartX, endRawY - primaryStartY) > dp(24);
                    // Collect per-finger trails. A finger that barely moved is dropped so a stray
                    // resting thumb does not turn a one-finger swipe into a two-finger gesture.
                    List<int[]> multi = new ArrayList<int[]>();
                    for (Integer pid : pointerOrder) {
                        List<Integer> t = fingerTrails.get(pid);
                        if (t == null || t.size() < 4) {
                            continue;
                        }
                        // Require at least some travel for secondary fingers.
                        boolean moved = true;
                        if (multi.size() > 0) {
                            moved = Math.hypot(t.get(t.size() - 2) - t.get(0), t.get(t.size() - 1) - t.get(1)) > dp(24);
                        }
                        if (moved) {
                            multi.add(toIntArray(t));
                        }
                    }
                    if (swipe && multi.size() >= 2) {
                        // Multi-finger sweep.
                        onCapturedMultiSwipe(multi, dur);
                        marks.add(new float[]{downX, downY, ev.getX(), ev.getY(), 1f});
                    } else if (swipe) {
                        int[] trail = multi.isEmpty() ? null : multi.get(0);
                        onCapturedSwipe(primaryStartX, primaryStartY, endRawX, endRawY, dur, trail);
                        marks.add(new float[]{downX, downY, ev.getX(), ev.getY(), 1f});
                    } else {
                        onCapturedTap(endRawX, endRawY);
                        marks.add(new float[]{ev.getX(), ev.getY(), 0, 0, 0f});
                    }
                    pointerOrder.clear();
                    fingerTrails.clear();
                    invalidate();
                    return true;
                }
                default:
                    return true;
            }
        }

        /** Append one sample unless it is within {@link #TRAIL_MIN_STEP_PX} of the last one. */
        private void appendSample(List<Integer> t, float x, float y) {
            if (t.size() >= MAX_TRAIL_POINTS * 2) {
                return;
            }
            if (t.size() >= 2) {
                float lx = t.get(t.size() - 2);
                float ly = t.get(t.size() - 1);
                if (Math.hypot(x - lx, y - ly) < TRAIL_MIN_STEP_PX) {
                    return;
                }
            }
            t.add(Math.round(x));
            t.add(Math.round(y));
        }

        private int[] toIntArray(List<Integer> t) {
            int[] a = new int[t.size()];
            for (int i = 0; i < a.length; i++) {
                a[i] = t.get(i);
            }
            return a;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            // Preview of the gesture while the finger is down.
            if (tracking) {
                canvas.drawLine(downX, downY, curX, curY, ring);
            }
            for (int i = 0; i < marks.size(); i++) {
                float[] m = marks.get(i);
                String label = String.valueOf(i + 1);
                if (m[4] > 0) {
                    // swipe: line from start to end, label at the start
                    canvas.drawLine(m[0], m[1], m[2], m[3], ring);
                    canvas.drawCircle(m[2], m[3], dp(6), fill);
                    canvas.drawCircle(m[2], m[3], dp(6), ring);
                    text.getTextBounds(label, 0, label.length(), r);
                    canvas.drawText(label, m[0], m[1] + r.height() / 2f, text);
                } else {
                    canvas.drawCircle(m[0], m[1], dp(13), fill);
                    canvas.drawCircle(m[0], m[1], dp(13), ring);
                    text.getTextBounds(label, 0, label.length(), r);
                    canvas.drawText(label, m[0], m[1] + r.height() / 2f, text);
                }
            }
        }
    }

    // ------------------------------------------------------------------ playback

    /**
     * Replay a script. {@code loops <= 0} means "until stopped".
     */
    public void play(UxClickStore.Script script, int loops) {
        if (script == null || script.points.isEmpty()) {
            toast("脚本是空的");
            return;
        }
        if (recording) {
            toast("请先结束录制");
            return;
        }
        // A script needs the floating controller: it holds the stop button, and without it the
        // taps would run with no way to end them.
        if (overlay == null || !overlay.isVisible()) {
            toast("请先启动悬浮控制器");
            return;
        }
        // Switching to a script ends the single point loop too, so its pending callback has to
        // go: otherwise it would keep firing and tap on top of the script.
        singleMode = false;
        handler.removeCallbacks(singleStep);
        stopPlay();
        current = UxClickStore.copyOf(script);
        loopsLeft = loops;
        loopDone = 0;
        pointIndex = 0;
        playing = true;
        if (overlay != null) {
            // The marker goes touch-through (it sits on the click target); the menu stays
            // interactive so the user can open it and stop the run.
            overlay.setRunning(true);
        }
        Ui u = ui;
        if (u != null) {
            u.onPlayStateChanged(true);
        }
        handler.postDelayed(step, Math.max(200, current.points.get(0).d));
    }

    private final Runnable step = new Runnable() {
        @Override
        public void run() {
            if (!playing || current == null || current.points.isEmpty()) {
                return;
            }
            // Same safety net as the single point loop: never keep injecting taps once the
            // floating controller is gone.
            if (overlay == null || !overlay.isVisible()) {
                stopRun();
                return;
            }
            if (pointIndex >= current.points.size()) {
                pointIndex = 0;
                loopDone++;
                if (overlay != null) {
                    overlay.setStatus("运行中 · 第 " + (loopDone + 1) + " 轮");
                }
                if (loopsLeft > 0 && loopDone >= loopsLeft) {
                    stopPlay();
                    toast("脚本执行完成：" + loopDone + " 轮");
                    return;
                }
            }
            final UxClickStore.Point p = current.points.get(pointIndex);
            pointIndex++;
            // Dispatch the gesture and, on its real completion, wait the recorded gap before the
            // next one. The old code scheduled the next point on a fixed delay measured from when
            // the gesture was *started*, ignoring how long the gesture itself ran, so playback
            // gradually drifted (and a slow drag made the following tap fire while the drag was
            // still moving). Driving off onCompleted keeps the rhythm faithful and never overlaps.
            Runnable afterGesture = new Runnable() {
                @Override
                public void run() {
                    if (!playing) {
                        return;
                    }
                    handler.postDelayed(step, nextWaitMs());
                }
            };
            boolean ok;
            if (p.isSwipe()) {
                ok = swipe(p, afterGesture);
            } else {
                ok = tap(p.x, p.y, afterGesture);
            }
            if (!ok) {
                // Dispatch was rejected (service lost, gesture rejected). Back off and try the
                // next point rather than freezing on a callback that will never fire.
                handler.postDelayed(step, 400);
            }
        }
    };

    /**
     * Time to wait *after* the current gesture finishes before the next point starts.
     *
     * <p>{@code Point.d} is the gap the recorder measured between the end of the previous action
     * and the end of this one, which already includes this gesture's own duration. Since
     * {@link #step} now waits for completion, the extra pause we still owe is
     * {@code d - duration(thisPoint)} — clamped so it never goes negative.
     */
    private int nextWaitMs() {
        if (current == null || current.points.isEmpty()) {
            return 400;
        }
        UxClickStore.Point done = current.points.get(
                (pointIndex - 1 + current.points.size()) % current.points.size());
        int dur = done.isSwipe() ? Math.max(80, Math.min(3000, done.dur)) : TAP_MS;
        int wait = done.d - dur;
        return Math.max(MIN_GAP, wait);
    }


    /**
     * True when the touch event was produced by an accessibility service, that is: by this
     * very clicker.
     *
     * <p>Termux has to be able to tell the difference. The click that starts a run is fired
     * at the marker position, and when the marker happens to sit on one of Termux's own
     * buttons the click trips that button: the "开启" button of the tool page would switch
     * the run off again right after it was started. That is exactly the "it clicks once and
     * then stops" behaviour.
     *
     * @param event the event that is about to be dispatched
     * @return true when the event is one of our own injected taps
     */
    public static boolean isInjectedEvent(MotionEvent event) {
        if (event == null) {
            return false;
        }
        // Only an active run injects taps. Requiring this keeps a manual tap made just after
        // the run stopped from being mistaken for one of our own gestures and swallowed.
        UxClickService svc = instance;
        if (svc == null || !(svc.singleMode || svc.playing)) {
            return false;
        }
        long injected = lastInjectUptime;
        if (injected <= 0) {
            return false;
        }
        long delta = event.getEventTime() - injected;
        boolean flagged = (event.getFlags() & FLAG_ACCESSIBILITY_EVENT) != 0;
        if (flagged) {
            // The platform says "this came from an accessibility service". Our own clicker
            // is the only thing that injects touches while a run is active, so the event is
            // ours as long as it belongs to the gesture we just dispatched.
            return delta > -500 && delta < 5000;
        }
        // Some builds do not flag injected gestures at all. Fall back to comparing the event
        // with the gesture we injected: same spot, same moment.
        boolean sameSpot = Math.abs(event.getRawX() - lastInjectX) <= 24
                && Math.abs(event.getRawY() - lastInjectY) <= 24;
        return sameSpot && delta > -200 && delta < 600;
    }

    /** Inject one tap at screen coordinates; used by the ad skipper's gesture fallback. */
    public boolean tapAt(int x, int y) {
        return tap(x, y, null);
    }

    private boolean tap(int x, int y, Runnable after) {
        Path path = new Path();
        path.moveTo(x, y);
        return inject(path, TAP_MS, x, y, after);
    }

    /**
     * Replay one recorded swipe.
     *
     * <p>When the recording carries a dense trajectory, the path is rebuilt through those points
     * with quadratic Bézier smoothing ({@code quadTo}), so a curve, a bend or a variable-speed
     * scroll plays back as the curve it was, not as a straight line. Multi-finger sweeps
     * ({@code multiTrail}) are dispatched as several strokes sharing one start time, which is how
     * the accessibility API represents a multi-touch gesture. A swipe with no trajectory (from an
     * older recording) falls back to the original straight {@code (x,y)->(ex,ey)} line, so old
     * scripts replay exactly as before.
     */
    private boolean swipe(UxClickStore.Point p, Runnable after) {
        int dur = Math.max(80, Math.min(3000, p.dur));
        GestureDescription.Builder builder = new GestureDescription.Builder();
        if (p.hasMultiTrail()) {
            for (int[] finger : p.multiTrail) {
                Path fp = buildSmoothPath(finger, null, null);
                if (fp.isEmpty()) {
                    continue;
                }
                builder.addStroke(new GestureDescription.StrokeDescription(fp, 0, dur));
            }
            int[] last = p.multiTrail[p.multiTrail.length - 1];
            return dispatch(builder, dur, last[last.length - 2], last[last.length - 1], after);
        }
        Path path = p.hasTrail()
                ? buildSmoothPath(p.trail, p.x, p.y)
                : straightPath(p.x, p.y, p.ex, p.ey);
        if (path.isEmpty()) {
            path = straightPath(p.x, p.y, p.ex, p.ey);
        }
        builder.addStroke(new GestureDescription.StrokeDescription(path, 0, dur));
        return dispatch(builder, dur, p.ex, p.ey, after);
    }

    private Path straightPath(int x1, int y1, int x2, int y2) {
        Path path = new Path();
        path.moveTo(x1, y1);
        path.lineTo(x2, y2);
        return path;
    }

    /**
     * Rebuild a smooth path through a dense trajectory.
     *
     * <p>Uses the classic midpoint-quadratic trick (the one most gesture recorders use): instead
     * of joining raw samples with straight {@code lineTo} segments — which produces a visibly
     * faceted, "stiff" line — each sample becomes the control point of a {@code quadTo} whose end
     * is the midpoint to the next sample. The result hugs the sampled curve while staying smooth
     * at every joint.
     *
     * @param trail flat [x,y,...] screen coordinates
     * @param fallbackX first point to use if the trail is empty, or the marker is at -1
     * @param fallbackY see {@code fallbackX}; pass null to skip the fallback
     */
    private Path buildSmoothPath(int[] trail, Integer fallbackX, Integer fallbackY) {
        Path path = new Path();
        int n = trail.length / 2;
        if (n == 0) {
            return path;
        }
        float firstX = trail[0];
        float firstY = trail[1];
        if (n == 1) {
            path.moveTo(firstX, firstY);
            return path;
        }
        path.moveTo(firstX, firstY);
        if (n == 2) {
            path.lineTo(trail[2], trail[3]);
            return path;
        }
        // Midpoint quadratic: control point = current sample, endpoint = midpoint of next segment.
        for (int i = 1; i < n - 1; i++) {
            float cx = trail[i * 2];
            float cy = trail[i * 2 + 1];
            float mx = (cx + trail[(i + 1) * 2]) / 2f;
            float my = (cy + trail[(i + 1) * 2 + 1]) / 2f;
            path.quadTo(cx, cy, mx, my);
        }
        // Final segment to the very last sample.
        path.lineTo(trail[(n - 1) * 2], trail[(n - 1) * 2 + 1]);
        return path;
    }

    /**
     * Inject a gesture built from one or more strokes.
     *
     * <p>A touchable overlay swallows the injected gesture, so the touch would land on the
     * floating circle instead of the target app. Only the marker goes transparent: it sits
     * exactly on the click target. The menu keeps its touch handling at all times because it
     * owns the "stop" button, and a menu that cannot be tapped means the run cannot be stopped.
     *
     * <p>{@code after} runs on the UI thread once the platform reports the gesture finished (or
     * rejected), so the playback loop can keep an exact rhythm instead of guessing with a fixed
     * delay.
     */
    private boolean dispatch(GestureDescription.Builder builder, int durationMs,
                             int endX, int endY, final Runnable after) {
        if (overlay != null) {
            overlay.setMarkerTouchThrough(true);
        }
        try {
            GestureDescription gesture = builder.build();
            // Remember what we are about to inject, so the app can tell our own clicks apart
            // from a real finger touch.
            lastInjectUptime = SystemClock.uptimeMillis();
            lastInjectX = endX;
            lastInjectY = endY;
            GestureResultCallback cb = (after == null) ? null : new GestureResultCallback() {
                @Override
                public void onCompleted(GestureDescription g) {
                    runAfter(after);
                }

                @Override
                public void onCancelled(GestureDescription g) {
                    runAfter(after);
                }
            };
            boolean ok = dispatchGesture(gesture, cb, handler);
            if (!ok) {
                // Rejected synchronously: still release the caller so playback does not stall.
                runAfter(after);
            }
            return ok;
        } catch (Throwable t) {
            runAfter(after);
            return false;
        } finally {
            if (overlay != null) {
                handler.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        if (overlay == null) {
                            return;
                        }
                        // Read the live state: the run may have been stopped while the gesture
                        // was in flight.
                        boolean running = playing || singleMode;
                        overlay.setMarkerTouchThrough(running);
                    }
                }, durationMs + 60);
            }
        }
    }

    /** Run a continuation exactly once, on the UI thread. */
    private void runAfter(final Runnable after) {
        if (after == null) {
            return;
        }
        handler.post(new Runnable() {
            @Override
            public void run() {
                after.run();
            }
        });
    }

    /**
     * Inject one gesture (legacy entry point that takes a ready-made path).
     *
     * <p>Kept for callers that already built a path; behaviour is the same as before the
     * trajectory rework: a single stroke, fire-and-forget unless {@code after} is supplied.
     */
    private boolean inject(Path path, int durationMs, int endX, int endY, Runnable after) {
        GestureDescription.Builder builder = new GestureDescription.Builder();
        builder.addStroke(new GestureDescription.StrokeDescription(path, 0, durationMs));
        return dispatch(builder, durationMs, endX, endY, after);
    }

    public void stopPlay() {
        boolean was = playing;
        playing = false;
        handler.removeCallbacks(step);
        current = null;
        pointIndex = 0;
        if (was) {
            Ui u = ui;
            if (u != null) {
                u.onPlayStateChanged(false);
            }
        }
    }

    // ------------------------------------------------------------------ windows

    private WindowManager.LayoutParams baseLp(int w, int h) {
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(w, h,
                WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT);
        return lp;
    }

    private void addWindow(View v, WindowManager.LayoutParams lp) {
        try {
            if (wm == null) {
                wm = (WindowManager) getSystemService(WINDOW_SERVICE);
            }
            v.setLayoutParams(lp);
            wm.addView(v, lp);
        } catch (Throwable t) {
            toast("悬浮层无法显示：" + t.getClass().getSimpleName());
        }
    }

    private void removeWindow(View v) {
        try {
            if (wm != null && v != null && v.getParent() != null) {
                wm.removeViewImmediate(v);
            }
        } catch (Throwable ignored) {
        }
    }

    private void toast(String s) {
        try {
            Toast.makeText(getApplicationContext(), s, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }

    private int dp(float v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }
}
