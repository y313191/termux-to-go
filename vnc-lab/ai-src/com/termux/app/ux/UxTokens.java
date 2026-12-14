package com.termux.app.ux;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.StateListDrawable;
import android.view.View;
import android.widget.TextView;

/**
 * The single source of truth for the monochrome design system.
 *
 * Every screen pulls colours, radii, type and surface treatment from here so a
 * palette change never has to be hunted through twenty page classes again.
 * Strictly neutral greys plus one warm orange status dot - no second brand
 * colour, no gradients, no dark theme.
 */
public final class UxTokens {

    // ---------------------------------------------------------------- colour

    /** Page background. */
    public static int BG = 0xFFF5F5F5;
    /** Card / panel surface. */
    public static int SURFACE = 0xFFFFFFFF;
    /** Secondary block, skeleton, chart fill. */
    public static int SURFACE_2 = 0xFFEEEEEE;
    /** Hairline borders and dividers. */
    public static int BORDER = 0xFFE4E4E7;
    /** Primary text and the black block fill. */
    public static int INK = 0xFF0A0A0A;
    /** Secondary dark block. */
    public static int INK_2 = 0xFF1A1A1A;
    /** Muted text, axes, placeholders. */
    public static int MUTED = 0xFF8A8A8A;
    /** On-ink text. */
    public static int ON_INK = 0xFFFFFFFF;
    /** The only chromatic colour: live dots, errors, unsaved marks (<1% area). */
    public static final int DANGER = 0xFFFF6B35;

    private static boolean night;

    /** True when the dark palette is active. */
    public static boolean isNight() {
        return night;
    }

    /**
     * Swaps the whole palette. Must run before any page or view is created; call sites are
     * {@code UxDarkModeHelper.nightMode()}, which {@code UxShellActivity.onCreate} invokes first.
     */
    public static void applyNight(boolean dark) {
        night = dark;
        if (dark) {
            BG = 0xFF0F0F10;
            SURFACE = 0xFF1A1A1C;
            SURFACE_2 = 0xFF26262A;
            BORDER = 0xFF2E2E32;
            INK = 0xFFF1F1F2;
            INK_2 = 0xFFDCDCDE;
            MUTED = 0xFF9A9A9F;
            ON_INK = 0xFF0F0F10;
            PRESS = 0xFF222226;
            TRACK = 0xFF26262A;
        } else {
            BG = 0xFFF5F5F5;
            SURFACE = 0xFFFFFFFF;
            SURFACE_2 = 0xFFEEEEEE;
            BORDER = 0xFFE4E4E7;
            INK = 0xFF0A0A0A;
            INK_2 = 0xFF1A1A1A;
            MUTED = 0xFF8A8A8A;
            ON_INK = 0xFFFFFFFF;
            PRESS = 0xFFF0F0F0;
            TRACK = 0xFFEEEEEE;
        }
    }

    /** Pressed / hovered fill for outline controls. */
    public static int PRESS = 0xFFF0F0F0;
    /** Track behind progress bars and rings. */
    public static int TRACK = 0xFFEEEEEE;

    // --------------------------------------------------------------- metrics

    public static final int RADIUS_CARD = 16;
    public static final int RADIUS_CTL = 10;
    public static final int RADIUS_PILL = 999;

    /** Page horizontal padding. */
    public static final int PAGE_PAD = 20;
    /** Card inner padding. */
    public static final int CARD_PAD = 18;
    /** Vertical gap between cards. */
    public static final int GAP = 14;

    // ------------------------------------------------------------------ type

    public static final float FS_HERO = 40f;     // oversized figures
    public static final float FS_H1 = 26f;       // page title
    public static final float FS_H2 = 17f;       // card title
    public static final float FS_BODY = 14f;
    public static final float FS_SMALL = 12f;

    private UxTokens() {
    }

    // --------------------------------------------------------------- helpers

    public static int dp(Context c, float v) {
        if (c == null) {
            return (int) v;
        }
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    public static int dp(View v, float val) {
        return dp(v == null ? null : v.getContext(), val);
    }

    /** Geometric sans for headings. */
    public static Typeface titleFace() {
        try {
            return Typeface.create("sans-serif-medium", Typeface.NORMAL);
        } catch (Throwable t) {
            return Typeface.DEFAULT_BOLD;
        }
    }

    public static Typeface bodyFace() {
        try {
            return Typeface.create("sans-serif", Typeface.NORMAL);
        } catch (Throwable t) {
            return Typeface.DEFAULT;
        }
    }

    /** Hero figures: heavy, slightly tightened, tabular so digits never jitter. */
    public static Typeface figureFace() {
        try {
            return Typeface.create("sans-serif", Typeface.BOLD);
        } catch (Throwable t) {
            return Typeface.DEFAULT_BOLD;
        }
    }

    /** Equal-width digits, so a live counter does not shift left and right. */
    public static void tabular(TextView tv) {
        if (tv == null) {
            return;
        }
        try {
            tv.setFontFeatureSettings("tnum");
        } catch (Throwable ignored) {
        }
    }

    /** Slight positive tracking, used by hero numbers and all-caps labels. */
    public static void tracking(TextView tv, float em) {
        if (tv == null) {
            return;
        }
        try {
            tv.setLetterSpacing(em);
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------- surfaces

    /**
     * Card surface: white fill, 1px hairline border and a 1px inner white
     * stroke that reads as the top-left highlight of a lightly raised plate.
     */
    public static LayerDrawable cardBg(Context c) {
        return cardBg(c, RADIUS_CARD);
    }

    public static LayerDrawable cardBg(Context c, int radiusDp) {
        float r = dp(c, radiusDp);

        GradientDrawable base = new GradientDrawable();
        base.setShape(GradientDrawable.RECTANGLE);
        base.setColor(SURFACE);
        base.setCornerRadius(r);
        base.setStroke(Math.max(1, dp(c, 1)), BORDER);

        GradientDrawable inner = new GradientDrawable();
        inner.setShape(GradientDrawable.RECTANGLE);
        inner.setColor(Color.TRANSPARENT);
        inner.setCornerRadius(Math.max(0, r - dp(c, 1)));
        inner.setStroke(Math.max(1, dp(c, 1)), 0x66FFFFFF);

        LayerDrawable ld = new LayerDrawable(new android.graphics.drawable.Drawable[]{base, inner});
        int in = Math.max(1, dp(c, 1));
        ld.setLayerInset(1, in, in, in, in);
        return ld;
    }

    /**
     * Apply the standard plate treatment. Elevation is deliberately tiny: the
     * spec asks for a whisper of a shadow, not a floating card.
     */
    public static void applyCard(View v) {
        if (v == null) {
            return;
        }
        Context c = v.getContext();
        v.setBackground(cardBg(c));
        try {
            v.setElevation(dp(c, 1));
            v.setClipToOutline(false);
        } catch (Throwable ignored) {
        }
    }

    /** Raised state used while dragging or hovering. */
    public static void raise(View v) {
        if (v == null) {
            return;
        }
        try {
            v.animate().translationY(-dp(v, 1)).setDuration(160L).start();
            v.setElevation(dp(v, 6));
        } catch (Throwable ignored) {
        }
    }

    public static void settle(View v) {
        if (v == null) {
            return;
        }
        try {
            v.animate().translationY(0f).setDuration(180L).start();
            v.setElevation(dp(v, 1));
        } catch (Throwable ignored) {
        }
    }

    /** Solid rounded block (white, grey or ink). */
    public static GradientDrawable solid(Context c, int color, int radiusDp) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.RECTANGLE);
        g.setColor(color);
        g.setCornerRadius(radiusDp >= RADIUS_PILL ? dp(c, 999) : dp(c, radiusDp));
        return g;
    }

    /** Outline control: transparent-ish white with a hairline border. */
    public static GradientDrawable outline(Context c, int radiusDp) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.RECTANGLE);
        g.setColor(SURFACE);
        g.setCornerRadius(radiusDp >= RADIUS_PILL ? dp(c, 999) : dp(c, radiusDp));
        g.setStroke(Math.max(1, dp(c, 1)), BORDER);
        return g;
    }

    /**
     * Input surface: white, hairline border, and a 1px neutral focus ring that
     * only darkens to grey - no coloured halo, per the spec.
     */
    public static android.graphics.drawable.Drawable field(Context c) {
        GradientDrawable idle = new GradientDrawable();
        idle.setShape(GradientDrawable.RECTANGLE);
        idle.setColor(SURFACE);
        idle.setCornerRadius(dp(c, RADIUS_CTL));
        idle.setStroke(Math.max(1, dp(c, 1)), BORDER);

        GradientDrawable focus = new GradientDrawable();
        focus.setShape(GradientDrawable.RECTANGLE);
        focus.setColor(SURFACE);
        focus.setCornerRadius(dp(c, RADIUS_CTL));
        focus.setStroke(Math.max(1, dp(c, 1)), MUTED);

        StateListDrawable sl = new StateListDrawable();
        sl.addState(new int[]{android.R.attr.state_focused}, focus);
        sl.addState(new int[0], idle);
        return sl;
    }

    /** 6dp status dot. */
    public static GradientDrawable dot(Context c, int color) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(color);
        g.setSize(dp(c, 6), dp(c, 6));
        return g;
    }

    /** Pill background for small state labels: grey block or ink block. */
    public static GradientDrawable pill(Context c, boolean ink) {
        return solid(c, ink ? INK : SURFACE_2, RADIUS_PILL);
    }
}
