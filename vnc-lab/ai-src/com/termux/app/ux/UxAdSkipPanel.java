package com.termux.app.ux;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Locale;

/**
 * UI of the "skip splash ads" tool.
 *
 * <p>The scanner itself lives in {@link UxAdSkipEngine} and shares the accessibility connection of
 * {@link UxClickService}; this panel only exposes the master switch, the timing knobs, a package
 * exclusion list and a counter. Layout language matches {@link UxAutoClickerPanel}: back glyph on
 * the left of a 24f bold title, tinted cards, 12f section labels, 12.5f pills.
 */
public class UxAdSkipPanel {

    private final UxShellActivity act;
    private final Runnable onBack;
    private ScrollView scroll;
    private LinearLayout content;

    private TextView dot;
    private TextView status;
    private TextView enableBtn;
    private TextView switchBtn;
    private TextView windowVal;
    private TextView intervalVal;
    private TextView blacklistVal;
    private TextView countVal;
    private TextView lastAppVal;
    private TextView lastPkgVal;
    private TextView lastTimeVal;

    private UxAdSkipStore.Config cfg;

    /** Package → app label lookup is cached: refresh() runs on a 1.5s ticker. */
    private String cachedPkg;
    private String cachedLabel;

    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int accent;

    private final Runnable ticker = new Runnable() {
        @Override
        public void run() {
            refresh();
            if (scroll != null) {
                scroll.postDelayed(this, 1500);
            }
        }
    };

    public UxAdSkipPanel(UxShellActivity activity, Runnable back) {
        this.act = activity;
        this.onBack = back;
        build();
    }

    public View getView() {
        return scroll;
    }

    public void onShow() {
        refresh();
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
            scroll.postDelayed(ticker, 1500);
        }
    }

    public void onHide() {
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
        }
    }

    // ------------------------------------------------------------------ build

    private void build() {
        resolveTheme();
        cfg = UxAdSkipStore.load(act);

        scroll = new ScrollView(act);
        scroll.setBackgroundColor(pageBg);
        scroll.setFillViewport(true);
        scroll.setTag("ux_adskip_panel");

        content = new LinearLayout(act);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16), 0, dp(16), dp(30));
        scroll.addView(content, new ViewGroup.LayoutParams(-1, -2));

        LinearLayout head = new LinearLayout(act);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(4), dp(14), dp(4), dp(4));

        LinearLayout titleRow = new LinearLayout(act);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);

        ImageView back = new ImageView(act);
        back.setContentDescription("返回");
        int iconId = act.getResources().getIdentifier("ux_ic_back_circle", "drawable",
                act.getPackageName());
        if (iconId != 0) {
            Drawable icon = act.getResources().getDrawable(iconId);
            if (icon != null) {
                icon = icon.mutate();
                icon.setTint(accent);
                back.setImageDrawable(icon);
            }
        }
        back.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (onBack != null) {
                    onBack.run();
                }
            }
        });
        titleRow.addView(back, new LinearLayout.LayoutParams(dp(26), dp(26)));

        TextView title = new TextView(act);
        title.setText("跳开屏广告");
        title.setTextSize(UxTokens.FS_H1);
        title.setTypeface(UxTokens.titleFace());
        title.setLetterSpacing(-0.01f);
        title.setTextColor(textMain);
        title.setPadding(dp(8), 0, 0, 0);
        titleRow.addView(title, new LinearLayout.LayoutParams(-2, -2));
        head.addView(titleRow);

        TextView sub = new TextView(act);
        sub.setText("打开应用时自动跳过开屏广告");
        sub.setTextSize(12.5f);
        sub.setTextColor(textDim);
        sub.setPadding(dp(34), dp(3), 0, 0);
        head.addView(sub);
        content.addView(head);

        content.addView(sectionLabel("权限"));
        content.addView(buildAccessCard());

        content.addView(sectionLabel("开关"));
        content.addView(buildSwitchCard());

        content.addView(sectionLabel("识别设置"));
        content.addView(buildSettingsCard());

        content.addView(sectionLabel("统计"));
        content.addView(buildStatsCard());
    }

    private View buildAccessCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(UxTokens.cardBg(act));
        card.setPadding(dp(14), dp(12), dp(12), dp(12));

        dot = new TextView(act);
        dot.setText("●");
        dot.setTextSize(13f);
        card.addView(dot);

        LinearLayout mid = new LinearLayout(act);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        midLp.leftMargin = dp(8);
        card.addView(mid, midLp);

        status = new TextView(act);
        status.setTextSize(14f);
        status.setTextColor(textMain);
        mid.addView(status);

        enableBtn = pill("去开启", accent, Color.WHITE);
        enableBtn.setTag("ux_adskip_enable");
        enableBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxClickService.openSettings(act);
            }
        });
        card.addView(enableBtn);
        return card;
    }

    private View buildSwitchCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(UxTokens.cardBg(act));
        card.setPadding(dp(14), dp(12), dp(14), dp(12));

        TextView desc = new TextView(act);
        desc.setText("识别开屏页的跳过按钮并自动点击。与自动点击器共用无障碍服务，"
                + "两者运行时互不干扰。");
        desc.setTextSize(12f);
        desc.setTextColor(textDim);
        desc.setLineSpacing(dp(2), 1f);
        card.addView(desc);

        switchBtn = bigButton("开启");
        switchBtn.setTag("ux_adskip_switch");
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(12);
        switchBtn.setLayoutParams(lp);
        switchBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                toggleSwitch();
            }
        });
        card.addView(switchBtn);
        return card;
    }

    private View buildSettingsCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(UxTokens.cardBg(act));
        card.setPadding(dp(14), dp(10), dp(14), dp(10));
        addSettingRow(card, row("扫描时长", "开屏后持续寻找按钮的时间", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editWindow();
            }
        }), 0);
        addSettingRow(card, row("扫描间隔", "两次扫描之间的等待时间", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editInterval();
            }
        }), dp(8));
        addSettingRow(card, row("排除应用", "包名用逗号分隔，不跳过这些应用", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editBlacklist();
            }
        }), dp(8));
        return card;
    }

    /** Keep a visible gap between the three tappable rows inside the settings card. */
    private void addSettingRow(LinearLayout card, View row, int topMargin) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = topMargin;
        row.setLayoutParams(lp);
        card.addView(row);
    }

    /**
     * Stats card. The counter is the hero value; the "recent app" block gets the full card width
     * so a long package name can never push the label off screen. App label and time stay on
     * separate lines, the package is middle-ellipsized (keeps the recognizable suffix) and a
     * long-press shows the full text.
     */
    private View buildStatsCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(UxTokens.cardBg(act));
        card.setPadding(dp(14), dp(14), dp(14), dp(14));

        TextView countLabel = new TextView(act);
        countLabel.setText("已跳过次数");
        countLabel.setTextSize(12f);
        countLabel.setTextColor(textDim);
        card.addView(countLabel);

        LinearLayout numberRow = new LinearLayout(act);
        numberRow.setOrientation(LinearLayout.HORIZONTAL);
        numberRow.setGravity(Gravity.BOTTOM);
        card.addView(numberRow, new LinearLayout.LayoutParams(-1, -2));

        countVal = new TextView(act);
        countVal.setText("0");
        countVal.setTextSize(UxTokens.FS_HERO);
        countVal.setTypeface(UxTokens.figureFace());
        countVal.setTextColor(UxTokens.INK);
        countVal.setLetterSpacing(0.01f);
        UxTokens.tabular(countVal);
        numberRow.addView(countVal);

        TextView unit = new TextView(act);
        unit.setText(" 次");
        unit.setTextSize(12.5f);
        unit.setTextColor(textDim);
        unit.setPadding(0, 0, 0, dp(4));
        numberRow.addView(unit);

        View divider = new View(act);
        divider.setBackgroundColor(stroke);
        LinearLayout.LayoutParams dividerLp = new LinearLayout.LayoutParams(-1, 1);
        dividerLp.topMargin = dp(14);
        dividerLp.bottomMargin = dp(12);
        card.addView(divider, dividerLp);

        LinearLayout recentHead = new LinearLayout(act);
        recentHead.setOrientation(LinearLayout.HORIZONTAL);
        recentHead.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(recentHead, new LinearLayout.LayoutParams(-1, -2));

        TextView recentLabel = new TextView(act);
        recentLabel.setText("最近跳过");
        recentLabel.setTextSize(12f);
        recentLabel.setTextColor(textDim);
        recentHead.addView(recentLabel, new LinearLayout.LayoutParams(0, -2, 1f));

        lastTimeVal = new TextView(act);
        lastTimeVal.setTextSize(11f);
        lastTimeVal.setTextColor(textDim);
        lastTimeVal.setBackground(round(UxTokens.SURFACE_2, UxTokens.RADIUS_CTL, 0));
        lastTimeVal.setPadding(dp(8), dp(3), dp(8), dp(3));
        lastTimeVal.setVisibility(View.GONE);
        recentHead.addView(lastTimeVal);

        lastAppVal = new TextView(act);
        lastAppVal.setText("暂无记录");
        lastAppVal.setTextSize(15f);
        lastAppVal.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        lastAppVal.setTextColor(textMain);
        lastAppVal.setSingleLine(true);
        lastAppVal.setEllipsize(TextUtils.TruncateAt.END);
        lastAppVal.setMinWidth(0);
        card.addView(lastAppVal, new LinearLayout.LayoutParams(-1, -2));

        lastPkgVal = new TextView(act);
        lastPkgVal.setText("跳过的软件会显示在这里");
        lastPkgVal.setTextSize(11.5f);
        lastPkgVal.setTextColor(textDim);
        lastPkgVal.setSingleLine(true);
        lastPkgVal.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        lastPkgVal.setMinWidth(0);
        lastPkgVal.setOnLongClickListener(new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                String full = ((TextView) v).getText().toString();
                if (full.length() == 0) {
                    return false;
                }
                Toast.makeText(act, full, Toast.LENGTH_SHORT).show();
                return true;
            }
        });
        LinearLayout.LayoutParams pkgLp = new LinearLayout.LayoutParams(-1, -2);
        pkgLp.topMargin = dp(4);
        card.addView(lastPkgVal, pkgLp);
        return card;
    }

    private View row(String label, String desc, View.OnClickListener click) {
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setBackground(round(UxTokens.SURFACE_2, UxTokens.RADIUS_CTL, 0));
        row.setPadding(dp(12), dp(10), dp(12), dp(10));
        row.setOnClickListener(click);

        LinearLayout mid = new LinearLayout(act);
        mid.setOrientation(LinearLayout.VERTICAL);
        row.addView(mid, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView t = new TextView(act);
        t.setText(label);
        t.setTextSize(14.5f);
        t.setTextColor(textMain);
        mid.addView(t);

        TextView d = new TextView(act);
        d.setText(desc);
        d.setTextSize(11f);
        d.setTextColor(textDim);
        d.setPadding(0, dp(2), 0, 0);
        mid.addView(d);

        TextView value = new TextView(act);
        value.setTextSize(12.5f);
        value.setTextColor(UxTokens.INK);
        value.setSingleLine(true);
        value.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        value.setMaxWidth(dp(120));
        value.setMinWidth(0);
        value.setTag("value_" + label);
        if ("扫描时长".equals(label)) {
            windowVal = value;
        } else if ("扫描间隔".equals(label)) {
            intervalVal = value;
        } else {
            blacklistVal = value;
        }
        row.addView(value);
        return row;
    }

    // ------------------------------------------------------------------ actions

    private void toggleSwitch() {
        if (!UxClickService.isEnabled(act) || UxClickService.get() == null) {
            new AlertDialog.Builder(act)
                    .setTitle("先开启无障碍服务")
                    .setMessage("跳开屏广告需要「无障碍」权限来读取窗口并模拟点击。\n\n"
                            + "去设置里找到「已下载的服务 / 已安装的应用 → Termux」打开，"
                            + "再回到这里开启开关。")
                    .setPositiveButton("去开启", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface d, int w) {
                            UxClickService.openSettings(act);
                        }
                    })
                    .setNegativeButton("取消", null)
                    .show();
            return;
        }
        cfg.enabled = !cfg.enabled;
        save();
        refresh();
    }

    private void editWindow() {
        final EditText input = new EditText(act);
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setText(String.valueOf(cfg.scanWindowMs));
        new AlertDialog.Builder(act)
                .setTitle("扫描时长（毫秒）")
                .setMessage("开屏页打开后持续寻找跳过按钮的时间，1000 - 30000。")
                .setView(input)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        try {
                            int v = Integer.parseInt(input.getText().toString().trim());
                            cfg.scanWindowMs = Math.max(1000, Math.min(30000, v));
                            save();
                            refresh();
                        } catch (NumberFormatException ignored) {
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void editInterval() {
        final EditText input = new EditText(act);
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setText(String.valueOf(cfg.scanIntervalMs));
        new AlertDialog.Builder(act)
                .setTitle("扫描间隔（毫秒）")
                .setMessage("两次扫描之间的等待时间，150 - 3000。间隔越大越省电。")
                .setView(input)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        try {
                            int v = Integer.parseInt(input.getText().toString().trim());
                            cfg.scanIntervalMs = Math.max(150, Math.min(3000, v));
                            save();
                            refresh();
                        } catch (NumberFormatException ignored) {
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void editBlacklist() {
        final EditText input = new EditText(act);
        input.setInputType(InputType.TYPE_CLASS_TEXT);
        input.setText(cfg.blacklist);
        new AlertDialog.Builder(act)
                .setTitle("排除应用")
                .setMessage("输入包名，用逗号或空格分隔；这些应用不会被点击。")
                .setView(input)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        cfg.blacklist = input.getText().toString().trim();
                        save();
                        refresh();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void save() {
        UxAdSkipStore.save(act, cfg);
        UxClickService svc = UxClickService.get();
        if (svc != null) {
            svc.reloadAdSkip();
        }
    }

    private void refresh() {
        boolean enabled = UxClickService.isEnabled(act);
        dot.setTextColor(enabled ? UxTokens.DANGER : UxTokens.MUTED);
        status.setText(enabled ? "无障碍服务 · 已开启" : "无障碍服务 · 未开启");
        enableBtn.setVisibility(enabled ? View.GONE : View.VISIBLE);

        cfg = UxAdSkipStore.load(act);
        boolean on = cfg.enabled && enabled;
        switchBtn.setText(on ? "关闭自动跳广告" : "开启自动跳广告");
        switchBtn.setTextColor(on ? UxTokens.INK : UxTokens.ON_INK);
        switchBtn.setBackground(on
                ? UxTokens.outline(act, UxTokens.RADIUS_PILL)
                : UxTokens.solid(act, UxTokens.INK, UxTokens.RADIUS_PILL));

        windowVal.setText(String.format(Locale.US, "%d 毫秒", cfg.scanWindowMs));
        intervalVal.setText(String.format(Locale.US, "%d 毫秒", cfg.scanIntervalMs));
        blacklistVal.setText(cfg.blacklist == null || cfg.blacklist.length() == 0
                ? "无" : cfg.blacklist);

        countVal.setText(String.valueOf(cfg.skippedCount));
        boolean hasLast = cfg.lastSkipAt > 0 && cfg.lastSkipPkg != null
                && cfg.lastSkipPkg.length() > 0;
        if (hasLast) {
            lastAppVal.setText(resolveAppLabel(cfg.lastSkipPkg));
            lastPkgVal.setText(cfg.lastSkipPkg);
            lastTimeVal.setVisibility(View.VISIBLE);
            lastTimeVal.setText(new java.text.SimpleDateFormat("MM-dd HH:mm", Locale.CHINA)
                    .format(new java.util.Date(cfg.lastSkipAt)));
        } else {
            lastAppVal.setText("暂无记录");
            lastPkgVal.setText("跳过的软件会显示在这里");
            lastTimeVal.setVisibility(View.GONE);
        }
    }

    /**
     * Show a human-readable app name as the primary line, with the full package kept below.
     * Unknown/uninstalled packages fall back to the raw package name.
     */
    private String resolveAppLabel(String pkg) {
        if (pkg.equals(cachedPkg)) {
            return cachedLabel;
        }
        String label = pkg;
        try {
            android.content.pm.ApplicationInfo info = act.getPackageManager()
                    .getApplicationInfo(pkg, 0);
            CharSequence l = act.getPackageManager().getApplicationLabel(info);
            if (l != null && l.length() > 0) {
                label = l.toString();
            }
        } catch (Throwable ignored) {
        }
        cachedPkg = pkg;
        cachedLabel = label;
        return label;
    }

    // ------------------------------------------------------------------ ui helpers

    private void resolveTheme() {
        boolean dark = (act.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        pageBg = themeColor("uxBg", UxTokens.BG);
        cardBg = themeColor("uxSurface", UxTokens.SURFACE);
        stroke = themeColor("uxDivider", UxTokens.BORDER);
        textMain = themeColor("uxText", UxTokens.INK);
        textDim = themeColor("uxTextSecondary", UxTokens.MUTED);
        accent = themeColor("colorPrimary", UxTokens.INK);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int id = act.getResources().getIdentifier(attrName, "attr", act.getPackageName());
            if (id == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (act.getTheme().resolveAttribute(id, tv, true)) {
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

    private TextView sectionLabel(String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(12f);
        t.setTextColor(textDim);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setPadding(dp(4), dp(14), dp(4), dp(6));
        return t;
    }

    private TextView pill(String text, int bgColor, int fgColor) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(12.5f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(fgColor);
        t.setGravity(Gravity.CENTER);
        t.setBackground(round(bgColor, 999, 0));
        t.setPadding(dp(10), dp(7), dp(10), dp(7));
        return t;
    }

    private TextView bigButton(String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(15f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(Color.WHITE);
        t.setGravity(Gravity.CENTER);
        t.setBackground(UxTokens.solid(act, UxTokens.INK, UxTokens.RADIUS_PILL));
        t.setPadding(0, dp(11), 0, dp(11));
        return t;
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

    private int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | (alpha << 24);
    }

    private int dp(float v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }
}
