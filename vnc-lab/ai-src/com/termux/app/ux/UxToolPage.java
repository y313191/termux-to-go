package com.termux.app.ux;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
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
 * "工具" bottom-tab page: a list of small utilities that do not belong to files, remote access
 * or services. The first one is the auto clicker; new tools only need a new card here.
 */
public class UxToolPage extends UxBasePage {

    /**
     * The page root swallows the taps the auto clicker injects. Without this, a run started
     * from the tool page puts its marker right on the "开启/关闭" button; one second later the
     * injected tap presses that button again and stops the run after exactly one click.
     */
    private UxTouchGuard rootView;
    private ScrollView listScroll;
    private LinearLayout listContent;
    private FrameLayout detailHost;
    private UxAutoClickerPanel clicker;
    private UxAdSkipPanel adSkip;
    private UxSmartPanel smart;

    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int accent;

    public UxToolPage(UxShellActivity a) {
        super(a);
    }

    @Override
    public void onCreate(Context ctx, ViewGroup container) {
        resolveTheme();

        rootView = new UxTouchGuard(ctx);
        rootView.setTag("ux_tool_page");
        rootView.setBackgroundColor(pageBg);
        container.addView(rootView, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        root = rootView;

        buildList();
        rootView.addView(listScroll, new FrameLayout.LayoutParams(-1, -1));
    }

    @Override
    public void onShow() {
        resolveTheme();
        if (detailHost != null && clicker != null && clicker.getView().getParent() == detailHost) {
            clicker.onShow();
        }
        if (detailHost != null && adSkip != null && adSkip.getView().getParent() == detailHost) {
            adSkip.onShow();
        }
        if (detailHost != null && smart != null && smart.getView().getParent() == detailHost) {
            smart.onShow();
        }
    }

    @Override
    public void onHide() {
        if (clicker != null) {
            clicker.onHide();
        }
        if (adSkip != null) {
            adSkip.onHide();
        }
        if (smart != null) {
            smart.onHide();
        }
    }

    @Override
    public boolean onBackPressed() {
        if (detailHost != null) {
            closeDetail();
            return true;
        }
        return false;
    }

    // ------------------------------------------------------------------ list

    private void buildList() {
        listScroll = new ScrollView(activity);
        listScroll.setBackgroundColor(pageBg);
        listScroll.setFillViewport(true);
        listScroll.setTag("ux_tools_list");

        listContent = new LinearLayout(activity);
        listContent.setOrientation(LinearLayout.VERTICAL);
        listContent.setPadding(dp(16), 0, dp(16), dp(30));
        listScroll.addView(listContent, new ViewGroup.LayoutParams(-1, -2));

        LinearLayout head = new LinearLayout(activity);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(4), dp(22), dp(4), dp(4));

        TextView title = new TextView(activity);
        title.setText("工具");
        title.setTextSize(24f);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        title.setTextColor(textMain);
        head.addView(title);

        TextView sub = new TextView(activity);
        sub.setText("自动化与小工具");
        sub.setTextSize(12.5f);
        sub.setTextColor(textDim);
        sub.setPadding(0, dp(4), 0, 0);
        head.addView(sub);
        listContent.addView(head);

        listContent.addView(sectionLabel("自动化"));
        listContent.addView(toolCard("自动点击器", "录制屏幕点击，按原节奏循环执行 · 免 root",
                "ux_tool_clicker", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openClicker();
                    }
                }));
        listContent.addView(toolCard("智能录制", "按控件录制一遍操作：等页面加载、抗遮挡、支持滑动",
                "ux_tool_smart", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openSmart();
                    }
                }));
        listContent.addView(toolCard("跳开屏广告", "打开应用时自动跳过开屏广告 · 免 root",
                "ux_tool_adskip", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openAdSkip();
                    }
                }));

        listContent.addView(sectionLabel("屏幕"));
        listContent.addView(screenInfoCard());
    }

    private View toolCard(String name, String desc, String tag, View.OnClickListener click) {
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(14), dp(12), dp(14));
        card.setTag(tag);
        card.setClickable(true);
        card.setOnClickListener(click);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(8);
        card.setLayoutParams(lp);

        LinearLayout mid = new LinearLayout(activity);
        mid.setOrientation(LinearLayout.VERTICAL);
        card.addView(mid, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView t = new TextView(activity);
        t.setText(name);
        t.setTextSize(14.5f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(textMain);
        mid.addView(t);

        TextView d = new TextView(activity);
        d.setText(desc);
        d.setTextSize(11.5f);
        d.setTextColor(textDim);
        d.setPadding(0, dp(3), 0, 0);
        mid.addView(d);

        ImageView chevron = new ImageView(activity);
        int res = activity.getResources().getIdentifier("ux_ic_forward", "drawable",
                activity.getPackageName());
        if (res != 0) {
            chevron.setImageResource(res);
        }
        chevron.setColorFilter(textDim);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(dp(16), dp(16));
        clp.leftMargin = dp(8);
        card.addView(chevron, clp);
        return card;
    }

    private View screenInfoCard() {
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(14), dp(14), dp(14));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(8);
        card.setLayoutParams(lp);

        int[] real = UxClickOverlay.realScreenSize(activity);
        android.util.DisplayMetrics dm = activity.getResources().getDisplayMetrics();
        int w = Math.max(dm.widthPixels, dm.heightPixels);
        int h = Math.min(dm.widthPixels, dm.heightPixels);

        TextView name = new TextView(activity);
        name.setText("屏幕信息");
        name.setTextSize(14.5f);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        name.setTextColor(textMain);
        card.addView(name);

        TextView body = new TextView(activity);
        body.setText("分辨率 " + real[0] + " × " + real[1]
                + "\n可用区 " + dm.widthPixels + " × " + dm.heightPixels
                + "\n密度 " + dm.density + " · " + dm.densityDpi + " dpi"
                + "\n参考尺寸 " + pxToDp(w, dm) + " × " + pxToDp(h, dm) + " dp");
        body.setTextSize(12f);
        body.setTextColor(textDim);
        body.setLineSpacing(dp(2), 1f);
        body.setPadding(0, dp(6), 0, 0);
        card.addView(body);
        return card;
    }

    private String pxToDp(int px, android.util.DisplayMetrics dm) {
        return String.valueOf(Math.round(px / dm.density));
    }

    // ------------------------------------------------------------------ detail

    private void openClicker() {
        if (detailHost == null) {
            if (clicker == null) {
                clicker = new UxAutoClickerPanel(activity, new Runnable() {
                    @Override
                    public void run() {
                        closeDetail();
                    }
                });
            }
            detailHost = new FrameLayout(activity);
            detailHost.setBackgroundColor(pageBg);
            rootView.addView(detailHost, new FrameLayout.LayoutParams(-1, -1));
        }
        detailHost.setTag("ux_clicker_host");
        detailHost.removeAllViews();
        detailHost.addView(clicker.getView(), new FrameLayout.LayoutParams(-1, -1));
        clicker.onShow();
    }

    /**
     * Smart recorder page. It shares the accessibility service with the clicker but none of its
     * storage or state, so opening one never touches the other's running task.
     */
    private void openSmart() {
        if (smart == null) {
            smart = new UxSmartPanel(activity, new Runnable() {
                @Override
                public void run() {
                    closeDetail();
                }
            });
        }
        if (detailHost == null) {
            detailHost = new FrameLayout(activity);
            detailHost.setBackgroundColor(pageBg);
            rootView.addView(detailHost, new FrameLayout.LayoutParams(-1, -1));
        }
        detailHost.setTag("ux_smart_host");
        detailHost.removeAllViews();
        detailHost.addView(smart.getView(), new FrameLayout.LayoutParams(-1, -1));
        smart.onShow();
    }

    private void openAdSkip() {
        if (adSkip == null) {
            adSkip = new UxAdSkipPanel(activity, new Runnable() {
                @Override
                public void run() {
                    closeDetail();
                }
            });
        }
        if (detailHost == null) {
            detailHost = new FrameLayout(activity);
            detailHost.setBackgroundColor(pageBg);
            rootView.addView(detailHost, new FrameLayout.LayoutParams(-1, -1));
        }
        detailHost.setTag("ux_adskip_host");
        detailHost.removeAllViews();
        detailHost.addView(adSkip.getView(), new FrameLayout.LayoutParams(-1, -1));
        adSkip.onShow();
    }

    private void closeDetail() {
        if (detailHost == null) {
            return;
        }
        if (clicker != null) {
            clicker.onHide();
        }
        if (adSkip != null) {
            adSkip.onHide();
        }
        if (smart != null) {
            smart.onHide();
        }
        // detach the panels first: a view cannot be added to a new parent while it still has one,
        // and panels are reused (keeping scroll position and callbacks) on the next open
        if (clicker != null && clicker.getView().getParent() == detailHost) {
            detailHost.removeView(clicker.getView());
        }
        if (adSkip != null && adSkip.getView().getParent() == detailHost) {
            detailHost.removeView(adSkip.getView());
        }
        if (smart != null && smart.getView().getParent() == detailHost) {
            detailHost.removeView(smart.getView());
        }
        rootView.removeView(detailHost);
        detailHost = null;
    }

    // ------------------------------------------------------------------ ui helpers

    private void resolveTheme() {
        boolean dark = (activity.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        pageBg = themeColor("uxBg", dark ? 0xFF0E1013 : 0xFFF5F6F8);
        cardBg = themeColor("uxSurface", dark ? 0xFF171A1F : 0xFFFFFFFF);
        stroke = themeColor("uxDivider", dark ? 0xFF262B33 : 0xFFE6E8EC);
        textMain = themeColor("uxText", dark ? 0xFFF2F4F7 : 0xFF111418);
        textDim = themeColor("uxTextSecondary", dark ? 0xFF98A2B3 : 0xFF6B7280);
        accent = themeColor("colorPrimary", 0xFF3B82F6);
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

    private TextView sectionLabel(String text) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(12f);
        t.setTextColor(textDim);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setPadding(dp(4), dp(20), dp(4), dp(6));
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

    private int dp(float v) {
        return (int) (v * activity.getResources().getDisplayMetrics().density + 0.5f);
    }
}
