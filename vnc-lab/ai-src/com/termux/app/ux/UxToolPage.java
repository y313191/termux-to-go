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
    }

    @Override
    public void onHide() {
        if (clicker != null) {
            clicker.onHide();
        }
        if (adSkip != null) {
            adSkip.onHide();
        }
    }

    @Override
    public boolean onBackPressed() {
        if (detailHost != null) {
            closeDetail();
            return true;
        }
        // 工具页现为「更多」下的二级页，返回键回更多页
        activity.switchTo(UxTabNav.MORE_PAGE);
        return true;
    }

    // ------------------------------------------------------------------ list

    private void buildList() {
        listScroll = new ScrollView(activity);
        listScroll.setBackgroundColor(pageBg);
        listScroll.setFillViewport(true);
        listScroll.setTag("ux_tools_list");

        listContent = new LinearLayout(activity);
        listContent.setOrientation(LinearLayout.VERTICAL);
        listContent.setPadding(dp(UxTokens.PAGE_PAD), 0, dp(UxTokens.PAGE_PAD), dp(30));
        listScroll.addView(listContent, new ViewGroup.LayoutParams(-1, -2));

        LinearLayout head = new LinearLayout(activity);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setPadding(dp(0), dp(18), dp(4), dp(4));

        // 返回按钮：从「更多」页进入时可见，点击回更多页
        ImageView back = new ImageView(activity);
        int bres = activity.getResources().getIdentifier("ux_ic_back", "drawable",
                activity.getPackageName());
        if (bres != 0) {
            back.setImageResource(bres);
        }
        back.setColorFilter(textMain);
        back.setPadding(dp(8), dp(8), dp(8), dp(8));
        back.setBackground(UxTokens.pill(activity, false));
        back.setClickable(true);
        back.setContentDescription("返回");
        back.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                activity.switchTo(UxTabNav.MORE_PAGE);
            }
        });
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(dp(40), dp(40));
        blp.rightMargin = dp(10);
        head.addView(back, blp);

        LinearLayout titleCol = new LinearLayout(activity);
        titleCol.setOrientation(LinearLayout.VERTICAL);
        head.addView(titleCol, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView title = new TextView(activity);
        title.setText("工具");
        title.setTextSize(UxTokens.FS_H1);
        title.setTypeface(UxTokens.titleFace());
        title.setLetterSpacing(-0.01f);
        title.setTextColor(textMain);
        titleCol.addView(title);

        TextView sub = new TextView(activity);
        sub.setText("自动化与小工具");
        sub.setTextSize(UxTokens.FS_SMALL);
        sub.setTextColor(UxTokens.MUTED);
        sub.setPadding(0, dp(5), 0, 0);
        titleCol.addView(sub);
        listContent.addView(head);

        listContent.addView(sectionLabel("自动化"));
        listContent.addView(toolCard("自动点击器", "录制屏幕点击，按原节奏循环执行 · 免 root",
                "ux_tool_clicker", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openClicker();
                    }
                }));
        listContent.addView(toolCard("跳开屏广告", "打开应用时自动跳过开屏广告 · 免 root",
                "ux_tool_adskip", new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openAdSkip();
                    }
                }));
    }

    private View toolCard(String name, String desc, String tag, View.OnClickListener click) {
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(UxTokens.cardBg(activity));
        card.setElevation(dp(1));
        card.setPadding(dp(16), dp(16), dp(14), dp(16));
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
        // detach the panels first: a view cannot be added to a new parent while it still has one,
        // and panels are reused (keeping scroll position and callbacks) on the next open
        if (clicker != null && clicker.getView().getParent() == detailHost) {
            detailHost.removeView(clicker.getView());
        }
        if (adSkip != null && adSkip.getView().getParent() == detailHost) {
            detailHost.removeView(adSkip.getView());
        }
        rootView.removeView(detailHost);
        detailHost = null;
    }

    // ------------------------------------------------------------------ ui helpers

    private void resolveTheme() {
        boolean dark = (activity.getResources().getConfiguration().uiMode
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
        t.setTextSize(UxTokens.FS_SMALL);
        t.setTextColor(UxTokens.MUTED);
        t.setTypeface(UxTokens.titleFace());
        t.setLetterSpacing(0.06f);
        t.setPadding(dp(4), dp(22), dp(4), dp(8));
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
