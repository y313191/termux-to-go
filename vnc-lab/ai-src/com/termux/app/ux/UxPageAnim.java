package com.termux.app.ux;

import android.app.Activity;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.AbsListView;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.Spinner;

/**
 * Transition animations for the shell UI: page switches and bottom tab taps.
 * Injected from UxShellActivity (showPage / bindTabs) so the original smali
 * stays untouched apart from two call sites.
 */
public final class UxPageAnim {

    private static final String TAG = "UxPageAnim";
    private static final int IN_DURATION = 240;

    private UxPageAnim() {
    }

    /** Fade + slight lift for a page that just became visible. */
    public static void animateIn(View v) {
        if (v == null) {
            return;
        }
        try {
            android.util.Log.d(TAG, "animateIn " + v.getClass().getSimpleName());
            v.animate().cancel();
            v.setAlpha(0f);
            v.setTranslationY(dp(v, 10f));
            v.animate()
                    .alpha(1f)
                    .translationY(0f)
                    .setDuration(IN_DURATION)
                    .setInterpolator(new DecelerateInterpolator(1.6f))
                    .start();
            // Every page transition doubles as the single hook that installs press
            // feedback on all clickable views inside the page (including late children).
            installClickFeedback(v);
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------
    // Click feedback: a light scale-down + dim on press, restored on release.
    // Installed generically so new cards/pages get it without touching their code.
    // ------------------------------------------------------------------

    private static final int TAG_FEEDBACK = 0x7f0000fe;
    private static final int TAG_HIERARCHY = 0x7f0000ff;

    /** Recursively install press feedback on clickable views that have none. */
    public static void installClickFeedback(View root) {
        if (root == null) {
            return;
        }
        try {
            int n = walk(root, 0);
            android.util.Log.d(TAG, "clickFeedback installed=" + n + " on " + root.getClass().getSimpleName());
        } catch (Throwable t) {
            android.util.Log.d(TAG, "installClickFeedback: " + t);
        }
    }

    /** Returns how many views got feedback installed. */
    private static int walk(View v, int depth) {
        if (v == null || depth > 12) {
            return 0;
        }
        int installed = 0;
        boolean clickable = v.isClickable() || v.isLongClickable();
        if (clickable) {
            if (!skip(v) && !hasTouchListener(v) && !hasRipple(v)
                    && !Boolean.TRUE.equals(v.getTag(TAG_FEEDBACK))) {
                v.setTag(TAG_FEEDBACK, Boolean.TRUE);
                v.setOnTouchListener(new PressFeedback());
                installed = 1;
            }
            // A clickable node is a leaf: its children move with it, don't double-install.
            return installed;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            if (!Boolean.TRUE.equals(g.getTag(TAG_HIERARCHY))) {
                g.setTag(TAG_HIERARCHY, Boolean.TRUE);
                g.setOnHierarchyChangeListener(new LateChildFeedback());
            }
            for (int i = 0; i < g.getChildCount(); i++) {
                installed += walk(g.getChildAt(i), depth + 1);
            }
        }
        return installed;
    }

    /** Install feedback on views added after the page was first shown (list refresh etc.). */
    private static final class LateChildFeedback implements ViewGroup.OnHierarchyChangeListener {
        @Override
        public void onChildViewAdded(View parent, View child) {
            walk(child, 1);
        }

        @Override
        public void onChildViewRemoved(View parent, View child) {
        }
    }

    private static final class PressFeedback implements View.OnTouchListener {
        private float baseAlpha;
        private float baseScaleX;
        private float baseScaleY;

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            int action = e.getActionMasked();
            try {
                if (action == MotionEvent.ACTION_DOWN) {
                    baseAlpha = v.getAlpha();
                    baseScaleX = v.getScaleX();
                    baseScaleY = v.getScaleY();
                    v.animate().cancel();
                    v.animate().scaleX(baseScaleX * 0.965f).scaleY(baseScaleY * 0.965f)
                            .alpha(baseAlpha * 0.82f).setDuration(90).start();
                } else if (action == MotionEvent.ACTION_UP
                        || action == MotionEvent.ACTION_CANCEL) {
                    v.animate().cancel();
                    v.animate().scaleX(baseScaleX).scaleY(baseScaleY).alpha(baseAlpha)
                            .setDuration(190)
                            .setInterpolator(new DecelerateInterpolator(2.2f)).start();
                }
            } catch (Throwable ignored) {
            }
            // Never swallow the event: existing click/long-click logic still runs.
            return false;
        }
    }

    /** Controls that own their own touch handling must not be wrapped. */
    private static boolean skip(View v) {
        if (v instanceof EditText || v instanceof SeekBar || v instanceof Spinner
                || v instanceof CompoundButton || v instanceof AbsListView) {
            return true;
        }
        String name = v.getClass().getName();
        return name.contains("Gecko") || name.contains("WebView")
                || name.contains("ViewPager") || name.contains("RecyclerView")
                || name.contains("Switch");
    }

    /** Don't stack scale feedback on a view that already animates via touch/ripple. */
    private static boolean hasTouchListener(View v) {
        try {
            java.lang.reflect.Field f = View.class.getDeclaredField("mOnTouchListener");
            f.setAccessible(true);
            return f.get(v) != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean hasRipple(View v) {
        Drawable d = v.getBackground();
        if (d instanceof RippleDrawable) {
            return true;
        }
        if (d instanceof LayerDrawable) {
            LayerDrawable ld = (LayerDrawable) d;
            for (int i = 0; i < ld.getNumberOfLayers(); i++) {
                if (ld.getDrawable(i) instanceof RippleDrawable) {
                    return true;
                }
            }
        }
        return false;
    }

    /** Press feedback (scale down/up) for every bottom tab, once. */
    public static void installTabs(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            java.lang.reflect.Field f = activity.getClass().getDeclaredField("mTabs");
            f.setAccessible(true);
            Object raw = f.get(activity);
            if (!(raw instanceof LinearLayout[])) {
                return;
            }
            LinearLayout[] tabs = (LinearLayout[]) raw;
            for (int i = 0; i < tabs.length; i++) {
                final LinearLayout tab = tabs[i];
                if (tab == null) {
                    continue;
                }
                tab.setOnTouchListener(new View.OnTouchListener() {
                    public boolean onTouch(View view, MotionEvent e) {
                        int action = e.getActionMasked();
                        try {
                            if (action == MotionEvent.ACTION_DOWN) {
                                view.animate().cancel();
                                view.animate().scaleX(0.9f).scaleY(0.9f)
                                        .setDuration(90).start();
                            } else if (action == MotionEvent.ACTION_UP
                                    || action == MotionEvent.ACTION_CANCEL) {
                                view.animate().cancel();
                                view.animate().scaleX(1f).scaleY(1f)
                                        .setDuration(170)
                                        .setInterpolator(new DecelerateInterpolator(2f))
                                        .start();
                            }
                        } catch (Throwable ignored) {
                        }
                        return false;
                    }
                });
            }
            android.util.Log.d(TAG, "installTabs ok n=" + tabs.length);
        } catch (Throwable t) {
            android.util.Log.d(TAG, "installTabs failed: " + t);
        }
    }

    /** Staggered fade-up for a list of cards inside a page. */
    public static void staggerIn(android.view.ViewGroup parent, int startDelay, int step) {
        if (parent == null) {
            return;
        }
        try {
            int n = parent.getChildCount();
            for (int i = 0; i < n; i++) {
                View c = parent.getChildAt(i);
                if (c == null) {
                    continue;
                }
                c.animate().cancel();
                c.setAlpha(0f);
                c.setTranslationY(dp(c, 14f));
                c.animate()
                        .alpha(1f)
                        .translationY(0f)
                        .setStartDelay(startDelay + (long) i * step)
                        .setDuration(300)
                        .setInterpolator(new DecelerateInterpolator(1.5f))
                        .start();
            }
        } catch (Throwable ignored) {
        }
    }

    private static int dp(View v, float val) {
        return (int) (val * v.getResources().getDisplayMetrics().density + 0.5f);
    }
}
