package com.termux.app.ux;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.text.InputType;
import android.view.Window;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Monochrome-styled dialog factory, shared by the browser page and the settings update card.
 *
 * <p>The stock {@code AlertDialog} ships MIUI's default theme (rounded blue-ish material sheet)
 * which clashes with the app's neutral-grey design system. This class builds the same content on a
 * plain {@link Dialog} whose window is fully customised: transparent backdrop, white/dark card
 * (theme-aware), hairline border, the project's type scale, and a primary button that is always
 * ink-on-white (or its inverse in dark mode) with a ghost secondary button.
 *
 * <p>All colours resolve through the theme's {@code ux*} attrs (same path as {@code UxBrowserPage}
 * and {@code UxDarkModeHelper}), so light/dark mode is honoured automatically.
 */
public final class UxDialog {

    private UxDialog() {
    }

    /** Optional per-dialog tweaks (secondary/neutral labels, list rows, checkbox row…). */
    public static final class Opts {
        public String positive = "确定";
        public String negative = "取消";
        public String neutral = null;
        public boolean neutralAsLink = false;
        public DialogInterface.OnClickListener onPositive;
        public DialogInterface.OnClickListener onNegative;
        public DialogInterface.OnClickListener onNeutral;

        public Opts() {
        }
    }

    // ------------------------------------------------------------------ core

    /**
     * Show a title + message dialog. Returns the dialog so the caller can tweak/dismiss it.
     */
    public static Dialog message(final Activity act, String title, String message, final Opts opts) {
        final Opts o = opts != null ? opts : new Opts();

        int surface = themeColor(act, "uxSurface", 0xFFFFFFFF);
        int divider = themeColor(act, "uxDivider", 0xFFE4E4E7);
        int ink = themeColor(act, "uxText", UxTokens.INK);
        int muted = themeColor(act, "uxTextSecondary", UxTokens.MUTED);

        final LinearLayout card = card(act, surface, divider);

        if (title != null && !title.isEmpty()) {
            TextView t = new TextView(act);
            t.setText(title);
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_H2);
            t.setTextColor(ink);
            t.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            card.addView(t, new LinearLayout.LayoutParams(-1, -2));
        }

        if (message != null && !message.isEmpty()) {
            TextView m = new TextView(act);
            m.setText(message);
            m.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
            m.setTextColor(muted);
            m.setLineSpacing(0f, 1.25f);
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(-1, -2);
            if (title != null && !title.isEmpty()) {
                mlp.topMargin = dp(act, 8);
            }
            card.addView(m, mlp);
        }

        final Dialog dlg = buildDialog(act, card);

        // ---- button row ----------------------------------------------------
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(-1, -2);
        rlp.topMargin = dp(act, 16);
        card.addView(row, rlp);

        // primary button (rightmost)
        if (o.positive != null) {
            TextView pos = pillButton(act, true);
            pos.setText(o.positive);
            pos.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    safeDismiss(dlg);
                    if (o.onPositive != null) {
                        o.onPositive.onClick(dlg, DialogInterface.BUTTON_POSITIVE);
                    }
                }
            });
            row.addView(pos, btnLp(act, true));
        }

        // secondary button (left of primary)
        if (o.negative != null) {
            TextView neg = pillButton(act, false);
            neg.setText(o.negative);
            neg.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    safeDismiss(dlg);
                    if (o.onNegative != null) {
                        o.onNegative.onClick(dlg, DialogInterface.BUTTON_NEGATIVE);
                    }
                }
            });
            row.addView(neg, btnLp(act, false));
        }

        dlg.show();
        return dlg;
    }

    // ------------------------------------------------------------------ inputs

    /** Result of {@link #inputs}: one string per field, trimmed. */
    public interface InputsClick {
        void onOk(String[] values);
    }

    /**
     * Styled form dialog: 1..n labelled text fields (optional password masking) + 确定/取消.
     * Used by the browser's JS prompt()/HTTP auth and the in-app debugger console.
     */
    public static Dialog inputs(final Activity act, String title, String message,
                                String[] labels, String[] defaults, boolean[] passwords,
                                String positiveLabel, String negativeLabel,
                                final InputsClick onOk,
                                final DialogInterface.OnClickListener onCancel) {
        int surface = themeColor(act, "uxSurface", 0xFFFFFFFF);
        int divider = themeColor(act, "uxDivider", 0xFFE4E4E7);
        int ink = themeColor(act, "uxText", UxTokens.INK);
        int muted = themeColor(act, "uxTextSecondary", UxTokens.MUTED);
        int fieldBg = themeColor(act, "uxSurface2", 0xFFEEEEEE);

        final LinearLayout card = card(act, surface, divider);

        if (title != null && !title.isEmpty()) {
            TextView t = new TextView(act);
            t.setText(title);
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_H2);
            t.setTextColor(ink);
            t.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            card.addView(t, new LinearLayout.LayoutParams(-1, -2));
        }
        if (message != null && !message.isEmpty()) {
            TextView m = new TextView(act);
            m.setText(message);
            m.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
            m.setTextColor(muted);
            m.setLineSpacing(0f, 1.25f);
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(-1, -2);
            if (title != null && !title.isEmpty()) {
                mlp.topMargin = dp(act, 8);
            }
            card.addView(m, mlp);
        }

        int n = labels == null ? 0 : labels.length;
        final EditText[] fields = new EditText[n];
        for (int i = 0; i < n; i++) {
            if (labels[i] != null && !labels[i].isEmpty()) {
                TextView lbl = new TextView(act);
                lbl.setText(labels[i]);
                lbl.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_SMALL);
                lbl.setTextColor(muted);
                LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(-1, -2);
                llp.topMargin = dp(act, 12);
                card.addView(lbl, llp);
            }
            EditText e = new EditText(act);
            String def = defaults != null && i < defaults.length && defaults[i] != null
                    ? defaults[i] : "";
            e.setText(def);
            e.setSingleLine(true);
            e.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
            e.setTextColor(ink);
            e.setHintTextColor(muted);
            boolean pwd = passwords != null && i < passwords.length && passwords[i];
            e.setInputType(InputType.TYPE_CLASS_TEXT
                    | (pwd ? InputType.TYPE_TEXT_VARIATION_PASSWORD : 0));
            if (pwd) {
                e.setTypeface(Typeface.MONOSPACE);
            }
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(fieldBg);
            bg.setCornerRadius(dp(act, 10));
            bg.setStroke(Math.max(1, dp(act, 1)), divider);
            e.setBackground(bg);
            e.setPadding(dp(act, 12), dp(act, 10), dp(act, 12), dp(act, 10));
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(-1, -2);
            elp.topMargin = dp(act, 6);
            card.addView(e, elp);
            fields[i] = e;
        }

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(-1, -2);
        rlp.topMargin = dp(act, 16);
        card.addView(row, rlp);

        final Dialog dlg = buildDialog(act, card);

        if (positiveLabel != null) {
            TextView pos = pillButton(act, true);
            pos.setText(positiveLabel);
            pos.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    String[] vals = new String[fields.length];
                    for (int i = 0; i < fields.length; i++) {
                        CharSequence cs = fields[i].getText();
                        vals[i] = cs == null ? "" : cs.toString();
                    }
                    safeDismiss(dlg);
                    if (onOk != null) {
                        onOk.onOk(vals);
                    }
                }
            });
            row.addView(pos, btnLp(act, true));
        }
        if (negativeLabel != null) {
            TextView neg = pillButton(act, false);
            neg.setText(negativeLabel);
            neg.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    safeDismiss(dlg);
                    if (onCancel != null) {
                        onCancel.onClick(dlg, DialogInterface.BUTTON_NEGATIVE);
                    }
                }
            });
            row.addView(neg, btnLp(act, false));
        }
        if (onCancel != null) {
            dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                @Override
                public void onCancel(DialogInterface d) {
                    onCancel.onClick(dlg, DialogInterface.BUTTON_NEGATIVE);
                }
            });
        }
        dlg.show();
        return dlg;
    }

    // ------------------------------------------------------------------ multi choice

    /** Result of {@link #multiChoice}: checked indices in ascending order. */
    public interface MultiClick {
        void onOk(int[] checked);
    }

    /** Styled checkbox list dialog (used by the browser's {@code <select multiple>} prompt). */
    public static Dialog multiChoice(final Activity act, String title, String[] items,
                                     boolean[] preselect, String positiveLabel, String negativeLabel,
                                     final MultiClick onOk,
                                     final DialogInterface.OnClickListener onCancel) {
        int surface = themeColor(act, "uxSurface", 0xFFFFFFFF);
        int divider = themeColor(act, "uxDivider", 0xFFE4E4E7);
        int ink = themeColor(act, "uxText", UxTokens.INK);
        int muted = themeColor(act, "uxTextSecondary", UxTokens.MUTED);

        final LinearLayout card = card(act, surface, divider);
        if (title != null && !title.isEmpty()) {
            TextView t = new TextView(act);
            t.setText(title);
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_H2);
            t.setTextColor(ink);
            t.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            card.addView(t, new LinearLayout.LayoutParams(-1, -2));
        }
        final int n = items == null ? 0 : items.length;
        final CheckBox[] boxes = new CheckBox[n];
        for (int i = 0; i < n; i++) {
            CheckBox cb = new CheckBox(act);
            cb.setText(items[i]);
            cb.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
            cb.setTextColor(ink);
            cb.setChecked(preselect != null && i < preselect.length && preselect[i]);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.topMargin = dp(act, 6);
            card.addView(cb, lp);
            boxes[i] = cb;
        }
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(-1, -2);
        rlp.topMargin = dp(act, 16);
        card.addView(row, rlp);

        final Dialog dlg = buildDialog(act, card);
        if (positiveLabel != null) {
            TextView pos = pillButton(act, true);
            pos.setText(positiveLabel);
            pos.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    java.util.ArrayList<Integer> picked = new java.util.ArrayList<Integer>();
                    for (int i = 0; i < boxes.length; i++) {
                        if (boxes[i].isChecked()) {
                            picked.add(i);
                        }
                    }
                    int[] out = new int[picked.size()];
                    for (int i = 0; i < out.length; i++) {
                        out[i] = picked.get(i);
                    }
                    safeDismiss(dlg);
                    if (onOk != null) {
                        onOk.onOk(out);
                    }
                }
            });
            row.addView(pos, btnLp(act, true));
        }
        if (negativeLabel != null) {
            TextView neg = pillButton(act, false);
            neg.setText(negativeLabel);
            neg.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    safeDismiss(dlg);
                    if (onCancel != null) {
                        onCancel.onClick(dlg, DialogInterface.BUTTON_NEGATIVE);
                    }
                }
            });
            row.addView(neg, btnLp(act, false));
        }
        if (onCancel != null) {
            dlg.setOnCancelListener(new DialogInterface.OnCancelListener() {
                @Override
                public void onCancel(DialogInterface d) {
                    onCancel.onClick(dlg, DialogInterface.BUTTON_NEGATIVE);
                }
            });
        }
        dlg.show();
        return dlg;
    }

    // ------------------------------------------------------------------ list

    public interface RowClick {
        void onClick(Dialog dlg, int index);
    }

    /** A scrollable list of tappable rows (title + optional subtitle), monochrome-styled. */
    public static Dialog list(final Activity act, String title, String[] items, String[] subs,
                              final RowClick onPick, String negativeLabel, String neutralLabel,
                              final DialogInterface.OnClickListener onNeutral) {
        int surface = themeColor(act, "uxSurface", 0xFFFFFFFF);
        int divider = themeColor(act, "uxDivider", 0xFFE4E4E7);
        int ink = themeColor(act, "uxText", UxTokens.INK);
        int muted = themeColor(act, "uxTextSecondary", UxTokens.MUTED);

        final LinearLayout card = card(act, surface, divider);

        if (title != null && !title.isEmpty()) {
            TextView t = new TextView(act);
            t.setText(title);
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_H2);
            t.setTextColor(ink);
            t.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            card.addView(t, new LinearLayout.LayoutParams(-1, -2));
        }

        // Holder so the row click handlers can reference the dialog we create at the end.
        final Dialog[] dlgHolder = new Dialog[1];
        if (items == null || items.length == 0) {
            TextView empty = new TextView(act);
            empty.setText("（空）");
            empty.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
            empty.setTextColor(muted);
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(-1, -2);
            elp.topMargin = dp(act, 8);
            card.addView(empty, elp);
        } else {
            LinearLayout listBox = new LinearLayout(act);
            listBox.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams lbp = new LinearLayout.LayoutParams(-1, -2);
            lbp.topMargin = dp(act, 8);
            card.addView(listBox, lbp);

            for (int i = 0; i < items.length; i++) {
                final int idx = i;
                LinearLayout row = new LinearLayout(act);
                row.setOrientation(LinearLayout.VERTICAL);
                row.setPadding(dp(act, 10), dp(act, 10), dp(act, 10), dp(act, 10));
                row.setBackground(selectableBg(act));

                TextView main = new TextView(act);
                main.setText(items[i]);
                main.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
                main.setTextColor(ink);
                row.addView(main, new LinearLayout.LayoutParams(-1, -2));

                if (subs != null && i < subs.length && subs[i] != null && !subs[i].isEmpty()) {
                    TextView sub = new TextView(act);
                    sub.setText(subs[i]);
                    sub.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_SMALL);
                    sub.setTextColor(muted);
                    LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(-1, -2);
                    slp.topMargin = dp(act, 2);
                    row.addView(sub, slp);
                }

                // hairline between rows
                if (i > 0) {
                    View line = new View(act);
                    line.setBackgroundColor(divider);
                    listBox.addView(line, new LinearLayout.LayoutParams(-1, dp(act, 1)));
                }
                row.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        safeDismiss(dlgHolder[0]);
                        if (onPick != null) {
                            onPick.onClick(dlgHolder[0], idx);
                        }
                    }
                });
                listBox.addView(row, new LinearLayout.LayoutParams(-1, -2));
            }
        }

        // ---- button row ----------------------------------------------------
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(-1, -2);
        rlp.topMargin = dp(act, 16);
        card.addView(row, rlp);

        final Dialog dlg = buildDialog(act, card);
        // Row click handlers dismiss through this holder; it must be set or clicks leave the
        // dialog open on screen (the list "doesn't react" even though the callback ran).
        dlgHolder[0] = dlg;

        if (neutralLabel != null) {
            TextView neu = pillButton(act, false);
            neu.setText(neutralLabel);
            neu.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    safeDismiss(dlg);
                    if (onNeutral != null) {
                        onNeutral.onClick(dlg, DialogInterface.BUTTON_NEUTRAL);
                    }
                }
            });
            row.addView(neu, btnLp(act, false));
        }
        if (negativeLabel != null) {
            TextView neg = pillButton(act, false);
            neg.setText(negativeLabel);
            neg.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    safeDismiss(dlg);
                }
            });
            row.addView(neg, btnLp(act, false));
        }

        dlg.show();
        return dlg;
    }

    // ------------------------------------------------------------------ internals

    private static LinearLayout card(Activity act, int surface, int divider) {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(act, 20);
        card.setPadding(pad, pad, pad, pad);
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(act, 16));
        bg.setColor(surface);
        bg.setStroke(Math.max(1, dp(act, 1)), divider);
        card.setBackground(bg);
        return card;
    }

    private static Dialog buildDialog(Activity act, View content) {
        final Dialog dlg = new Dialog(act);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setContentView(content);
        // Dialogs live outside the page view tree, so install click feedback here too.
        UxPageAnim.installClickFeedback(content);
        try {
            Window w = dlg.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
                w.setLayout(dp(act, 320), ViewGroup.LayoutParams.WRAP_CONTENT);
            }
        } catch (Throwable ignored) {
        }
        dlg.setCanceledOnTouchOutside(true);
        return dlg;
    }

    private static TextView pillButton(Activity act, boolean primary) {
        int ink = themeColor(act, "uxText", UxTokens.INK);
        int surface = themeColor(act, "uxSurface", 0xFFFFFFFF);
        int divider = themeColor(act, "uxDivider", 0xFFE4E4E7);

        TextView tv = new TextView(act);
        tv.setGravity(Gravity.CENTER);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
        tv.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        int padH = dp(act, 16);
        tv.setPadding(padH, dp(act, 9), padH, dp(act, 9));

        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(dp(act, UxTokens.RADIUS_PILL));
        if (primary) {
            bg.setColor(ink);
            tv.setTextColor(themeColor(act, "uxBg", UxTokens.BG));
        } else {
            bg.setColor(surface);
            bg.setStroke(Math.max(1, dp(act, 1)), divider);
            tv.setTextColor(ink);
        }
        tv.setBackground(bg);
        return tv;
    }

    private static LinearLayout.LayoutParams btnLp(Activity act, boolean primary) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        if (primary) {
            lp.leftMargin = dp(act, 10);
        } else {
            lp.rightMargin = dp(act, 10);
        }
        return lp;
    }

    private static android.graphics.drawable.Drawable selectableBg(Activity act) {
        try {
            TypedValue tv = new TypedValue();
            if (act.getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true)
                    && tv.resourceId != 0) {
                return act.getResources().getDrawable(tv.resourceId);
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static int themeColor(Activity act, String attrName, int fallback) {
        try {
            int attr = act.getResources().getIdentifier(attrName, "attr", act.getPackageName());
            if (attr == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (act.getTheme().resolveAttribute(attr, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return act.getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private static int dp(Activity act, int v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static void safeDismiss(Dialog dlg) {
        try {
            dlg.dismiss();
        } catch (Throwable ignored) {
        }
    }
}
