package com.termux.app.ux;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.TextView;

/**
 * Turns the appearance card of the settings page into a single row with a drop
 * down colour-scheme picker.
 *
 * The stock page only offered "follow system" on/off: switching it off pinned
 * the app to the light theme, so there was no way to force dark while the phone
 * was light. The old helper added a second row (and a divider) for "always
 * dark", which read as two separate cards. Now the whole card is rebuilt as one
 * row: title + dynamic description on the left, a pill shaped drop down on the
 * right with three exclusive choices (follow system / always dark / always
 * light).
 */
public final class UxDarkModeHelper {

    private static final String PREFS = "termux_shell_prefs";
    private static final String KEY_FOLLOW = "follow_system_dark";
    private static final String KEY_FORCE = "force_dark";
    private static final String TAG_DONE = "ux_dark_card_v2";

    /** Same values as AppCompatDelegate.MODE_NIGHT_*. */
    private static final int MODE_NIGHT_FOLLOW_SYSTEM = -1;
    private static final int MODE_NIGHT_NO = 1;
    private static final int MODE_NIGHT_YES = 2;

    /** Colour scheme choices. */
    private static final int PICK_FOLLOW = 0;
    private static final int PICK_DARK = 1;
    private static final int PICK_LIGHT = 2;

    private static final String[] LABELS = {"跟随系统", "始终深色", "始终浅色"};
    private static final String[] DESCS = {
            "跟随系统设置，自动在深色与浅色之间切换",
            "忽略系统设置，固定使用深色界面",
            "忽略系统设置，固定使用浅色界面"
    };

    private UxDarkModeHelper() {
    }

    private static SharedPreferences p(Context c) {
        return c.getSharedPreferences(PREFS, 0);
    }

    /** 0 = follow system, 1 = always dark, 2 = always light. */
    private static int pick(Context c) {
        SharedPreferences sp = p(c);
        if (sp.getBoolean(KEY_FORCE, false)) {
            return PICK_DARK;
        }
        return sp.getBoolean(KEY_FOLLOW, true) ? PICK_FOLLOW : PICK_LIGHT;
    }

    private static void setPick(Context c, int which) {
        p(c).edit()
                .putBoolean(KEY_FORCE, which == PICK_DARK)
                .putBoolean(KEY_FOLLOW, which == PICK_FOLLOW)
                .apply();
    }

    /** True when the user explicitly pinned dark. */
    public static boolean forceDark(Context c) {
        return pick(c) == PICK_DARK;
    }

    /**
     * Night mode for AppCompatDelegate. Also refreshes the {@link UxTokens} palette, because the
     * page code paints with those values instead of reading theme attributes. Called first thing
     * in {@code UxShellActivity.onCreate}, so it always lands before any view is built.
     */
    public static int nightMode(Context c) {
        int chosen = pick(c);
        int mode = chosen == PICK_DARK ? MODE_NIGHT_YES
                : (chosen == PICK_LIGHT ? MODE_NIGHT_NO : MODE_NIGHT_FOLLOW_SYSTEM);
        UxTokens.applyNight(resolveDark(c, mode));
        return mode;
    }

    /** Whether the given AppCompat night mode results in a dark UI right now. */
    private static boolean resolveDark(Context c, int mode) {
        if (mode == MODE_NIGHT_YES) {
            return true;
        }
        if (mode == MODE_NIGHT_NO) {
            return false;
        }
        try {
            int ui = c.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
            return ui == Configuration.UI_MODE_NIGHT_YES;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Called at the end of UxSettingsPage.onCreate. */
    public static void install(final Activity act, View root) {
        if (act == null || root == null) {
            return;
        }
        try {
            View found = root.findViewById(id(act, "ux_settings_dark_mode"));
            if (!(found instanceof CompoundButton)) {
                return;
            }
            CompoundButton sw = (CompoundButton) found;
            if (!(sw.getParent() instanceof ViewGroup)) {
                return;
            }
            ViewGroup row = (ViewGroup) sw.getParent();
            if (!(row.getParent() instanceof ViewGroup)) {
                return;
            }
            final ViewGroup card = (ViewGroup) row.getParent();
            if (TAG_DONE.equals(card.getTag())) {
                return;
            }
            card.setTag(TAG_DONE);
            // The stock listener would rewrite "follow_system_dark" whenever the
            // hidden switch is re-bound; drop it before rebuilding the card.
            sw.setOnCheckedChangeListener(null);
            card.removeAllViews();
            buildRow(act, card);
        } catch (Throwable ignored) {
        }
    }

    private static void buildRow(final Activity act, final ViewGroup card) {
        int textMain = themeColor(act, "uxText", UxTokens.INK);
        int textDim = themeColor(act, "uxTextSecondary", UxTokens.MUTED);
        final int accent = themeColor(act, "colorPrimary", UxTokens.INK);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout texts = new LinearLayout(act);
        texts.setOrientation(LinearLayout.VERTICAL);

        TextView title = new TextView(act);
        title.setText("外观");
        style(act, title, "UxCardTitle", 17, textMain);

        final TextView desc = new TextView(act);
        desc.setText(DESCS[pick(act)]);
        style(act, desc, "UxCardBody", 12, textDim);

        texts.addView(title, new LinearLayout.LayoutParams(-1, -2));
        texts.addView(desc, new LinearLayout.LayoutParams(-1, -2));
        row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));

        final TextView pill = new TextView(act);
        pill.setTextSize(12);
        pill.setGravity(Gravity.CENTER);
        pill.setTextColor(UxTokens.ON_INK);
        pill.setText(pillText(act));
        pill.setTypeface(UxTokens.titleFace());
        pill.setPadding(dp(act, 14), dp(act, 7), dp(act, 14), dp(act, 7));
        GradientDrawable pillBg = new GradientDrawable();
        pillBg.setCornerRadius(dp(act, 999));
        pillBg.setColor(UxTokens.INK);
        pill.setBackground(pillBg);

        pill.setClickable(true);
        pill.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                showMenu(act, pill, new Runnable() {
                    public void run() {
                        apply(act);
                    }
                });
            }
        });

        LinearLayout.LayoutParams pillLp = new LinearLayout.LayoutParams(-2, -2);
        pillLp.leftMargin = dp(act, 10);
        row.addView(pill, pillLp);


        card.addView(row, new LinearLayout.LayoutParams(-1, -2));
    }

    private static String pillText(Context c) {
        return LABELS[pick(c)] + "  \u25BE";
    }

    /** Drop down anchored under the pill. */
    private static void showMenu(final Activity act, final View anchor, final Runnable after) {
        int surface = themeColor(act, "uxSurface", 0xFFFFFFFF);
        int divider = themeColor(act, "uxDivider", 0x1F808080);
        int textMain = themeColor(act, "uxText", UxTokens.INK);
        int accent = themeColor(act, "colorPrimary", UxTokens.INK);

        final LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(act, 14));
        bg.setColor(surface);
        bg.setStroke(Math.max(1, dp(act, 1)), divider);
        box.setBackground(bg);
        int vPad = dp(act, 6);
        box.setPadding(0, vPad, 0, vPad);

        final PopupWindow pw = new PopupWindow(box, -2, -2, true);
        pw.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        pw.setOutsideTouchable(true);
        pw.setFocusable(true);
        pw.setElevation(dp(act, 10));

        final int current = pick(act);
        for (int i = 0; i < LABELS.length; i++) {
            final int which = i;
            boolean on = i == current;

            LinearLayout item = new LinearLayout(act);
            item.setOrientation(LinearLayout.HORIZONTAL);
            item.setGravity(Gravity.CENTER_VERTICAL);
            item.setPadding(dp(act, 12), dp(act, 11), dp(act, 20), dp(act, 11));

            TextView mark = new TextView(act);
            mark.setText(on ? "\u2713" : "");
            mark.setTextSize(13);
            mark.setTextColor(accent);
            item.addView(mark, new LinearLayout.LayoutParams(dp(act, 20), -2));

            TextView label = new TextView(act);
            label.setText(LABELS[i]);
            label.setTextSize(13);
            label.setTextColor(on ? accent : textMain);
            if (on) {
                label.setTypeface(Typeface.DEFAULT_BOLD);
            }
            item.addView(label, new LinearLayout.LayoutParams(-2, -2));

            Drawable touch = selectableBg(act);
            if (touch != null) {
                item.setBackground(touch);
            }
            item.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    setPick(act, which);
                    try {
                        pw.dismiss();
                    } catch (Throwable ignored) {
                    }
                    if (after != null) {
                        after.run();
                    }
                }
            });
            box.addView(item, new LinearLayout.LayoutParams(-1, -2));
        }

        int width = Math.max(anchor.getWidth(), dp(act, 152));
        box.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.AT_MOST),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        pw.setWidth(width);
        try {
            pw.showAsDropDown(anchor, 0, dp(act, 6));
        } catch (Throwable ignored) {
        }
    }

    private static void apply(Activity act) {
        try {
            UxShellActivity.applyNightModePreference(act);
        } catch (Throwable ignored) {
        }
        try {
            act.recreate();
        } catch (Throwable ignored) {
        }
    }

    private static void style(Context c, TextView t, String styleName, float sp, int fallback) {
        int sid = c.getResources().getIdentifier(styleName, "style", c.getPackageName());
        if (sid != 0) {
            try {
                t.setTextAppearance(sid);
                return;
            } catch (Throwable ignored) {
            }
        }
        t.setTextSize(sp);
        t.setTextColor(fallback);
    }

    private static Drawable selectableBg(Context c) {
        try {
            TypedValue tv = new TypedValue();
            if (c.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true)
                    && tv.resourceId != 0) {
                return c.getResources().getDrawable(tv.resourceId);
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static int themeColor(Context c, String attrName, int fallback) {
        try {
            int attr = c.getResources().getIdentifier(attrName, "attr", c.getPackageName());
            if (attr == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (c.getTheme().resolveAttribute(attr, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return c.getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private static int dp(Context c, int v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static int id(Context c, String name) {
        return c.getResources().getIdentifier(name, "id", c.getPackageName());
    }
}
