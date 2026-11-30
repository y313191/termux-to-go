package com.termux.app.ux;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewParent;

/**
 * A slim "›" tab pinned to the left edge of the terminal page; tapping it slides the automation
 * drawer out.
 *
 * <p>Why it exists: the drawer used to open only by dragging from the left screen edge, which on
 * gesture-nav ROMs is the system back gesture — the swipe usually navigated back instead of
 * opening the drawer. An explicit handle is unambiguous for the user and gives a fixed tap target
 * for on-device testing.
 *
 * <p>Self-contained on purpose: it finds its DrawerLayout ancestor and opens the drawer through
 * reflection, so no changes to {@code TermuxActivity} are needed and no androidx class has to be
 * on the compile classpath.
 */
public class UxDrawerHandle extends View {

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint glyph = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF rect = new RectF();
    private final Path chevron = new Path();

    private static final long IDLE_MS = 2500L;
    private static final float IDLE_ALPHA = 0.5f;

    private final Runnable fadeOut = new Runnable() {
        @Override
        public void run() {
            animate().alpha(IDLE_ALPHA).setDuration(320L).start();
        }
    };

    private float corner;
    private float hair;

    public UxDrawerHandle(Context context) {
        this(context, null);
    }

    public UxDrawerHandle(Context context, AttributeSet attrs) {
        super(context, attrs);
        final float d = getResources().getDisplayMetrics().density;
        corner = 14f * d;
        hair = Math.max(1f, d);

        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeWidth(hair);
        glyph.setStyle(Paint.Style.STROKE);
        glyph.setStrokeWidth(1.9f * d);
        glyph.setStrokeCap(Paint.Cap.ROUND);
        glyph.setStrokeJoin(Paint.Join.ROUND);

        setClickable(true);
        setFocusable(false);
        setContentDescription("打开自动化面板");
        resolveTheme();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        // Stay out of the way of the terminal text once the user is not looking for it.
        removeCallbacks(fadeOut);
        postDelayed(fadeOut, IDLE_MS);
    }

    @Override
    protected void onDetachedFromWindow() {
        removeCallbacks(fadeOut);
        super.onDetachedFromWindow();
    }

    private void resolveTheme() {
        final boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        final int surface = themeColor("uxSurface", dark ? 0xFF171A1F : 0xFFFFFFFF);
        final int divider = themeColor("uxDivider", dark ? 0xFF262B33 : 0xFFE6E8EC);
        final int ink = themeColor("uxTextSecondary", dark ? 0xFF98A2B3 : 0xFF6B7280);
        fill.setColor(withAlpha(surface, 0xF2));
        stroke.setColor(divider);
        glyph.setColor(ink);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            final int id = getResources().getIdentifier(attrName, "attr",
                    getContext().getPackageName());
            if (id == 0) {
                return fallback;
            }
            final TypedValue tv = new TypedValue();
            if (getContext().getTheme().resolveAttribute(id, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return getContext().getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        final float w = getWidth();
        final float h = getHeight();
        // Start the rounded rect left of the viewport so only the right corners show: the tab then
        // sits flush against the screen edge instead of looking like a floating chip.
        rect.set(-corner, hair, w, h - hair);
        canvas.drawRoundRect(rect, corner, corner, fill);
        canvas.drawRoundRect(rect, corner, corner, stroke);

        final float cx = w * 0.5f;
        final float cy = h * 0.5f;
        final float arm = Math.min(h * 0.07f, 5.5f * getResources().getDisplayMetrics().density);
        chevron.reset();
        chevron.moveTo(cx - arm * 0.55f, cy - arm);
        chevron.lineTo(cx + arm * 0.55f, cy);
        chevron.lineTo(cx - arm * 0.55f, cy + arm);
        canvas.drawPath(chevron, glyph);
    }

    @Override
    public boolean onTouchEvent(android.view.MotionEvent event) {
        if (event.getActionMasked() == android.view.MotionEvent.ACTION_DOWN) {
            removeCallbacks(fadeOut);
            animate().cancel();
            setAlpha(1f);
        } else if (event.getActionMasked() == android.view.MotionEvent.ACTION_UP
                || event.getActionMasked() == android.view.MotionEvent.ACTION_CANCEL) {
            postDelayed(fadeOut, IDLE_MS);
        }
        return super.onTouchEvent(event);
    }

    @Override
    public boolean performClick() {
        final boolean handled = super.performClick();
        openDrawer();
        return handled;
    }

    /** Slides the drawer out; falls back to the gravity-based overload if the panel id moves. */
    private void openDrawer() {
        final View drawer = findDrawerLayout();
        if (drawer == null) {
            return;
        }
        try {
            final View panel = findLeftDrawer();
            if (panel != null) {
                drawer.getClass().getMethod("openDrawer", View.class).invoke(drawer, panel);
                return;
            }
            drawer.getClass().getMethod("openDrawer", int.class)
                    .invoke(drawer, Integer.valueOf(Gravity.START));
        } catch (Throwable ignored) {
            // DrawerLayout renamed / removed: keep the tab harmless instead of crashing.
        }
    }

    private View findDrawerLayout() {
        ViewParent p = getParent();
        while (p instanceof View) {
            final View v = (View) p;
            if (v.getClass().getName().endsWith("drawerlayout.widget.DrawerLayout")) {
                return v;
            }
            p = v.getParent();
        }
        return null;
    }

    private View findLeftDrawer() {
        try {
            final int id = getResources().getIdentifier("left_drawer", "id",
                    getContext().getPackageName());
            if (id != 0) {
                return getRootView().findViewById(id);
            }
        } catch (Throwable ignored) {
        }
        return null;
    }
}
