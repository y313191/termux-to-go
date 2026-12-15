package com.termux.app.ux;

import android.content.Context;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.InputType;
import android.text.TextWatcher;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.List;
import java.util.Locale;

/**
 * The floating control surface of the auto clicker: a draggable marker that shows where the next
 * click will land, plus an edge menu that carries every setting.
 *
 * <p>Two separate windows are used on purpose:
 * <ul>
 *   <li>the <b>marker</b> is a small, always visible circle that can be dragged anywhere;</li>
 *   <li>the <b>menu</b> is a narrow strip glued to a screen edge that expands into a panel.</li>
 * </ul>
 *
 * <p>Both live in {@code TYPE_APPLICATION_OVERLAY} windows, not accessibility overlays: Android 10
 * blocks soft keyboard input into accessibility overlays, so the delay field could not be edited
 * with the keyboard. {@code SYSTEM_ALERT_WINDOW} is already declared by Termux.
 *
 * <p>While a script is playing the menu switches to {@code FLAG_NOT_TOUCHABLE}: a touchable
 * overlay swallows the injected gestures, so the click would land on the menu instead of the app.
 */
public class UxClickOverlay {

    /** Single point mode: one click at the marker position, repeated. */
    public static final int MODE_SINGLE = 0;

    /** Multi point mode: a recorded config is replayed. */
    public static final int MODE_MULTI = 1;

    /** Callbacks the overlay raises towards the service. */
    public interface Host {
        /** The marker was dragged to a new position. */
        void onMarkerMoved(int x, int y);

        /** The menu window was dragged to a new position. */
        void onMenuMoved(int x, int y);

        /** The user tapped the marker: run one single point click at its position. */
        void onMarkerTapped(int x, int y);

        /** The delay changed. */
        void onIntervalChanged(long ms);

        /** The loop mode changed: endless when {@code forever} is true. */
        void onLoopChanged(boolean forever, int count);

        /** The user asked to start/stop the current run. */
        void onToggleRun();

        /** A saved config was picked from the menu. */
        void onConfigPicked(long scriptId);

        /** The user asked to record a new config. */
        void onRecordRequested();

        /** The user toggled the blue target circle on/off from the menu. */
        void onMarkerVisibilityChanged(boolean show);

        /** The user switched between single point and multi point from the menu's segments. */
        void onModeChanged(int mode);
    }

    private final Context ctx;
    private final Host host;
    private final WindowManager wm;

    private View marker;
    private WindowManager.LayoutParams markerLp;

    private View menu;
    private WindowManager.LayoutParams menuLp;
    private boolean menuExpanded;

    /** Position of the menu window: x is the offset from the right edge, y is the top edge. */
    private int menuPosX = 0;
    private int menuTopY = -1;

    /**
     * Button position captured when the panel opens. The panel is 144dp wide, so opening it near
     * the left edge forces the screen clamp to push the window right; remembering the original
     * spot means folding the panel back does not teleport the button away from the edge.
     */
    private int collapsedX;
    private int collapsedY;

    /** Why the last {@link #show(int, int)} failed, for the host to report. */
    private String lastError;

    // naming prompt window
    private View nameWin;
    private EditText nameInput;

    /** Callback for the naming prompt. */
    public interface NameListener {
        void onNameConfirmed(String name);

        void onNameCancelled();
    }

    // menu widgets
    private TextView loopLabel;
    private EditText intervalInput;
    private TextView unitToggle;
    private EditText countInput;
    private LinearLayout configRow;
    private TextView runBtn;
    private TextView statusLine;

    /** The panel as a whole, so a mode switch can swap its content. */
    private LinearLayout panel;

    /** Content that only exists in single point mode. */
    private LinearLayout singleBox;

    /** Content that only exists in multi point mode. */
    private LinearLayout multiBox;

    /** The title of the panel; the mode itself is shown by the segmented control below it. */
    private TextView panelTitle;

    /** The two halves of the mode switch (单点 / 多点). */
    private TextView segSingle;
    private TextView segMulti;

    /** Right-hand state text of the 点击标记 row; refreshed from {@link #applyMode()}. */
    private TextView markerStateLabel;

    private long intervalMs = 1000;
    private boolean unitIsMs;
    private boolean loopForever = true;
    private int loopCount = 10;
    private long selectedId;

    /** Which of the two modes the menu currently shows. */
    private int mode = MODE_SINGLE;

    /** True while a run is active; the run button then turns into a stop button. */
    private boolean running;

    private int markerX = -1;
    private int markerY = -1;

    /** Whether the blue target circle should be visible (single point mode). */
    private boolean markerShown = true;

    /**
     * True when the marker window ignores touches. The marker sits exactly on the click target,
     * so it has to let the injected gesture through.
     */
    private boolean markerTouchThrough;

    /**
     * True when the menu window ignores touches. Kept separate from the marker: the menu must
     * stay tappable while a script runs, otherwise the user cannot open it and press "stop".
     */
    private boolean menuTouchThrough;

    /** True while the menu window is focusable, i.e. the user is typing in a field. */
    private boolean editing;

    /** The field that currently owns the keyboard, if any. */
    private View focusedField;

    /** Guards the focus callbacks while the menu window is swapped in and out. */
    private boolean swappingFocus;

    private final Handler handler = new Handler(Looper.getMainLooper());

    /**
     * Rotation watcher. The run loop also re-reads the marker, but a stopped controller has
     * no tick to do that, so the window itself has to react when the display changes.
     */
    private android.hardware.display.DisplayManager displayManager;
    private final android.hardware.display.DisplayManager.DisplayListener displayListener =
            new android.hardware.display.DisplayManager.DisplayListener() {
                @Override
                public void onDisplayAdded(int displayId) {
                }

                @Override
                public void onDisplayRemoved(int displayId) {
                }

                @Override
                public void onDisplayChanged(int displayId) {
                    if (displayId == android.view.Display.DEFAULT_DISPLAY) {
                        adaptMarkerToScreen();
                    }
                }
            };

    private void registerDisplayWatcher() {
        if (displayManager != null) {
            return;
        }
        try {
            displayManager = (android.hardware.display.DisplayManager)
                    ctx.getSystemService(Context.DISPLAY_SERVICE);
            if (displayManager != null) {
                displayManager.registerDisplayListener(displayListener, handler);
            }
        } catch (Throwable ignored) {
            displayManager = null;
        }
    }

    private void unregisterDisplayWatcher() {
        if (displayManager == null) {
            return;
        }
        try {
            displayManager.unregisterDisplayListener(displayListener);
        } catch (Throwable ignored) {
        }
        displayManager = null;
    }

    public UxClickOverlay(Context ctx, Host host) {
        this.ctx = ctx;
        this.host = host;
        this.wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
        try {
            UxClickStore.Settings s = UxClickStore.loadSettings(ctx);
            menuPosX = s.menuX;
            menuTopY = s.menuY;
            // A fresh install starts flush against the right edge (x == 0). MIUI's
            // edge-swipe back gesture consumes a drag that starts there, which made the
            // strip look stuck to the edge. Start clear of that gesture strip instead.
            if (menuTopY < 0 && menuPosX <= 0) {
                menuPosX = dp(48);
            }
        } catch (Throwable ignored) {
            // A corrupt setting must not keep the controller from appearing.
        }
    }

    /**
     * The overlay window type. {@code TYPE_APPLICATION_OVERLAY} needs API 26; below that the
     * legacy {@code TYPE_SYSTEM_ALERT} is used, which is deprecated but still functional.
     */
    private static int overlayType() {
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            return WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY;
        }
        return WindowManager.LayoutParams.TYPE_SYSTEM_ALERT;
    }

    /** True when the app may draw over other apps. */
    public static boolean canDrawOverlays(Context c) {
        try {
            if (android.os.Build.VERSION.SDK_INT >= 23) {
                return android.provider.Settings.canDrawOverlays(c);
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * The real pixel size of the display, as {@code {width, height}}.
     *
     * <p>Two traps make the obvious approaches fail here:
     *
     * <ul>
     * <li>{@code getResources().getDisplayMetrics()} reports the size the app may draw in,
     * which leaves out the navigation bar (2254 px instead of 2400 px on this device).</li>
     * <li>{@code Display.getRealMetrics()} works, but only from a context that is bound to a
     * display. The accessibility service is not: {@code context.getDisplay()} throws
     * {@code UnsupportedOperationException} ("Context not associated with one"), so the
     * measurement never happens and the size silently degrades back to the app-usable one.</li>
     * </ul>
     *
     * <p>{@code WindowManager.getMaximumWindowMetrics()} (Android 11+) is the API that answers
     * this question correctly: it reports the largest window the display can host, so it
     * includes the status bar and the navigation bar, and it works from a service context.
     * That is also what open source auto clickers use for their overlay layers.
     */
    public static int[] realScreenSize(Context ctx) {
        int[] size = null;
        try {
            WindowManager wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
            if (wm != null && android.os.Build.VERSION.SDK_INT >= 30) {
                android.graphics.Rect bounds = wm.getMaximumWindowMetrics().getBounds();
                if (bounds.width() > 0 && bounds.height() > 0) {
                    size = new int[]{bounds.width(), bounds.height()};
                }
            }
            if (size == null && wm != null) {
                // Before Android 11 the display of the service still yields the real metrics.
                android.util.DisplayMetrics dm = new android.util.DisplayMetrics();
                wm.getDefaultDisplay().getRealMetrics(dm);
                if (dm.widthPixels > 0 && dm.heightPixels > 0) {
                    size = new int[]{dm.widthPixels, dm.heightPixels};
                }
            }
        } catch (Throwable ignored) {
        }
        if (size == null) {
            android.util.DisplayMetrics m = ctx.getResources().getDisplayMetrics();
            size = new int[]{m.widthPixels, m.heightPixels};
        }
        return size;
    }

    /** Open the system page where the overlay permission is granted. */
    public static void openOverlaySettings(Context c) {
        try {
            Intent i = new Intent(android.provider.Settings.ACTION_MANAGE_OVERLAY_PERMISSION);
            i.setData(android.net.Uri.parse("package:" + c.getPackageName()));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) {
            try {
                Intent i = new Intent(android.provider.Settings.ACTION_SETTINGS);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                c.startActivity(i);
            } catch (Throwable ignored) {
            }
        }
    }

    // ------------------------------------------------------------------ public api

    /**
     * Pull a marker that landed outside the display back into view after a rotation.
     *
     * <p>The target is kept in absolute pixels. When the device rotates from portrait
     * (1080x2340) to landscape (2340x1080) a stored {@code markerY} of 1587 lands 444 px
     * below the screen edge: the circle disappears and the injected gesture is dropped
     * outside the display, so the game never reacts. Only coordinates that no longer fit
     * are rescaled, using the fact that the other orientation has width and height swapped.
     * Because nothing is remembered, repeated rotations can never drift: once the point
     * fits the current screen it is left alone until an actual overflow occurs again.
     */
    private void adaptMarkerToScreen() {
        if (markerX < 0 || markerY < 0) {
            return;
        }
        int[] s = realScreenSize(ctx);
        int w = s[0];
        int h = s[1];
        if (w <= 0 || h <= 0) {
            return;
        }
        if (markerX > w || markerY > h) {
            // The point was defined on the other orientation (width/height exchanged).
            int nx = Math.round(markerX * (float) w / h);
            int ny = Math.round(markerY * (float) h / w);
            markerX = nx;
            markerY = ny;
            updateMarkerPosition();
            host.onMarkerMoved(nx, ny);
        }
    }

    /** Show the marker and the collapsed menu. */
    public boolean show(int markerX, int markerY) {
        lastError = null;
        registerDisplayWatcher();
        if (markerX >= 0 && markerY >= 0) {
            this.markerX = markerX;
            this.markerY = markerY;
        }
        adaptMarkerToScreen();
        try {
            // The blue target circle belongs to single point mode only. Multi point replays
            // recorded coordinates and has no need for a visible target.
            if (marker == null && mode == MODE_SINGLE && markerShown) {
                buildMarker();
            }
            if (menu == null) {
                buildMenu();
            }
        } catch (Throwable t) {
            // Building the panel can fail on a null widget; report the real reason instead of
            // blaming the overlay permission.
            Log.e("UxClickOverlay", "build failed", t);
            lastError = describe(t);
            return isVisible();
        }
        if (marker != null) {
            updateMarkerPosition();
        }
        if (!isVisible()) {
            lastError = "窗口没有真正添加到屏幕上";
        }
        return isVisible();
    }

    /** A human readable reason for the last failure. */
    public String getLastError() {
        return lastError;
    }

    private String describe(Throwable t) {
        String m = t.getMessage();
        if (m == null || m.length() == 0) {
            m = t.getClass().getSimpleName();
        }
        return m;
    }

    public void hide() {
        unregisterDisplayWatcher();
        // Close the keyboard before the windows go away: the IME is attached to the overlay
        // window, so tearing it down would leave the keyboard on screen with nothing to type
        // into.
        hideKeyboard();
        releaseKeyboard();
        removeWindow(marker);
        marker = null;
        markerLp = null;
        removeWindow(menu);
        menu = null;
        menuLp = null;
        menuExpanded = false;
        editing = false;
        markerTouchThrough = false;
        menuTouchThrough = false;
    }

    /** True when at least one overlay window is really on screen. */
    public boolean isVisible() {
        return (marker != null && marker.getParent() != null)
                || (menu != null && menu.getParent() != null);
    }

    /** Move the marker to an absolute screen position. */
    public void setMarkerPosition(int x, int y) {
        this.markerX = x;
        this.markerY = y;
        updateMarkerPosition();
    }

    public int getMarkerX() {
        adaptMarkerToScreen();
        return markerX;
    }

    public int getMarkerY() {
        adaptMarkerToScreen();
        return markerY;
    }

    /** Push the persisted settings into the menu widgets. */
    public void applySettings(long intervalMs, boolean unitIsMs, boolean loopForever,
            int loopCount, long selectedId) {
        this.intervalMs = intervalMs;
        this.unitIsMs = unitIsMs;
        this.loopForever = loopForever;
        this.loopCount = loopCount;
        this.selectedId = selectedId;
        if (intervalInput != null) {
            intervalInput.setText(formatInterval());
        }
        refreshUnitLabel();
        refreshLoopLabel();
        if (countInput != null) {
            countInput.setText(String.valueOf(loopCount));
        }
        refreshConfigChips();
    }

    /** Highlight the chip of the selected config. */
    private void refreshConfigChips() {
        if (configRow == null) {
            return;
        }
        for (int i = 0; i < configRow.getChildCount(); i++) {
            View v = configRow.getChildAt(i);
            if (v instanceof TextView) {
                Object tag = v.getTag();
                if (tag instanceof Long && (Long) tag == selectedId) {
                    TextView t = (TextView) v;
                    t.setTextColor(0xFFFFFFFF);
                    t.setBackground(UxTokens.solid(ctx, UxTokens.INK, UxTokens.RADIUS_PILL));
                } else {
                    TextView t = (TextView) v;
                    t.setTextColor(0xFF8A8A8A);
                    t.setBackground(UxTokens.solid(ctx, UxTokens.SURFACE_2, UxTokens.RADIUS_PILL));
                }
            }
        }
    }

    /** Rebuild the config chip row from the stored scripts. */
    public void setScripts(List<UxClickStore.Script> scripts) {
        if (configRow == null) {
            return;
        }
        configRow.removeAllViews();
        if (scripts == null || scripts.isEmpty()) {
            TextView empty = new TextView(ctx);
            empty.setText("暂无配置，先录制一个");
            empty.setTextSize(10.5f);
            empty.setTextColor(0x8AFFFFFF);
            empty.setLineSpacing(0, 1.15f);
            empty.setPadding(dp(2), dp(6), dp(2), dp(2));
            configRow.addView(empty);
            return;
        }
        for (int i = 0; i < scripts.size(); i++) {
            configRow.addView(configChip(scripts.get(i)));
        }
    }

    /** Reflect the run state in the menu. */
    public void setRunning(boolean running) {
        this.running = running;
        refreshRunLabel();
        if (statusLine != null) {
            statusLine.setText(running ? "运行中" : "");
            statusLine.setTextColor(running ? 0xFFFF6B35 : 0xFF8A8A8A);
        }
        // The marker sits exactly on the click target, so it must let gestures through while
        // running. The menu is kept touchable (collapsed to the narrow strip) so the user can
        // still open it and press "stop".
        setMarkerTouchThrough(running);
        // The menu keeps its touch handling in every state: it owns the stop button, so making
        // it transparent would leave the user with no way to stop the run.
        setMenuTouchThrough(false);
        if (running) {
            collapseMenu();
        }
    }

    /** Make only the marker window transparent to touches. */
    public void setMarkerTouchThrough(boolean on) {
        markerTouchThrough = on;
        applyMarkerFlags();
    }

    /**
     * Make only the menu window transparent to touches.
     *
     * <p>The menu must never be locked into the touch-through state while a script runs: it holds
     * the only "stop" button, so a menu that cannot be tapped means the run cannot be stopped.
     */
    public void setMenuTouchThrough(boolean on) {
        menuTouchThrough = on;
        applyMenuFlags();
    }

    /**
     * Make every overlay window transparent to touches. Used while recording: the capture layer
     * already covers the screen, so the controller must not swallow any touch.
     */
    public void setTouchThrough(boolean on) {
        markerTouchThrough = on;
        menuTouchThrough = on;
        applyMarkerFlags();
        applyMenuFlags();
    }

    /** True when the overlay currently lets touches pass through to the app below. */
    public boolean isTouchThrough() {
        return markerTouchThrough && menuTouchThrough;
    }

    /** True when only the menu window is currently transparent to touches. */
    public boolean isMenuTouchThrough() {
        return menuTouchThrough;
    }

    private void applyMarkerFlags() {
        if (markerLp == null) {
            return;
        }
        int flags = markerLp.flags;
        if (markerTouchThrough) {
            flags |= WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
        } else {
            flags &= ~WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
        }
        markerLp.flags = flags;
        safeUpdate(marker, markerLp);
    }

    private void applyMenuFlags() {
        if (menuLp == null) {
            return;
        }
        int flags = menuLp.flags;
        if (menuTouchThrough) {
            flags |= WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
        } else {
            flags &= ~WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
        }
        menuLp.flags = flags;
        safeUpdate(menu, menuLp);
    }

    /** The recorded config name prompt is shown by the host; nothing to do here. */
    public void setStatus(String text) {
        if (statusLine != null) {
            statusLine.setText(text);
        }
    }

    // ------------------------------------------------------------------ marker

    private void buildMarker() {
        TextView v = new TextView(ctx);
        v.setText("◎");
        v.setTextSize(22f);
        v.setTextColor(Color.WHITE);
        v.setGravity(Gravity.CENTER);
        v.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        GradientDrawable bg = new GradientDrawable();
        bg.setShape(GradientDrawable.OVAL);
        bg.setColor(UxTokens.INK);
        bg.setStroke(dp(1), 0x66FFFFFF);
        v.setBackground(bg);
        v.setContentDescription("点击位置标记");
        int size = dp(46);
        v.setLayoutParams(new ViewGroup.LayoutParams(size, size));

        markerLp = new WindowManager.LayoutParams(size, size,
                overlayType(),
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                        | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                android.graphics.PixelFormat.TRANSLUCENT);
        markerLp.gravity = Gravity.TOP | Gravity.START;
        markerLp.x = dp(10);
        markerLp.y = dp(200);

        final int[] startX = new int[1];
        final int[] startY = new int[1];
        final float[] downRawX = new float[1];
        final float[] downRawY = new float[1];
        final boolean[] moved = new boolean[1];
        v.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent ev) {
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        startX[0] = markerLp.x;
                        startY[0] = markerLp.y;
                        downRawX[0] = ev.getRawX();
                        downRawY[0] = ev.getRawY();
                        moved[0] = false;
                        return true;
                    case MotionEvent.ACTION_MOVE: {
                        float dx = ev.getRawX() - downRawX[0];
                        float dy = ev.getRawY() - downRawY[0];
                        if (!moved[0] && (Math.abs(dx) > dp(6) || Math.abs(dy) > dp(6))) {
                            moved[0] = true;
                        }
                        if (moved[0]) {
                            markerLp.x = startX[0] + Math.round(dx);
                            markerLp.y = startY[0] + Math.round(dy);
                            clampMarker();
                            safeUpdate(marker, markerLp);
                        }
                        return true;
                    }
                    case MotionEvent.ACTION_UP:
                        if (moved[0]) {
                            markerX = markerLp.x + dp(23);
                            markerY = markerLp.y + dp(23);
                            host.onMarkerMoved(markerX, markerY);
                        } else {
                            host.onMarkerTapped(markerX, markerY);
                        }
                        return true;
                    default:
                        return false;
                }
            }
        });

        marker = v;
        if (!addWindowChecked(v, markerLp)) {
            marker = null;
            markerLp = null;
        }
    }

    private void clampMarker() {
        int[] size = realScreenSize(ctx);
        int maxX = size[0] - dp(46);
        int maxY = size[1] - dp(46);
        if (markerLp.x < 0) {
            markerLp.x = 0;
        }
        if (markerLp.y < 0) {
            markerLp.y = 0;
        }
        if (markerLp.x > maxX) {
            markerLp.x = maxX;
        }
        if (markerLp.y > maxY) {
            markerLp.y = maxY;
        }
    }

    private void updateMarkerPosition() {
        if (markerLp == null) {
            return;
        }
        if (markerX < 0 || markerY < 0) {
            int[] size = realScreenSize(ctx);
            markerX = size[0] - dp(80);
            markerY = size[1] / 3;
            // The default position was just invented, so the owner still has the old (-1) value
            // in its settings. Push it back, otherwise the click loop would see an invalid
            // target and stop itself on the first tick.
            host.onMarkerMoved(markerX, markerY);
        }
        markerLp.x = markerX - dp(23);
        markerLp.y = markerY - dp(23);
        clampMarker();
        safeUpdate(marker, markerLp);
    }

    // ------------------------------------------------------------------ menu

    private void buildMenu() {
        MenuRoot root = new MenuRoot(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        // Keep the collapsed icon centred when the window is wider or taller than the icon.
        root.setGravity(Gravity.CENTER_HORIZONTAL);
        root.setTag("ux_click_menu");

        // The panel is built once and hidden until the strip is tapped.
        LinearLayout panel = buildPanel();
        panel.setVisibility(View.GONE);
        root.addView(panel, new LinearLayout.LayoutParams(-1, -2));

        // The always visible edge button. It is draggable so the user can move it out of the way,
        // and a plain tap on it opens the panel. The icon is a 2x2 grid of rounded tiles
        // (yellow / blue / grey / blue), replacing the old "≡" strip.
        GridIconView strip = new GridIconView(ctx);
        strip.setTag("ux_click_strip");
        strip.setContentDescription("打开点击器菜单");
        LinearLayout.LayoutParams stripLp = new LinearLayout.LayoutParams(dp(48), dp(48));
        stripLp.gravity = Gravity.CENTER;
        root.addView(strip, stripLp);

        if (menuTopY < 0) {
            menuTopY = realScreenSize(ctx)[1] / 2;
        }

        menuLp = new WindowManager.LayoutParams(dp(48), dp(48),
                overlayType(),
                // FLAG_NOT_TOUCH_MODAL lets touches outside the menu fall through to the app
                // below, while the window itself may still take the input focus when the user
                // types into a field.
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                android.graphics.PixelFormat.TRANSLUCENT);
        // Anchored to the top-right corner. Under TOP|END, x is the inset of the window's
        // right edge from the screen's right edge, so a larger x moves the menu further left.
        // Keeping the END anchor means the expanded panel grows to the left.
        menuLp.gravity = Gravity.TOP | Gravity.END;
        clampMenu();
        menuLp.x = menuPosX;
        menuLp.y = menuTopY;
        // The IME resizes the menu window so the edited field stays visible above the keyboard.
        menuLp.softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
                | WindowManager.LayoutParams.SOFT_INPUT_STATE_UNSPECIFIED;

        final int[] startX = new int[1];
        final int[] startY = new int[1];
        final float[] downRawX = new float[1];
        final float[] downRawY = new float[1];
        final boolean[] moved = new boolean[1];
        strip.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent ev) {
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        startX[0] = menuLp.x;
                        startY[0] = menuLp.y;
                        downRawX[0] = ev.getRawX();
                        downRawY[0] = ev.getRawY();
                        moved[0] = false;
                        return true;
                    case MotionEvent.ACTION_MOVE: {
                        float dx = ev.getRawX() - downRawX[0];
                        float dy = ev.getRawY() - downRawY[0];
                        if (!moved[0] && (Math.abs(dx) > dp(6) || Math.abs(dy) > dp(6))) {
                            moved[0] = true;
                        }
                        if (moved[0]) {
                            menuPosX = startX[0] - Math.round(dx);
                            menuTopY = startY[0] + Math.round(dy);
                            clampMenu();
                            menuLp.x = menuPosX;
                            menuLp.y = menuTopY;
                            safeUpdate(menu, menuLp);
                        }
                        return true;
                    }
                    case MotionEvent.ACTION_UP:
                        if (!moved[0]) {
                            toggleMenu();
                        } else {
                            saveMenuPosition();
                        }
                        return true;
                    default:
                        return false;
                }
            }
        });
        UxPageAnim.installClickFeedback(root);
        menu = root;
        if (!addWindowChecked(root, menuLp)) {
            menu = null;
            menuLp = null;
        }
    }

    /**
     * The floating menu's collapsed button: a square tile carrying a 2x2 grid of rounded blocks.
     * The four tiles mirror the requested icon — top-left yellow, top-right blue, bottom-left
     * grey, bottom-right blue — so the collapsed control reads as a menu/grid affordance instead
     * of the old vertical "≡" strip.
     */
    private class GridIconView extends View {
        private final Paint tilePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();

        GridIconView(Context c) {
            super(c);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0xF7FFFFFF);
            bg.setCornerRadius(dp(UxTokens.RADIUS_CARD));
            bg.setStroke(dp(1), UxTokens.BORDER);
            setBackground(bg);
            setElevation(dp(4));
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float w = getWidth();
            float h = getHeight();
            // Everything is derived from one square edge (the shorter side) and then offset so
            // the grid sits dead centre. The old code mixed w and h, so any non-square window
            // (the 44x72 strip it used to collapse into) shifted the tiles and clipped the
            // right column.
            float size = Math.min(w, h);
            float inset = size * 0.14f;
            float gap = size * 0.10f;
            float cell = (size - inset * 2f - gap) / 2f;
            float radius = cell * 0.28f;
            float x0 = (w - size) / 2f + inset;
            float y0 = (h - size) / 2f + inset;
            float x1 = x0 + cell;
            float y1 = y0 + cell;

            // Four grey steps, darkest on the diagonal - the tile shape alone carries the
            // "menu" reading, so no colour is needed.
            tile(canvas, x0, y0, x1, y1, UxTokens.INK_2, radius);
            tile(canvas, x1 + gap, y0, x1 + gap + cell, y1, UxTokens.INK, radius);
            tile(canvas, x0, y1 + gap, x1, y1 + gap + cell, 0xFFC9C9C9, radius);
            tile(canvas, x1 + gap, y1 + gap, x1 + gap + cell, y1 + gap + cell, UxTokens.INK, radius);
        }

        /** Draw one rounded tile of the 2x2 grid. */
        private void tile(Canvas c, float l, float t, float r, float b, int color, float radius) {
            rect.set(l, t, r, b);
            tilePaint.setColor(color);
            c.drawRoundRect(rect, radius, radius, tilePaint);
        }
    }

    /** Keep the whole menu window inside the screen, horizontally and vertically. */
    private void clampMenu() {
        int[] screen = realScreenSize(ctx);
        int w = menu != null && menu.getWidth() > 0 ? menu.getWidth()
                : (menuLp != null && menuLp.width > 0 ? menuLp.width : dp(48));
        int h = menu != null && menu.getHeight() > 0 ? menu.getHeight()
                : (menuLp != null && menuLp.height > 0 ? menuLp.height : dp(48));
        // With a TOP|END anchor, x is the inset of the window's right edge from the
        // screen's right edge: 0 = flush, positive = further left. WindowManager displays a
        // negative x outside the screen and clamps the window back to the edge, which is why
        // dragging left used to do nothing.
        // x = 0 is allowed on purpose: the old 20dp floor left a visible gap on the right
        // edge that the left edge (maxX) did not have, so the button could never hug the
        // right side. The icon is 48dp wide, so its centre is still far from the edge-back
        // gesture strip and remains easy to grab.
        int minX = 0;
        if (menuPosX < minX) {
            menuPosX = minX;
        }
        int maxX = Math.max(0, screen[0] - w);
        if (menuPosX > maxX) {
            menuPosX = maxX;
        }
        if (menuTopY < 0) {
            menuTopY = 0;
        }
        int maxY = Math.max(0, screen[1] - h);
        if (menuTopY > maxY) {
            menuTopY = maxY;
        }
    }

    /**
     * Report the dragged position to the service. The service owns the settings object, so it
     * must do the write; writing the file here would be overwritten the next time the service
     * persists its own copy.
     */
    private void saveMenuPosition() {
        if (host != null) {
            host.onMenuMoved(menuPosX, menuTopY);
        }
    }

    /**
     * Drag handler for the expanded panel: moves the whole menu window up and down the edge so it
     * never covers the area the user is clicking.
     */
    private View.OnTouchListener menuDragListener() {
        return new View.OnTouchListener() {
            private int startX;
            private int startY;
            private float downRawX;
            private float downRawY;
            private boolean moved;

            @Override
            public boolean onTouch(View view, MotionEvent ev) {
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        startX = menuLp != null ? menuLp.x : menuPosX;
                        startY = menuLp != null ? menuLp.y : menuTopY;
                        downRawX = ev.getRawX();
                        downRawY = ev.getRawY();
                        moved = false;
                        return true;
                    case MotionEvent.ACTION_MOVE: {
                        float dx = ev.getRawX() - downRawX;
                        float dy = ev.getRawY() - downRawY;
                        if (!moved && (Math.abs(dx) > dp(4) || Math.abs(dy) > dp(4))) {
                            moved = true;
                        }
                        if (moved && menuLp != null) {
                            menuPosX = startX - Math.round(dx);
                            menuTopY = startY + Math.round(dy);
                            clampMenu();
                            // A drag while the panel is open also decides where the button
                            // lands after collapsing.
                            collapsedX = menuPosX;
                            collapsedY = menuTopY;
                            menuLp.x = menuPosX;
                            menuLp.y = menuTopY;
                            safeUpdate(menu, menuLp);
                        }
                        return true;
                    }
                    case MotionEvent.ACTION_UP:
                        if (moved) {
                            saveMenuPosition();
                        }
                        return true;
                    default:
                        return false;
                }
            }
        };
    }

    /** Fold the panel back into the narrow edge strip. */
    private void collapseMenu() {
        if (menu == null || menuLp == null || !menuExpanded) {
            return;
        }
        ViewGroup root = (ViewGroup) menu;
        View panel = root.getChildAt(0);
        View strip = root.getChildAt(1);
        menuExpanded = false;
        panel.setVisibility(View.GONE);
        strip.setVisibility(View.VISIBLE);
        menuLp.width = dp(48);
        menuLp.height = dp(48);
        // Put the button back exactly where it was before the panel widened the window.
        menuPosX = collapsedX;
        menuTopY = collapsedY;
        menuLp.x = menuPosX;
        menuLp.y = menuTopY;
        safeUpdate(menu, menuLp);
    }

    private void toggleMenu() {
        if (menu == null || menuLp == null) {
            return;
        }
        ViewGroup root = (ViewGroup) menu;
        View panel = root.getChildAt(0);
        View strip = root.getChildAt(1);
        if (menuExpanded) {
            collapseMenu();
            return;
        }
        menuExpanded = true;
        panel.setVisibility(View.VISIBLE);
        strip.setVisibility(View.GONE);
        // Remember the button's spot: the widening clamp below may move the window, and the
        // collapsed state has to come back to this exact position.
        collapsedX = menuPosX;
        collapsedY = menuTopY;
        // Narrow enough to stay out of the way: the panel only holds one narrow column of
        // controls now, and a wide window covered a large part of the screen.
        menuLp.width = dp(144);
        menuLp.height = WindowManager.LayoutParams.WRAP_CONTENT;
        menuLp.gravity = Gravity.TOP | Gravity.END;
        // Expanding widens the window to the left; clamp in case the collapsed position was
        // close to the left edge. The right edge stays where the user dragged it.
        clampMenu();
        menuLp.x = menuPosX;
        menuLp.y = menuTopY;
        safeUpdate(menu, menuLp);
    }

    /**
     * Build the expanded panel.
     *
     * <p>The panel carries two independent modes, mirroring the tool page:
     * <ul>
     *   <li><b>单点模式</b> repeats one click at the marker position, so it only needs the
     *       interval and the loop count;</li>
     *   <li><b>多点模式</b> replays a recorded config, so it needs the config list and the
     *       record button instead of the interval field.</li>
     * </ul>
     * Both blocks live in the same view hierarchy and only one of them is visible, so
     * switching modes never touches the window flags or the keyboard state.
     */
    private LinearLayout buildPanel() {
        LinearLayout panel = new LinearLayout(ctx);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setTag("ux_click_panel");
        GradientDrawable bg = new GradientDrawable();
        // Opaque on purpose: at 85% the buttons of the app below bled through the panel and made
        // the form look dirty, which was half of the "messy" impression.
        bg.setColor(UxTokens.SURFACE);
        bg.setCornerRadius(dp(UxTokens.RADIUS_CARD));
        bg.setStroke(Math.max(1, dp(1)), UxTokens.BORDER);
        panel.setBackground(bg);
        panel.setElevation(dp(6));
        // One padding for the whole panel: every row then shares the same left and right guide
        // lines, which is what made the old version look ragged.
        panel.setPadding(dp(12), dp(8), dp(12), dp(12));
        this.panel = panel;

        // ---- Title row: title, run status, collapse. The whole row is draggable, so no grip
        // glyph is needed: a "⋮⋮" hint just stole width and looked like a dead control.
        LinearLayout head = new LinearLayout(ctx);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setPadding(0, dp(2), 0, dp(2));
        // The whole row is the drag handle; only the collapse button keeps its own click.
        head.setOnTouchListener(menuDragListener());
        // Full width, otherwise the weighted title collapses to its text and the run status
        // sits right against it instead of hugging the collapse button.
        panel.addView(head, new LinearLayout.LayoutParams(-1, dp(34)));

        panelTitle = new TextView(ctx);
        panelTitle.setText("点击器");
        panelTitle.setTextSize(13.5f);
        panelTitle.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        panelTitle.setTextColor(0xFF0A0A0A);
        panelTitle.setSingleLine(true);
        panelTitle.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, -2, 1f);
        // Flush with the panel padding so the title lines up with the section captions below.
        tlp.leftMargin = 0;
        head.addView(panelTitle, tlp);

        statusLine = new TextView(ctx);
        // Empty until a run is actually going: the header is too narrow to waste on "就绪".
        statusLine.setText("");
        statusLine.setTextSize(10.5f);
        statusLine.setTextColor(0xFFFF6B35);
        statusLine.setSingleLine(true);
        statusLine.setMaxLines(1);
        statusLine.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(-2, -2);
        slp.leftMargin = dp(8);
        slp.rightMargin = dp(8);
        head.addView(statusLine, slp);

        TextView collapse = new TextView(ctx);
        collapse.setText("‹");
        collapse.setTextSize(15f);
        collapse.setTextColor(0xE6FFFFFF);
        collapse.setGravity(Gravity.CENTER);
        collapse.setBackground(round(0xFFEEEEEE, 13, 0));
        collapse.setContentDescription("收起菜单");
        collapse.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                collapseMenu();
            }
        });
        head.addView(collapse, new LinearLayout.LayoutParams(dp(26), dp(26)));

        // ---- Mode switch: one segmented control at the top replaces "title says the mode, body
        // shows one block". Both modes are now visible, the active one is highlighted, and
        // switching no longer means going back to the app page.
        LinearLayout segBar = new LinearLayout(ctx);
        segBar.setOrientation(LinearLayout.HORIZONTAL);
        segBar.setBackground(round(0x14FFFFFF, 10, 0));
        segBar.setPadding(dp(3), dp(3), dp(3), dp(3));
        LinearLayout.LayoutParams segLp = new LinearLayout.LayoutParams(-1, dp(32));
        segLp.topMargin = dp(10);
        panel.addView(segBar, segLp);

        segSingle = segment("单点");
        segMulti = segment("多点");
        segSingle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (mode != MODE_SINGLE) {
                    host.onModeChanged(MODE_SINGLE);
                }
            }
        });
        segMulti.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (mode != MODE_MULTI) {
                    host.onModeChanged(MODE_MULTI);
                }
            }
        });
        segBar.addView(segSingle, new LinearLayout.LayoutParams(0, -1, 1f));
        LinearLayout.LayoutParams halfLp = new LinearLayout.LayoutParams(0, -1, 1f);
        halfLp.leftMargin = dp(3);
        segBar.addView(segMulti, halfLp);

        // ---- Single point block: how often the marker is clicked, and whether it shows.
        singleBox = new LinearLayout(ctx);
        singleBox.setOrientation(LinearLayout.VERTICAL);
        panel.addView(singleBox);

        singleBox.addView(section("间隔"));
        LinearLayout iv = new LinearLayout(ctx);
        iv.setOrientation(LinearLayout.HORIZONTAL);
        singleBox.addView(iv);

        intervalInput = new EditText(ctx);
        // Numbers with a decimal point: 1, 1.5, 0.25 all work.
        intervalInput.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        intervalInput.setImeOptions(EditorInfo.IME_ACTION_DONE);
        intervalInput.setTextSize(14f);
        intervalInput.setTextColor(0xFF0A0A0A);
        intervalInput.setHintTextColor(0x66FFFFFF);
        intervalInput.setSingleLine(true);
        intervalInput.setGravity(Gravity.CENTER_VERTICAL);
        intervalInput.setBackground(round(0xFFEEEEEE, 10, 0));
        intervalInput.setPadding(dp(10), 0, dp(10), 0);
        intervalInput.setText(formatInterval());
        iv.addView(intervalInput, new LinearLayout.LayoutParams(0, dp(34), 1f));

        unitToggle = new TextView(ctx);
        unitToggle.setTextSize(12.5f);
        unitToggle.setTextColor(0xFF8A8A8A);
        unitToggle.setGravity(Gravity.CENTER);
        unitToggle.setBackground(round(0xFFEEEEEE, 10, 0));
        unitToggle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                // Toggle straight between the two units: a separate drop-down popup would need its
                // own overlay window, and positioning that reliably is not worth the trouble.
                // The physical interval is kept: 2 seconds stays 2 seconds.
                unitIsMs = !unitIsMs;
                refreshUnitLabel();
                if (intervalInput != null) {
                    intervalInput.setText(formatInterval());
                }
                commitInterval();
            }
        });
        LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(dp(46), dp(34));
        ulp.leftMargin = dp(6);
        iv.addView(unitToggle, ulp);

        intervalInput.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                if (!hasFocus) {
                    commitInterval();
                    // Only hand the focus back when it really moved on: rebuilding the window
                    // also drops the focus for a moment, and releasing the keyboard right then
                    // would cancel the very request that is still on its way.
                    if (!swappingFocus && focusedField != intervalInput && !countInput.hasFocus()) {
                        // The user is done editing: hand the focus back to the app below.
                        releaseKeyboard();
                    }
                }
            }
        });
        // An overlay window is not focusable by default, so the EditText would never receive key
        // events. Make the window focusable while the field is being edited and raise the IME.
        intervalInput.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                requestKeyboard(intervalInput);
            }
        });

        // ---- Marker visibility: a switch-style row, so the label and the state share one line
        // instead of the label taking a row and the button another.
        LinearLayout markerRow = new LinearLayout(ctx);
        markerRow.setOrientation(LinearLayout.HORIZONTAL);
        markerRow.setGravity(Gravity.CENTER_VERTICAL);
        markerRow.setBackground(round(0xFFEEEEEE, 10, 0));
        markerRow.setPadding(dp(8), 0, dp(8), 0);
        LinearLayout.LayoutParams mrl = new LinearLayout.LayoutParams(-1, dp(34));
        mrl.topMargin = dp(12);
        singleBox.addView(markerRow, mrl);

        TextView markerCaption = new TextView(ctx);
        markerCaption.setText("点击标记");
        markerCaption.setTextSize(12f);
        markerCaption.setTextColor(0xFF8A8A8A);
        // The row is 120dp wide: letting the caption wrap turned it into "点击标/记".
        markerCaption.setSingleLine(true);
        markerRow.addView(markerCaption, new LinearLayout.LayoutParams(0, -2, 1f));

        final TextView markerToggle = new TextView(ctx);
        // Kept in a field so applyMode() can re-sync it whenever the host pushes new settings:
        // without this the row kept saying "已隐藏" while the marker was on screen.
        markerStateLabel = markerToggle;
        markerToggle.setTextSize(11.5f);
        markerToggle.setSingleLine(true);
        markerToggle.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        refreshMarkerToggle(markerToggle);
        LinearLayout.LayoutParams mtl = new LinearLayout.LayoutParams(-2, -1);
        // A little air between the caption and the state, otherwise it reads as one sentence.
        mtl.leftMargin = dp(6);
        markerRow.addView(markerToggle, mtl);

        markerRow.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                markerShown = !markerShown;
                refreshMarkerToggle(markerToggle);
                applyMode();
                host.onMarkerVisibilityChanged(markerShown);
            }
        });

        // ---- Multi point block: record first, then pick from the saved list.
        multiBox = new LinearLayout(ctx);
        multiBox.setOrientation(LinearLayout.VERTICAL);
        panel.addView(multiBox);

        multiBox.addView(section("录制"));
        TextView record = new TextView(ctx);
        record.setText("●  录制新配置");
        record.setTextSize(12.5f);
        record.setTextColor(0xFF8A8A8A);
        record.setGravity(Gravity.CENTER);
        record.setBackground(round(0xFFEEEEEE, 10, 0));
        record.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                host.onRecordRequested();
            }
        });
        multiBox.addView(record, new LinearLayout.LayoutParams(-1, dp(36)));

        multiBox.addView(section("配置"));
        // Grows with the list and stops at 84dp: a fixed height left a large empty hole under
        // the "暂无配置" hint when no config existed yet.
        ScrollView sc = new CappedScrollView(ctx, dp(84));
        sc.setVerticalScrollBarEnabled(false);
        configRow = new LinearLayout(ctx);
        configRow.setOrientation(LinearLayout.VERTICAL);
        configRow.setTag("ux_click_configs");
        sc.addView(configRow, new ViewGroup.LayoutParams(-1, -2));
        multiBox.addView(sc, new LinearLayout.LayoutParams(-1, -2));

        // ---- Loop: shared by both modes, so it sits below the mode-specific block.
        panel.addView(divider());
        panel.addView(section("循环"));
        LinearLayout lv = new LinearLayout(ctx);
        lv.setOrientation(LinearLayout.HORIZONTAL);
        panel.addView(lv);

        loopLabel = new TextView(ctx);
        loopLabel.setTextSize(12.5f);
        loopLabel.setTextColor(0xFF8A8A8A);
        loopLabel.setGravity(Gravity.CENTER);
        loopLabel.setBackground(round(0xFFEEEEEE, 10, 0));
        loopLabel.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                loopForever = !loopForever;
                refreshLoopLabel();
                host.onLoopChanged(loopForever, loopCount);
            }
        });
        lv.addView(loopLabel, new LinearLayout.LayoutParams(0, dp(34), 1f));

        countInput = new EditText(ctx);
        countInput.setInputType(InputType.TYPE_CLASS_NUMBER);
        countInput.setImeOptions(EditorInfo.IME_ACTION_DONE);
        countInput.setTextSize(13f);
        countInput.setTextColor(0xFF0A0A0A);
        countInput.setSingleLine(true);
        countInput.setGravity(Gravity.CENTER_VERTICAL);
        countInput.setBackground(round(0xFFEEEEEE, 10, 0));
        countInput.setPadding(dp(8), 0, dp(8), 0);
        countInput.setText(String.valueOf(loopCount));
        countInput.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                requestKeyboard(countInput);
            }
        });
        countInput.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                if (!hasFocus) {
                    commitCount();
                    if (!swappingFocus && focusedField != countInput && !intervalInput.hasFocus()) {
                        releaseKeyboard();
                    }
                }
            }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(dp(52), dp(34));
        clp.leftMargin = dp(6);
        lv.addView(countInput, clp);

        // ---- Run button: full width, its own block at the bottom.
        panel.addView(divider());
        runBtn = new TextView(ctx);
        runBtn.setText("▶  开始");
        runBtn.setTextSize(13.5f);
        runBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        runBtn.setTextColor(Color.WHITE);
        runBtn.setGravity(Gravity.CENTER);
        runBtn.setBackground(round(UxTokens.INK, UxTokens.RADIUS_CTL, 0));
        runBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                commitInterval();
                commitCount();
                host.onToggleRun();
            }
        });
        panel.addView(runBtn, new LinearLayout.LayoutParams(-1, dp(40)));

        refreshUnitLabel();
        refreshLoopLabel();
        applyMode();
        return panel;
    }

    /** One caption above a group of controls; the panel's only vertical rhythm rule. */
    private TextView section(String text) {
        TextView t = new TextView(ctx);
        t.setText(text);
        t.setTextSize(10.5f);
        t.setTextColor(0x99FFFFFF);
        t.setLetterSpacing(0.06f);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.topMargin = dp(12);
        lp.bottomMargin = dp(6);
        t.setLayoutParams(lp);
        return t;
    }

    /** One half of the mode switch; {@link #refreshSegments()} paints the selected one. */
    private TextView segment(String text) {
        TextView t = new TextView(ctx);
        t.setText(text);
        t.setTextSize(12.5f);
        t.setGravity(Gravity.CENTER);
        return t;
    }

    /** Reflect the current mode on the segmented control. */
    private void refreshSegments() {
        if (segSingle == null || segMulti == null) {
            return;
        }
        boolean single = mode == MODE_SINGLE;
        styleSegment(segSingle, single);
        styleSegment(segMulti, !single);
    }

    private void styleSegment(TextView t, boolean selected) {
        t.setTextColor(selected ? 0xFFFFFFFF : 0xFF8A8A8A);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setBackground(round(selected ? 0xFF0A0A0A : 0x00000000, 8, 0));
    }

    /** Show the content of the current mode and hide the other one. */
    private void applyMode() {
        boolean single = mode == MODE_SINGLE;
        if (singleBox != null) {
            singleBox.setVisibility(single ? View.VISIBLE : View.GONE);
        }
        if (multiBox != null) {
            multiBox.setVisibility(single ? View.GONE : View.VISIBLE);
        }
        // The segmented control carries the mode indication; the title stays neutral.
        refreshSegments();
        refreshMarkerToggle(markerStateLabel);
        // The target circle is a single-point concept: hide it entirely in multi mode, and hide
        // it on demand when the user tucks it away from the menu.
        if (!single || !markerShown) {
            if (marker != null) {
                removeWindow(marker);
                marker = null;
                markerLp = null;
                markerTouchThrough = false;
            }
        } else if (marker == null && menu != null && (markerX >= 0 || markerY >= 0)) {
            buildMarker();
            updateMarkerPosition();
        }
        refreshRunLabel();
    }

    /** Show or hide the blue target circle (single point mode). */
    public void setMarkerVisible(boolean show) {
        markerShown = show;
        applyMode();
    }

    /** Reflect the marker toggle state on its label. */
    private void refreshMarkerToggle(TextView t) {
        if (t == null) {
            return;
        }
        t.setText(markerShown ? "● 显示中" : "○ 已隐藏");
        t.setTextColor(markerShown ? 0xFF0A0A0A : 0xFF8A8A8A);
    }

    /** The run button follows the mode: single point repeats, multi point replays. */
    private void refreshRunLabel() {
        if (runBtn == null) {
            return;
        }
        if (running) {
            runBtn.setText("■  停止");
            runBtn.setBackground(round(UxTokens.INK, UxTokens.RADIUS_CTL, 0));
            return;
        }
        runBtn.setText(mode == MODE_MULTI ? "▶  播放" : "▶  开始");
        runBtn.setBackground(round(UxTokens.INK, UxTokens.RADIUS_CTL, 0));
    }

    /** Switch the menu to the given mode. */
    public void setMode(int m) {
        mode = (m == MODE_MULTI) ? MODE_MULTI : MODE_SINGLE;
        applyMode();
    }

    /** The mode the menu currently shows. */
    public int getMode() {
        return mode;
    }

    private TextView configChip(UxClickStore.Script s) {
        final boolean active = s.id == selectedId;
        TextView t = new TextView(ctx);
        t.setText(s.name);
        t.setTextSize(12.5f);
        t.setTextColor(active ? 0xFFFFFFFF : 0xFF8A8A8A);
        t.setGravity(Gravity.CENTER);
        t.setSingleLine(true);
        t.setBackground(round(active ? 0xFF0A0A0A : 0xFFEEEEEE, 9, active ? 0x00000000 : 0));
        t.setPadding(dp(10), dp(8), dp(10), dp(8));
        t.setTag(Long.valueOf(s.id));
        t.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                selectedId = s.id;
                host.onConfigPicked(s.id);
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(4);
        t.setLayoutParams(lp);
        return t;
    }

    // ------------------------------------------------------------------ naming prompt
    // ------------------------------------------------------------------ naming prompt

    /**
     * Ask the user for a config name. The prompt is its own focusable overlay window so the
     * keyboard comes up reliably.
     */
    public void showNamePrompt(String initial, final NameListener l) {
        if (nameWin != null) {
            removeWindow(nameWin);
            nameWin = null;
        }
        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(UxTokens.SURFACE);
        bg.setCornerRadius(dp(UxTokens.RADIUS_CARD));
        bg.setStroke(dp(1), UxTokens.BORDER);
        box.setBackground(bg);
        box.setElevation(dp(6));
        box.setPadding(dp(16), dp(14), dp(16), dp(14));

        TextView title = new TextView(ctx);
        title.setText("保存配置");
        title.setTextSize(15f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setTextColor(0xFF0A0A0A);
        box.addView(title);

        TextView sub = new TextView(ctx);
        sub.setText("给这个配置起个名字");
        sub.setTextSize(UxTokens.FS_SMALL);
        sub.setTextColor(UxTokens.MUTED);
        sub.setPadding(0, dp(3), 0, dp(9));
        box.addView(sub);

        nameInput = new EditText(ctx);
        nameInput.setInputType(InputType.TYPE_CLASS_TEXT);
        nameInput.setTextSize(UxTokens.FS_BODY);
        nameInput.setTextColor(UxTokens.INK);
        nameInput.setHintTextColor(UxTokens.MUTED);
        nameInput.setSingleLine(true);
        nameInput.setHint("例如：签到流程");
        nameInput.setBackground(UxTokens.field(ctx));
        nameInput.setPadding(dp(12), dp(9), dp(12), dp(9));
        nameInput.setText(initial);
        nameInput.setSelection(initial.length());
        box.addView(nameInput);

        LinearLayout btns = new LinearLayout(ctx);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        btns.setGravity(Gravity.END);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(-1, -2);
        blp.topMargin = dp(12);
        box.addView(btns, blp);

        TextView cancel = new TextView(ctx);
        cancel.setText("取消");
        cancel.setTextSize(13f);
        cancel.setTextColor(0xFF8A8A8A);
        cancel.setGravity(Gravity.CENTER);
        cancel.setBackground(round(0xFFEEEEEE, 10, 0));
        cancel.setPadding(dp(16), dp(9), dp(16), dp(9));
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                closeNamePrompt();
                l.onNameCancelled();
            }
        });
        btns.addView(cancel);

        TextView ok = new TextView(ctx);
        ok.setText("保存");
        ok.setTextSize(13f);
        ok.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        ok.setTextColor(Color.WHITE);
        ok.setGravity(Gravity.CENTER);
        ok.setBackground(round(UxTokens.INK, UxTokens.RADIUS_CTL, 0));
        ok.setPadding(dp(16), dp(9), dp(16), dp(9));
        LinearLayout.LayoutParams oklp = new LinearLayout.LayoutParams(-2, -2);
        oklp.leftMargin = dp(8);
        btns.addView(ok, oklp);
        ok.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String n = nameInput.getText().toString().trim();
                closeNamePrompt();
                l.onNameConfirmed(n);
            }
        });

        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(-2, -2, overlayType(),
                // Focusable without FLAG_ALT_FOCUSABLE_IM: that flag would stop the IME from
                // talking to the field, so the keyboard would never open.
                WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                android.graphics.PixelFormat.TRANSLUCENT);
        lp.gravity = Gravity.CENTER;
        lp.softInputMode = WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE;

        nameWin = box;
        try {
            wm.addView(box, lp);
            nameInput.requestFocus();
            raiseKeyboard(nameInput);
        } catch (Throwable t) {
            nameWin = null;
        }
    }

    private void closeNamePrompt() {
        if (nameWin != null) {
            hideKeyboard();
            removeWindow(nameWin);
            nameWin = null;
            nameInput = null;
        }
    }

    /**
     * Make the menu window focusable so an EditText inside can take the input focus, then raise
     * the system soft keyboard.
     *
     * <p>The focus flags are fixed when a window is added: {@code updateViewLayout} cannot turn a
     * {@code FLAG_NOT_FOCUSABLE} window into a focusable one, so the window is removed and added
     * again. {@code FLAG_NOT_TOUCH_MODAL} stays on, so touches outside the menu still reach the
     * app below.
     *
     * <p>{@code FLAG_ALT_FOCUSABLE_IM} must NOT be set here: with a focusable window it makes the
     * window behave as if it did not need the input method, and the keyboard never opens.
     *
     * <p>The window manager grants the focus asynchronously, and removing the window makes the
     * edited field lose its focus in the same round trip. That loss used to trigger
     * {@link #releaseKeyboard()} straight away, which put {@code FLAG_NOT_FOCUSABLE} back before
     * the focus could be granted, so the keyboard never appeared. The swap is therefore guarded
     * for a while, and the keyboard is only requested after the window had time to settle.
     */
    private void requestKeyboard(final View field) {
        if (menu == null || menuLp == null) {
            return;
        }
        focusedField = field;
        if (!editing) {
            editing = true;
            swappingFocus = true;
            try {
                View root = menu;
                int flags = menuLp.flags & ~WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE;
                flags &= ~WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM;
                menuLp.flags = flags;
                menuLp.softInputMode = WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE
                        | WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE;
                removeWindow(root);
                if (!addWindowChecked(root, menuLp)) {
                    lastError = "菜单窗口无法重新添加";
                    editing = false;
                    return;
                }
            } finally {
                // Keep the guard alive: the focus loss caused by the window swap arrives
                // asynchronously and must not give the focus back right away.
                handler.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        swappingFocus = false;
                    }
                }, 900);
            }
        }
        // The window manager needs a moment to grant the focus to the new window. Asking the IME
        // earlier is rejected with "view is not served".
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (menu == null || field == null) {
                    return;
                }
                field.requestFocus();
                handler.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        raiseKeyboard(field);
                    }
                }, 120);
            }
        }, 180);
    }

    /**
     * Give the focus back to the app below: the menu window goes back to
     * {@code FLAG_NOT_FOCUSABLE} so the target app keeps its own input focus and the back button
     * behaves normally.
     */
    private void releaseKeyboard() {
        if (menu == null || menuLp == null) {
            return;
        }
        // Only a window that is actually focusable has to be replaced: the focus flags are
        // fixed when the window is added, so a focusable window has to be swapped out to give
        // the focus back to the app below.
        boolean wasFocusable = (menuLp.flags & WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE) == 0;
        editing = false;
        focusedField = null;
        swappingFocus = true;
        try {
            if (wasFocusable) {
                View root = menu;
                menuLp.flags |= WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE;
                menuLp.softInputMode = WindowManager.LayoutParams.SOFT_INPUT_STATE_HIDDEN;
                removeWindow(root);
                addWindowChecked(root, menuLp);
            }
            // The IME is attached to the overlay window, so it has to be dismissed explicitly:
            // otherwise the keyboard stays on screen with nothing to type into and the user
            // cannot get rid of it.
            hideKeyboard();
        } catch (Throwable ignored) {
        } finally {
            handler.postDelayed(new Runnable() {
                @Override
                public void run() {
                    swappingFocus = false;
                }
            }, 300);
        }
    }

    private void raiseKeyboard(View field) {
        try {
            InputMethodManager imm = (InputMethodManager) ctx.getSystemService(
                    Context.INPUT_METHOD_SERVICE);
            if (imm != null && field != null) {
                // The IME only accepts the request when the field is the served view, i.e. when
                // the overlay window really holds the input focus. Restart the input first so
                // the field becomes the served view, then ask for the keyboard.
                imm.restartInput(field);
                imm.showSoftInput(field, InputMethodManager.SHOW_IMPLICIT);
            }
        } catch (Throwable ignored) {
        }
    }

    /**
     * Dismiss the system keyboard.
     *
     * <p>Only a field that really holds the focus is used: hiding the IME through an unrelated
     * field's token does nothing, which is how the keyboard used to survive the panel closing.
     */
    private void hideKeyboard() {
        try {
            InputMethodManager imm = (InputMethodManager) ctx.getSystemService(
                    Context.INPUT_METHOD_SERVICE);
            if (imm == null) {
                return;
            }
            View target = null;
            if (nameInput != null && nameInput.hasFocus()) {
                target = nameInput;
            } else if (intervalInput != null && intervalInput.hasFocus()) {
                target = intervalInput;
            } else if (countInput != null && countInput.hasFocus()) {
                target = countInput;
            }
            if (target != null) {
                imm.hideSoftInputFromWindow(target.getWindowToken(), 0);
            }
            // Also ask the IME to close for the menu window itself: the focused field may have
            // lost the focus already while the keyboard is still up.
            if (menu != null && menu.getWindowToken() != null) {
                imm.hideSoftInputFromWindow(menu.getWindowToken(), 0);
            }
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ formatting

    /** The interval as shown in the input field, honouring the selected unit. */
    private String formatInterval() {
        if (unitIsMs) {
            return String.valueOf(Math.max(1, intervalMs));
        }
        double v = intervalMs / 1000.0;
        if (v < 0.01) {
            v = 0.01;
        }
        if (v == Math.floor(v)) {
            return String.valueOf((long) v);
        }
        // Keep one decimal for fractions of a second, e.g. 0.5
        return String.format(Locale.US, "%.1f", v);
    }

    private void refreshUnitLabel() {
        if (unitToggle != null) {
            unitToggle.setText(unitIsMs ? "毫秒" : "秒");
        }
    }

    private void refreshLoopLabel() {
        if (loopLabel != null) {
            // The two modes count different things: single point repeats one click, multi point
            // replays a recording. "播放次数" only makes sense for the latter.
            loopLabel.setText(loopForever ? "无限循环"
                    : (mode == MODE_MULTI ? "播放次数" : "重复次数"));
        }
    }

    /** Read the interval field back and report it. */
    private void commitInterval() {
        if (intervalInput == null) {
            return;
        }
        String raw = intervalInput.getText().toString().trim();
        double v = 0;
        try {
            v = Double.parseDouble(raw);
        } catch (Throwable ignored) {
        }
        if (v <= 0) {
            v = 1;
        }
        long ms = unitIsMs ? Math.round(v) : Math.round(v * 1000.0);
        if (ms < 10) {
            ms = 10;
        }
        if (ms > 3600000L) {
            ms = 3600000L;
        }
        intervalMs = ms;
        intervalInput.setText(formatInterval());
        host.onIntervalChanged(ms);
    }

    private void commitCount() {
        String raw = countInput.getText().toString().trim();
        int v = 0;
        try {
            v = Integer.parseInt(raw);
        } catch (Throwable ignored) {
        }
        if (v <= 0) {
            v = 1;
        }
        if (v > 99999) {
            v = 99999;
        }
        loopCount = v;
        countInput.setText(String.valueOf(v));
        host.onLoopChanged(loopForever, v);
    }

    // ------------------------------------------------------------------ ui helpers

    private TextView label(String text) {
        TextView t = new TextView(ctx);
        t.setText(text);
        t.setTextSize(11.5f);
        t.setTextColor(0x8CFFFFFF);
        t.setPadding(0, dp(8), 0, dp(5));
        return t;
    }

    private View divider() {
        View v = new View(ctx);
        v.setBackgroundColor(0xFFEEEEEE);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, dp(1));
        lp.topMargin = dp(6);
        v.setLayoutParams(lp);
        return v;
    }

    private GradientDrawable round(int fill, int radiusDp, int strokeColor) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(fill);
        d.setCornerRadius(dp(radiusDp));
        if (strokeColor != 0) {
            d.setStroke(Math.max(1, dp(1)), strokeColor);
        }
        return d;
    }

    private int dp(float v) {
        return (int) (v * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }

    // ------------------------------------------------------------------ windows

    private void addWindow(View v, WindowManager.LayoutParams lp) {
        try {
            v.setLayoutParams(lp);
            wm.addView(v, lp);
        } catch (Throwable t) {
            // The overlay permission may be missing; the host reports this to the user.
        }
    }

    /**
     * Add a window and report whether it really landed on screen. The system silently refuses
     * overlays without the permission, so the caller needs the truth here.
     */
    private boolean addWindowChecked(View v, WindowManager.LayoutParams lp) {
        try {
            v.setLayoutParams(lp);
            wm.addView(v, lp);
            return v.getParent() != null;
        } catch (Throwable t) {
            return false;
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

    private void safeUpdate(View v, WindowManager.LayoutParams lp) {
        try {
            if (wm != null && v != null && v.getParent() != null) {
                wm.updateViewLayout(v, lp);
            }
        } catch (Throwable t) {
            Log.e("UxMenuDrag", "updateViewLayout failed", t);
        }
    }

    /**
     * The menu's root view.
     *
     * <p>It watches the window focus: when the overlay window gains the focus, the IME may still
     * be attached to the app below, so the keyboard has to be requested again at that exact
     * moment. The window manager grants the focus asynchronously, which is why the request in
     * {@link #requestKeyboard(View)} alone is not enough.
     */
    /**
     * A ScrollView whose measured height never exceeds {@code maxPx}. WRAP_CONTENT alone would
     * let a long config list push the panel off the screen; a fixed height would leave a hole
     * when the list is empty. This gives the best of both.
     */
    private class CappedScrollView extends ScrollView {
        private final int maxPx;

        CappedScrollView(Context c, int maxPx) {
            super(c);
            this.maxPx = maxPx;
        }

        @Override
        protected void onMeasure(int widthSpec, int heightSpec) {
            int cap = MeasureSpec.makeMeasureSpec(maxPx, MeasureSpec.AT_MOST);
            super.onMeasure(widthSpec, cap);
        }
    }

    private class MenuRoot extends LinearLayout {
        MenuRoot(Context c) {
            super(c);
        }

        @Override
        public void onWindowFocusChanged(boolean hasWindowFocus) {
            super.onWindowFocusChanged(hasWindowFocus);
            if (hasWindowFocus) {
                onMenuWindowFocused();
            }
        }
    }

    /** The menu window really holds the focus now: make sure the keyboard follows. */
    private void onMenuWindowFocused() {
        final View field = focusedField;
        if (field == null || menu == null) {
            return;
        }
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (focusedField == field && field.hasFocus()) {
                    raiseKeyboard(field);
                }
            }
        }, 200);
    }
}
