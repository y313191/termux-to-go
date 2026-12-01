package com.termux.app.ux;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.drawerlayout.widget.DrawerLayout;

import com.termux.app.TermuxActivity;

import java.io.File;

/**
 * Replacement for Termux's session drawer: the app already switches sessions from the bottom tab
 * bar, so this panel is a container for automation entry points.
 *
 * <p>目前只有一个入口：OpenCode 一键安装卡片。点它会在 Termux 里新开一个标签跑安装脚本，
 * 输出直接显示在终端里（见 {@link UxSessionLauncher}）。
 * {@link #tile(String, String, String, View.OnClickListener)} 与主题辅助方法保留，方便后续加条目。
 */
public class UxAutomationDrawer extends ScrollView {

    private static final String PREFIX = "/data/data/com.termux/files/usr";
    private static final String OPENCODE_BIN = PREFIX + "/bin/opencode";

    /** 用户指定的安装入口，原样执行，不做改写。 */
    static final String OPENCODE_INSTALL_CMD =
            "curl -fsSL https://hope2333.github.io/repo/install.sh | sh -s -- --install opencode";

    private int textMain;
    private int textDim;
    private int accent;
    private int surface;
    private int stroke;

    private LinearLayout content;
    private TextView ocSubtitle;
    private TextView ocBadge;

    public UxAutomationDrawer(Context context) {
        super(context);
        init();
    }

    public UxAutomationDrawer(Context context, AttributeSet attrs) {
        super(context, attrs);
        init();
    }

    public UxAutomationDrawer(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        init();
    }

    // ------------------------------------------------------------------ build

    private void init() {
        resolveTheme();
        setVerticalScrollBarEnabled(false);
        setFillViewport(false);

        content = new LinearLayout(getContext());
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(12), dp(4), dp(12), dp(16));
        addView(content, new ViewGroup.LayoutParams(-1, -2));

        // ---- title row
        LinearLayout head = new LinearLayout(getContext());
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        content.addView(head);

        TextView title = new TextView(getContext());
        title.setText("自动化");
        title.setTextSize(15f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        title.setTextColor(textMain);
        head.addView(title, new LinearLayout.LayoutParams(0, -2, 1f));

        // ---- AI 工具
        TextView section = sectionLabel("AI 工具");
        content.addView(section);

        View card = openCodeCard();
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(-1, -2);
        content.addView(card, cardLp);

        // ---- 后续功能占位
        TextView more = new TextView(getContext());
        more.setText("更多自动化能力建设中");
        more.setTextSize(10f);
        more.setTextColor(withAlpha(textDim, 0x80));
        more.setPadding(dp(4), dp(14), dp(4), 0);
        content.addView(more);
    }

    /** OpenCode 入口卡片：官方 logo + 名称 + 状态 + 右侧胶囊按钮。 */
    private View openCodeCard() {
        LinearLayout box = new LinearLayout(getContext());
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setPadding(dp(10), dp(10), dp(10), dp(10));
        box.setClickable(true);
        box.setFocusable(true);

        GradientDrawable bg = round(withAlpha(surface, 0xE6), 15, stroke);
        box.setBackground(new RippleDrawable(
                ColorStateList.valueOf(withAlpha(accent, 0x33)), bg, null));

        UxOpenCodeIcon logo = new UxOpenCodeIcon(getContext());
        box.addView(logo, new LinearLayout.LayoutParams(dp(38), dp(38)));

        LinearLayout mid = new LinearLayout(getContext());
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        midLp.leftMargin = dp(11);
        box.addView(mid, midLp);

        // 标题行：名字 + 状态胶囊（徽标放这里，副标题才能占满整行不被挤成两行）
        LinearLayout titleRow = new LinearLayout(getContext());
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);
        mid.addView(titleRow);

        TextView name = new TextView(getContext());
        name.setText("OpenCode");
        name.setTextSize(13.5f);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        name.setTextColor(textMain);
        titleRow.addView(name, new LinearLayout.LayoutParams(0, -2, 1f));

        ocBadge = new TextView(getContext());
        ocBadge.setTextSize(9.5f);
        ocBadge.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        ocBadge.setGravity(Gravity.CENTER);
        ocBadge.setPadding(dp(7), dp(2), dp(7), dp(2));
        titleRow.addView(ocBadge, new LinearLayout.LayoutParams(-2, -2));

        ocSubtitle = new TextView(getContext());
        ocSubtitle.setTextSize(10f);
        ocSubtitle.setTextColor(withAlpha(textDim, 0xCC));
        ocSubtitle.setPadding(0, dp(3), 0, 0);
        ocSubtitle.setSingleLine(true);
        ocSubtitle.setEllipsize(android.text.TextUtils.TruncateAt.END);
        mid.addView(ocSubtitle);

        box.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                installOpenCode();
            }
        });

        refreshOpenCode();
        return box;
    }

    // ------------------------------------------------------------------ actions

    private void installOpenCode() {
        closeDrawer();
        if (ocBadge != null) {
            ocBadge.setText("安装中");
            ocBadge.setTextColor(0xFFFFFFFF);
            ocBadge.setBackground(round(accent, 99, 0));
        }
        String error = UxSessionLauncher.start("opencode", openCodeInstallScript());
        if (error != null) {
            Toast.makeText(getContext(), error, Toast.LENGTH_SHORT).show();
            refreshOpenCode();
            return;
        }
        // 装完（或装挂）之后把状态重新读一遍，让下次拉开抽屉看到的是真实结果
        postDelayed(new Runnable() {
            public void run() {
                refreshOpenCode();
            }
        }, 20000L);
    }

    /**
     * 组装跑在终端里的安装脚本。命令本身保持用户给的原样，
     * 前后只加提示、退出码判断和「按回车关闭」，免得标签一闪就消失、日志看不到。
     */
    String openCodeInstallScript() {
        StringBuilder sb = new StringBuilder();
        sb.append("set -o pipefail\n");
        sb.append("export LANG=zh_CN.UTF-8\n");
        sb.append("export DEBIAN_FRONTEND=noninteractive\n");
        sb.append("cd ~\n");
        sb.append("echo\n");
        sb.append("echo '[OpenCode] 开始安装，首次会先配置 hope2333 软件源…'\n");
        sb.append("echo\n");
        sb.append(OPENCODE_INSTALL_CMD).append('\n');
        sb.append("rc=$?\n");
        sb.append("echo\n");
        sb.append("if [ $rc -eq 0 ]; then echo '[OpenCode] 安装完成，输入 opencode 启动';");
        sb.append(" else echo \"[OpenCode] 安装失败（退出码 $rc）\"; fi\n");
        sb.append("echo\n");
        sb.append("echo '按回车关闭此标签 …'\n");
        sb.append("read -r _\n");
        sb.append("exit $rc\n");
        return sb.toString();
    }

    private void closeDrawer() {
        try {
            TermuxActivity activity = TermuxActivity.getLastInstance();
            if (activity == null) {
                return;
            }
            DrawerLayout drawer = activity.getDrawer();
            if (drawer != null) {
                drawer.closeDrawers();
            }
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ state

    private void refreshOpenCode() {
        if (ocBadge == null || ocSubtitle == null) {
            return;
        }
        boolean installed = openCodeInstalled();
        ocBadge.setText(installed ? "已安装" : "安装");
        ocBadge.setTextColor(installed ? withAlpha(textDim, 0xFF) : 0xFFFFFFFF);
        ocBadge.setBackground(round(installed ? withAlpha(stroke, 0xFF) : accent, 99, 0));
        ocSubtitle.setText(installed ? "已安装，点击可重装" : "一键安装 AI 编程助手");
    }

    private boolean openCodeInstalled() {
        try {
            return new File(OPENCODE_BIN).exists();
        } catch (Throwable t) {
            return false;
        }
    }

    @Override
    protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility == View.VISIBLE) {
            refreshOpenCode();
        }
    }

    // ------------------------------------------------------------------ pieces

    private TextView sectionLabel(String text) {
        TextView t = new TextView(getContext());
        t.setText(text);
        t.setTextSize(10f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(withAlpha(textDim, 0xA8));
        t.setPadding(dp(4), dp(15), dp(4), dp(7));
        return t;
    }

    /** Single entry row: 图标 + 标题 + 副标题。留给后续功能直接复用。 */
    private View tile(String glyph, String title, String subtitle, View.OnClickListener click) {
        LinearLayout box = new LinearLayout(getContext());
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setBackground(round(withAlpha(accent, 0x14), 14, 0));
        box.setPadding(dp(10), dp(10), dp(10), dp(10));
        box.setOnClickListener(click);

        TextView icon = new TextView(getContext());
        icon.setText(glyph);
        icon.setTextSize(13f);
        icon.setTypeface(Typeface.MONOSPACE);
        icon.setTextColor(accent);
        icon.setGravity(Gravity.CENTER);
        icon.setBackground(round(withAlpha(accent, 0x1F), 10, 0));
        box.addView(icon, new LinearLayout.LayoutParams(dp(30), dp(30)));

        LinearLayout mid = new LinearLayout(getContext());
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        midLp.leftMargin = dp(10);
        box.addView(mid, midLp);

        TextView t = new TextView(getContext());
        t.setText(title);
        t.setTextSize(13.5f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(textMain);
        mid.addView(t);

        TextView s = new TextView(getContext());
        s.setText(subtitle);
        s.setTextSize(10.5f);
        s.setTextColor(withAlpha(textDim, 0xCC));
        s.setPadding(0, dp(2), 0, 0);
        mid.addView(s);

        return box;
    }

    // ------------------------------------------------------------------ helpers

    private void resolveTheme() {
        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        textMain = themeColor("termuxActivityDrawerImageTint", dark ? 0xFFF2F4F7 : 0xFF111418);
        textDim = themeColor("uxTextSecondary", dark ? 0xFF98A2B3 : 0xFF6B7280);
        accent = themeColor("colorPrimary", 0xFF3B82F6);
        surface = themeColor("uxSurface", dark ? 0xFF171A1F : 0xFFFFFFFF);
        stroke = themeColor("uxDivider", dark ? 0xFF262B33 : 0xFFE6E8EC);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int id = getResources().getIdentifier(attrName, "attr", getContext().getPackageName());
            if (id == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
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

    private GradientDrawable round(int fill, float radiusDp, int strokeColor) {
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
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }
}
