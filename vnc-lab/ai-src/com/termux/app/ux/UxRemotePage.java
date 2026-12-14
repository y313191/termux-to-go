package com.termux.app.ux;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * "远程" tab: a segmented switch on top of the existing VNC page plus the new
 * SSH host manager. Both children keep their own lifecycle, the wrapper only
 * forwards the events of the active one.
 */
public class UxRemotePage extends UxBasePage {

    private static final int TAB_VNC = 0;
    private static final int TAB_SSH = 1;

    private LinearLayout pageRoot;
    private FrameLayout body;
    private UxVncPage vnc;
    private UxSshView ssh;
    private final TextView[] tabs = new TextView[2];
    private int mode = TAB_VNC;
    /** Header (title + subtitle) and VNC/SSH segment bar, hidden when VNC goes fullscreen. */
    private View headerView;
    private View segmentsView;

    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int inputBg;
    private int accent;

    public UxRemotePage(UxShellActivity activity) {
        super(activity);
    }

    @Override
    public void onCreate(Context c, ViewGroup parent) {
        resolveTheme();

        pageRoot = new LinearLayout(c);
        pageRoot.setOrientation(LinearLayout.VERTICAL);
        pageRoot.setBackgroundColor(pageBg);
        pageRoot.setTag("ux_remote_page");
        parent.addView(pageRoot, new ViewGroup.LayoutParams(-1, -1));

        addHeader(c);
        addSegments(c);

        body = new FrameLayout(c);
        pageRoot.addView(body, new LinearLayout.LayoutParams(-1, 0, 1f));

        vnc = new UxVncPage(activity);
        vnc.onCreate(c, body);

        ssh = new UxSshView(activity);
        body.addView(ssh.getView(), new FrameLayout.LayoutParams(-1, -1));
        ssh.getView().setVisibility(View.GONE);

        root = pageRoot;
        renderTabs();
    }

    private void addHeader(Context c) {
        LinearLayout head = new LinearLayout(c);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(4), dp(22), dp(4), dp(2));

        TextView title = new TextView(c);
        title.setText("远程");
        title.setTextSize(UxTokens.FS_H1);
        title.setTypeface(UxTokens.titleFace());
        title.setLetterSpacing(-0.01f);
        title.setTextColor(UxTokens.INK);
        title.setIncludeFontPadding(false);
        head.addView(title);

        TextView sub = new TextView(c);
        sub.setText("连接桌面与主机");
        sub.setTextSize(UxTokens.FS_SMALL);
        sub.setTextColor(UxTokens.MUTED);
        sub.setPadding(0, dp(5), 0, 0);
        head.addView(sub);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.leftMargin = dp(UxTokens.PAGE_PAD);
        lp.rightMargin = dp(UxTokens.PAGE_PAD);
        pageRoot.addView(head, lp);
        headerView = head;
    }

    private void addSegments(Context c) {
        LinearLayout bar = new LinearLayout(c);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setPadding(dp(4), dp(4), dp(4), dp(4));
        bar.setBackground(round(UxTokens.SURFACE_2, UxTokens.RADIUS_PILL, 0, 0));
        bar.setTag("ux_remote_segments");

        String[] names = {"VNC", "SSH"};
        for (int i = 0; i < names.length; i++) {
            final int idx = i;
            TextView t = new TextView(c);
            t.setText(names[i]);
            t.setTextSize(13f);
            t.setGravity(Gravity.CENTER);
            t.setSingleLine(true);
            t.setIncludeFontPadding(false);
            t.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    setMode(idx);
                }
            });
            tabs[i] = t;
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, dp(36), 1f);
            p.setMargins(dp(2), 0, dp(2), 0);
            bar.addView(t, p);
        }

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.setMargins(dp(UxTokens.PAGE_PAD), dp(10), dp(UxTokens.PAGE_PAD), 0);
        pageRoot.addView(bar, lp);
        segmentsView = bar;
    }

    /**
     * Hide/show this page's own chrome (title + segment switch) so the VNC viewer can occupy the
     * whole screen. Called from {@code UxShellActivity.setVncImmersive} via the page array.
     */
    public void setVncFullscreen(boolean full) {
        if (headerView != null) {
            headerView.setVisibility(full ? View.GONE : View.VISIBLE);
        }
        if (segmentsView != null) {
            segmentsView.setVisibility(full ? View.GONE : View.VISIBLE);
        }
    }

    private void renderTabs() {
        for (int i = 0; i < tabs.length; i++) {
            TextView t = tabs[i];
            if (t == null) {
                continue;
            }
            boolean on = i == mode;
            t.setTextColor(on ? UxTokens.ON_INK : UxTokens.MUTED);
            t.setTypeface(on ? UxTokens.titleFace() : UxTokens.bodyFace());
            GradientDrawable bg;
            if (on) {
                bg = UxTokens.solid(activity, UxTokens.INK, UxTokens.RADIUS_PILL);
            } else {
                bg = new GradientDrawable();
                bg.setColor(Color.TRANSPARENT);
                bg.setCornerRadius(dp(999));
            }
            t.setBackground(new RippleDrawable(
                    ColorStateList.valueOf(on ? 0x22FFFFFF : 0x14000000), bg, null));
        }
    }

    private void setMode(int m) {
        if (m == mode) {
            return;
        }
        if (mode == TAB_VNC && vnc != null) {
            vnc.onHide();
        } else if (ssh != null) {
            ssh.onHide();
        }
        mode = m;
        if (vnc != null && vnc.getView() != null) {
            vnc.getView().setVisibility(m == TAB_VNC ? View.VISIBLE : View.GONE);
        }
        if (ssh != null && ssh.getView() != null) {
            ssh.getView().setVisibility(m == TAB_SSH ? View.VISIBLE : View.GONE);
        }
        if (m == TAB_VNC && vnc != null) {
            vnc.onShow();
        } else if (m == TAB_SSH && ssh != null) {
            ssh.onShow();
        }
        renderTabs();
    }

    @Override
    public void onShow() {
        if (mode == TAB_VNC && vnc != null) {
            vnc.onShow();
        } else if (ssh != null) {
            ssh.onShow();
        }
    }

    @Override
    public void onHide() {
        if (mode == TAB_VNC && vnc != null) {
            vnc.onHide();
        } else if (ssh != null) {
            ssh.onHide();
        }
    }

    @Override
    public boolean onBackPressed() {
        if (mode == TAB_VNC && vnc != null) {
            return vnc.onBackPressed();
        }
        if (ssh != null) {
            return ssh.onBackPressed();
        }
        return false;
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent e) {
        if (mode == TAB_VNC && vnc != null) {
            return vnc.dispatchKeyEvent(e);
        }
        return false;
    }

    @Override
    public void onSessionsChanged() {
        if (vnc != null) {
            vnc.onSessionsChanged();
        }
    }

    // ------------------------------------------------------------------ theme

    private void resolveTheme() {
        boolean dark = (activity.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        pageBg = themeColor("uxBg", UxTokens.BG);
        cardBg = themeColor("uxSurface", UxTokens.SURFACE);
        stroke = themeColor("uxDivider", UxTokens.BORDER);
        textMain = themeColor("uxText", UxTokens.INK);
        textDim = themeColor("uxTextSecondary", UxTokens.MUTED);
        inputBg = themeColor("uxInputBg", UxTokens.SURFACE_2);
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

    private GradientDrawable round(int color, int radius, int strokeWidth, int strokeColor) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(radius));
        if (strokeWidth > 0) {
            g.setStroke(dp(strokeWidth), strokeColor);
        }
        return g;
    }

    private int dp(float v) {
        return (int) (v * activity.getResources().getDisplayMetrics().density + 0.5f);
    }
}
