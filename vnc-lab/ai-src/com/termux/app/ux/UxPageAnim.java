package com.termux.app.ux;

import android.app.Activity;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.widget.LinearLayout;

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
        } catch (Throwable ignored) {
        }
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
