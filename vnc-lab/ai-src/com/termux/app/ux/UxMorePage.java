package com.termux.app.ux;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * 「更多」页面：底部「更多」入口对应的真实页面，收纳不属于高频 tab 的次要功能。
 *
 * <p>以卡片列表展示「工具」「设置」两个入口，点击后 {@code switchTo} 到对应页面。以后新增
 * 次要入口只需在这里加一张卡片，不用再挤占底部导航。
 */
public class UxMorePage extends UxBasePage {

    private int pageBg;
    private int textMain;
    private int textDim;

    public UxMorePage(UxShellActivity a) {
        super(a);
    }

    @Override
    public void onCreate(Context ctx, ViewGroup container) {
        resolveTheme();

        FrameLayout rootView = new FrameLayout(ctx);
        rootView.setBackgroundColor(pageBg);
        container.addView(rootView, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        root = rootView;

        ScrollView scroll = new ScrollView(activity);
        scroll.setBackgroundColor(pageBg);
        scroll.setFillViewport(true);
        rootView.addView(scroll, new FrameLayout.LayoutParams(-1, -1));

        LinearLayout content = new LinearLayout(activity);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(UxTokens.PAGE_PAD), 0, dp(UxTokens.PAGE_PAD), dp(30));
        scroll.addView(content, new ViewGroup.LayoutParams(-1, -2));

        // 标题区
        LinearLayout head = new LinearLayout(activity);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(4), dp(22), dp(4), dp(4));

        TextView title = new TextView(activity);
        title.setText("更多");
        title.setTextSize(UxTokens.FS_H1);
        title.setTypeface(UxTokens.titleFace());
        title.setLetterSpacing(-0.01f);
        title.setTextColor(textMain);
        head.addView(title);

        TextView sub = new TextView(activity);
        sub.setText("次要功能入口");
        sub.setTextSize(UxTokens.FS_SMALL);
        sub.setTextColor(UxTokens.MUTED);
        sub.setPadding(0, dp(5), 0, 0);
        head.addView(sub);
        content.addView(head);

        content.addView(sectionLabel("常用"));

        content.addView(entryCard("浏览器", "内置浏览器，支持书签、下载与 UA 切换",
                "ux_ic_browse", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        activity.switchTo(6);
                    }
                }));

        content.addView(entryCard("工具", "自动点击器、跳开屏广告等小工具",
                "ux_ic_tools", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        activity.switchTo(4);
                    }
                }));

        content.addView(entryCard("设置", "软件环境设置以及Hosts和软件更新检测......",
                "ux_ic_settings", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        activity.switchTo(5);
                    }
                }));

        content.addView(entryCard("OpenVpn Core", "内嵌openvpn原版核心工具",
                "ux_ic_vpn", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        activity.switchTo(8);
                    }
                }));
    }

    @Override
    public void onShow() {
        resolveTheme();
    }

    @Override
    public boolean onBackPressed() {
        // 从「更多」返回：回首页，避免卡在中间层
        activity.switchTo(0);
        return true;
    }

    private View entryCard(String name, String desc, String iconName, View.OnClickListener click) {
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(UxTokens.cardBg(activity));
        card.setElevation(dp(1));
        card.setPadding(dp(16), dp(16), dp(14), dp(16));
        card.setClickable(true);
        card.setOnClickListener(click);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(8);
        card.setLayoutParams(lp);

        // 图标
        ImageView icon = new ImageView(activity);
        int res = activity.getResources().getIdentifier(iconName, "drawable",
                activity.getPackageName());
        if (res != 0) {
            icon.setImageResource(res);
        }
        icon.setColorFilter(textMain);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(dp(28), dp(28));
        ilp.rightMargin = dp(14);
        card.addView(icon, ilp);

        LinearLayout mid = new LinearLayout(activity);
        mid.setOrientation(LinearLayout.VERTICAL);
        card.addView(mid, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView t = new TextView(activity);
        t.setText(name);
        t.setTextSize(UxTokens.FS_H2);
        t.setTypeface(UxTokens.titleFace());
        t.setTextColor(textMain);
        mid.addView(t);

        TextView d = new TextView(activity);
        d.setText(desc);
        d.setTextSize(UxTokens.FS_SMALL);
        d.setTextColor(UxTokens.MUTED);
        d.setPadding(0, dp(4), 0, 0);
        mid.addView(d);

        ImageView chevron = new ImageView(activity);
        int cres = activity.getResources().getIdentifier("ux_ic_forward", "drawable",
                activity.getPackageName());
        if (cres != 0) {
            chevron.setImageResource(cres);
        }
        chevron.setColorFilter(textDim);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(dp(16), dp(16));
        clp.leftMargin = dp(8);
        card.addView(chevron, clp);

        return card;
    }

    private TextView sectionLabel(String text) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(UxTokens.FS_SMALL);
        t.setTextColor(UxTokens.MUTED);
        t.setTypeface(UxTokens.titleFace());
        t.setLetterSpacing(0.06f);
        t.setPadding(dp(4), dp(22), dp(4), dp(8));
        return t;
    }

    private void resolveTheme() {
        pageBg = themeColor("uxBg", UxTokens.BG);
        textMain = themeColor("uxText", UxTokens.INK);
        textDim = themeColor("uxTextSecondary", UxTokens.MUTED);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int id = activity.getResources().getIdentifier(attrName, "attr", activity.getPackageName());
            if (id == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (activity.getTheme().resolveAttribute(id, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return activity.getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private int dp(float v) {
        return (int) (v * activity.getResources().getDisplayMetrics().density + 0.5f);
    }
}
