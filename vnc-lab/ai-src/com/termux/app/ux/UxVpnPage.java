package com.termux.app.ux;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Typeface;
import android.net.Uri;
import android.net.VpnService;
import android.os.Handler;
import android.provider.OpenableColumns;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.List;

/**
 * The "更多 → OpenVPN 全局代理" page. Self-contained UI in the project's monochrome style.
 *
 * <p>Capabilities (minimum viable loop): import a .ovpn profile, pick one, connect/disconnect,
 * see the real engine state and logs. Credentials are asked at connect time and never persisted.
 */
public class UxVpnPage extends UxBasePage {

    /** startActivityForResult request codes (routed through UxShellActivity.onActivityResult). */
    public static final int REQ_FILE = 0x5650;   // 'VP'
    public static final int REQ_VPN = 0x5651;

    public UxVpnPage(UxShellActivity a) {
        super(a);
    }

    /**
     * Static entry called by UxShellActivity.onActivityResult for the document picker.
     *
     * <p>Deliberately static: the result must be handled even when the page instance cannot be
     * located (activity recreated, page not created yet, cross-dex lookup quirks). It only needs
     * a Context, so it writes the profile straight into {@link UxVpnProfileStore}.
     */
    public static void handleFileResult(Context ctx, Intent data) {
        // The browser's <input type=file> picker reuses the same request code; let it consume
        // its own result first (it must also see a cancelled picker with data == null).
        if (UxBrowserPage.handlePickerResult(ctx, data)) {
            return;
        }
        if (ctx == null || data == null || data.getData() == null) {
            return;
        }
        Uri uri = data.getData();
        String name = null;
        Cursor cur = null;
        try {
            cur = ctx.getContentResolver().query(uri,
                    new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (cur != null && cur.moveToFirst()) {
                name = cur.getString(0);
            }
        } catch (Throwable ignored) {
        } finally {
            if (cur != null) {
                cur.close();
            }
        }
        StringBuilder sb = new StringBuilder();
        try {
            InputStream in = ctx.getContentResolver().openInputStream(uri);
            if (in == null) {
                Toast.makeText(ctx, "无法读取所选文件", Toast.LENGTH_SHORT).show();
                return;
            }
            BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line).append('\n');
            }
            r.close();
        } catch (Throwable t) {
            Toast.makeText(ctx, "读取失败: " + t.getClass().getSimpleName(),
                    Toast.LENGTH_LONG).show();
            return;
        }
        String raw = sb.toString();
        String error = UxOvpnConfig.validate(raw);
        if (error != null) {
            Toast.makeText(ctx, error, Toast.LENGTH_LONG).show();
            return;
        }
        if (name == null || name.trim().isEmpty()) {
            name = "配置" + (UxVpnProfileStore.all(ctx).size() + 1);
        }
        UxVpnProfileStore.save(ctx, name, raw);
        Toast.makeText(ctx, "已导入「" + name + "」", Toast.LENGTH_SHORT).show();
    }

    private final Handler ui = new Handler();
    private final Runnable refresh = new Runnable() {
        @Override
        public void run() {
            refreshState();
            ui.postDelayed(this, 1000L);
        }
    };

    private LinearLayout profileList;
    private TextView stateDot;
    private TextView stateLabel;
    private TextView stateMessage;
    private LinearLayout trafficRow;
    private TextView trafficUp;
    private TextView trafficDown;
    private TextView logView;
    private TextView connectButton;
    private TextView subtitleView;
    private LinearLayout historyList;
    private ScrollView logScroll;
    private LinearLayout logSection;
    private TextView logSummary;
    private TextView logArrow;
    private LinearLayout historySection;
    private TextView historySummary;
    private TextView historyArrow;
    /** Signature of the last rendered state; skips redundant UI work each tick. */
    private String lastSignature;

    @Override
    public void onCreate(Context ctx, ViewGroup container) {
        FrameLayout rootView = new FrameLayout(ctx);
        rootView.setBackgroundColor(UxTokens.BG);
        container.addView(rootView, new ViewGroup.LayoutParams(-1, -1));
        root = rootView;

        ScrollView scroll = new ScrollView(activity);
        scroll.setBackgroundColor(UxTokens.BG);
        rootView.addView(scroll, new FrameLayout.LayoutParams(-1, -1));

        LinearLayout body = new LinearLayout(activity);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(UxTokens.PAGE_PAD), 0, dp(UxTokens.PAGE_PAD), dp(40));
        // ScrollView is a FrameLayout: a bare ViewGroup.LayoutParams would be measured against
        // the viewport instead of the content.
        scroll.addView(body, new ScrollView.LayoutParams(-1, -2));

        // ---- header -------------------------------------------------------
        LinearLayout head = new LinearLayout(activity);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setPadding(0, dp(14), 0, 0);
        body.addView(head, new LinearLayout.LayoutParams(-1, -2));

        ImageView back = new ImageView(activity);
        int bres = resDrawable("ux_ic_back");
        if (bres != 0) {
            back.setImageResource(bres);
        }
        back.setColorFilter(UxTokens.INK);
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
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(dp(38), dp(38));
        blp.rightMargin = dp(8);
        head.addView(back, blp);

        TextView title = new TextView(activity);
        title.setText("OpenVpn Core");
        title.setTextSize(UxTokens.FS_H1);
        title.setTypeface(UxTokens.titleFace());
        title.setTextColor(UxTokens.INK);
        head.addView(title, new LinearLayout.LayoutParams(0, -2, 1f));

        ImageView icon = new ImageView(activity);
        int ic = resDrawable("ux_ic_vpn");
        if (ic != 0) {
            icon.setImageResource(ic);
            icon.setColorFilter(UxTokens.MUTED);
        }
        head.addView(icon, new LinearLayout.LayoutParams(dp(20), dp(20)));

        // Only shown before permission is granted; doubles as the grant entry.
        subtitleView = new TextView(activity);
        subtitleView.setTextSize(UxTokens.FS_SMALL);
        subtitleView.setTextColor(UxTokens.MUTED);
        subtitleView.setPadding(0, dp(2), 0, 0);
        subtitleView.setVisibility(View.GONE);
        subtitleView.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                askVpnPermission();
            }
        });
        body.addView(subtitleView, new LinearLayout.LayoutParams(-1, -2));

        // ---- hero: state + live traffic ------------------------------------
        LinearLine stateRow = new LinearLine();
        stateRow.setPadding(0, dp(30), 0, 0);
        stateDot = new TextView(activity);
        stateDot.setBackground(UxTokens.dot(activity, UxTokens.MUTED));
        stateRow.add(stateDot, new LinearLayout.LayoutParams(dp(8), dp(8)));

        stateLabel = new TextView(activity);
        stateLabel.setText("未连接");
        stateLabel.setTextSize(30f);
        stateLabel.setTypeface(UxTokens.titleFace());
        stateLabel.setTextColor(UxTokens.INK);
        stateLabel.setPadding(dp(12), 0, 0, 0);
        stateRow.add(stateLabel, new LinearLayout.LayoutParams(-2, -2));
        body.addView(stateRow, new LinearLayout.LayoutParams(-1, -2));

        stateMessage = new TextView(activity);
        stateMessage.setText("导入 .ovpn 配置后点击连接");
        stateMessage.setTextSize(UxTokens.FS_BODY);
        stateMessage.setTextColor(UxTokens.MUTED);
        stateMessage.setPadding(dp(20), dp(4), 0, 0);
        body.addView(stateMessage, new LinearLayout.LayoutParams(-1, -2));

        // Two equal columns, tabular figures so digits do not jitter while traffic ticks.
        trafficRow = new LinearLine();
        trafficRow.setPadding(0, dp(22), 0, 0);
        trafficRow.setVisibility(View.GONE);
        trafficUp = trafficCell("↑", "0 B");
        trafficDown = trafficCell("↓", "0 B");
        trafficRow.addView(trafficUp, new LinearLayout.LayoutParams(0, -2, 1f));
        trafficRow.addView(trafficDown, new LinearLayout.LayoutParams(0, -2, 1f));
        body.addView(trafficRow, new LinearLayout.LayoutParams(-1, -2));

        // ---- primary action ------------------------------------------------
        connectButton = new TextView(activity);
        connectButton.setText("连接");
        connectButton.setTextSize(16f);
        connectButton.setTypeface(UxTokens.titleFace());
        connectButton.setGravity(Gravity.CENTER);
        connectButton.setTextColor(UxTokens.ON_INK);
        connectButton.setBackground(UxTokens.solid(activity, UxTokens.INK, UxTokens.RADIUS_PILL));
        connectButton.setClickable(true);
        connectButton.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                onConnectClick();
            }
        });
        LinearLayout.LayoutParams cbp = new LinearLayout.LayoutParams(-1, dp(54));
        cbp.topMargin = dp(26);
        body.addView(connectButton, cbp);

        // ---- profiles ------------------------------------------------------
        body.addView(sectionLabel("配置"), sectionParams(34));

        LinearLayout profileCard = new LinearLayout(activity);
        profileCard.setOrientation(LinearLayout.VERTICAL);
        UxTokens.applyCard(profileCard);
        body.addView(profileCard, new LinearLayout.LayoutParams(-1, -2));

        profileList = new LinearLayout(activity);
        profileList.setOrientation(LinearLayout.VERTICAL);
        profileCard.addView(profileList, new LinearLayout.LayoutParams(-1, -2));

        profileCard.addView(divider());
        LinearLine importRow = new LinearLine();
        importRow.setPadding(dp(8), dp(13), dp(8), dp(13));
        TextView paste = importAction("粘贴导入", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showPasteImport();
            }
        });
        importRow.add(paste, new LinearLayout.LayoutParams(0, -2, 1f));
        TextView fromFile = importAction("文件导入", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showFileImport();
            }
        });
        importRow.add(fromFile, new LinearLayout.LayoutParams(0, -2, 1f));
        profileCard.addView(importRow, new LinearLayout.LayoutParams(-1, -2));

        // ---- log + history, collapsed by default ---------------------------
        LinearLayout tools = new LinearLayout(activity);
        tools.setOrientation(LinearLayout.VERTICAL);
        UxTokens.applyCard(tools);
        body.addView(tools, sectionParams(14));

        // engine log row
        LinearLayout logHead = new LinearLayout(activity);
        logHead.setOrientation(LinearLayout.HORIZONTAL);
        logHead.setGravity(Gravity.CENTER_VERTICAL);
        logHead.setPadding(dp(16), dp(15), dp(16), dp(15));
        logHead.setClickable(true);
        tools.addView(logHead, new LinearLayout.LayoutParams(-1, -2));

        TextView logTitle = rowTitle("引擎日志");
        logHead.addView(logTitle, new LinearLayout.LayoutParams(-2, -2));
        logSummary = new TextView(activity);
        logSummary.setTextSize(UxTokens.FS_SMALL);
        logSummary.setTextColor(UxTokens.MUTED);
        logSummary.setGravity(Gravity.END);
        logSummary.setPadding(dp(10), 0, dp(6), 0);
        logHead.addView(logSummary, new LinearLayout.LayoutParams(0, -2, 1f));
        logArrow = rowArrow("›");
        logHead.addView(logArrow);

        logSection = new LinearLayout(activity);
        logSection.setOrientation(LinearLayout.VERTICAL);
        logSection.setVisibility(View.GONE);
        logSection.setPadding(dp(14), 0, dp(14), dp(14));
        tools.addView(logSection, new LinearLayout.LayoutParams(-1, -2));

        logScroll = new ScrollView(activity);
        logScroll.setBackground(UxTokens.solid(activity, UxTokens.SURFACE_2, UxTokens.RADIUS_CTL));
        logView = new TextView(activity);
        logView.setTextSize(UxTokens.FS_SMALL);
        logView.setTextColor(UxTokens.INK_2);
        logView.setPadding(dp(12), dp(10), dp(12), dp(10));
        logView.setLineSpacing(dp(2), 1.0f);
        logView.setText("尚无日志");
        // FrameLayout.LayoutParams: ScrollView measures children against its own type; a plain
        // ViewGroup.LayoutParams squashes the body to the box height and kills scrolling.
        logScroll.addView(logView, new FrameLayout.LayoutParams(-1, -2));
        logScroll.setClipToPadding(false);
        logScroll.setPadding(0, dp(4), 0, dp(4));
        logScroll.setOnTouchListener(new View.OnTouchListener() {
            private final float[] lastY = {0f};

            @Override
            public boolean onTouch(View v, MotionEvent event) {
                switch (event.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        lastY[0] = event.getY();
                        v.getParent().requestDisallowInterceptTouchEvent(true);
                        break;
                    case MotionEvent.ACTION_MOVE: {
                        float dy = event.getY() - lastY[0];
                        boolean atTop = !logScroll.canScrollVertically(-1);
                        boolean atBottom = !logScroll.canScrollVertically(1);
                        boolean handBack = (dy > 0 && atTop) || (dy < 0 && atBottom);
                        v.getParent().requestDisallowInterceptTouchEvent(!handBack);
                        lastY[0] = event.getY();
                        break;
                    }
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        v.getParent().requestDisallowInterceptTouchEvent(false);
                        break;
                    default:
                        break;
                }
                return false;
            }
        });
        logSection.addView(logScroll, new LinearLayout.LayoutParams(-1, dp(180)));

        TextView clear = importAction("清空日志", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxVpnState.clearLogs(activity);
                refreshState();
            }
        });
        clear.setTextSize(UxTokens.FS_SMALL);
        clear.setTextColor(UxTokens.MUTED);
        LinearLayout clearRow = new LinearLayout(activity);
        clearRow.setOrientation(LinearLayout.HORIZONTAL);
        clearRow.setGravity(Gravity.END);
        clearRow.setPadding(0, dp(8), 0, 0);
        clearRow.addView(clear, new LinearLayout.LayoutParams(-2, -2));
        logSection.addView(clearRow, new LinearLayout.LayoutParams(-1, -2));

        logHead.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean open = logSection.getVisibility() != View.VISIBLE;
                logSection.setVisibility(open ? View.VISIBLE : View.GONE);
                logArrow.setText(open ? "⌄" : "›");
            }
        });

        tools.addView(divider());

        // traffic history row
        LinearLayout histHead = new LinearLayout(activity);
        histHead.setOrientation(LinearLayout.HORIZONTAL);
        histHead.setGravity(Gravity.CENTER_VERTICAL);
        histHead.setPadding(dp(16), dp(15), dp(16), dp(15));
        histHead.setClickable(true);
        tools.addView(histHead, new LinearLayout.LayoutParams(-1, -2));

        TextView histTitle = rowTitle("历史流量");
        histHead.addView(histTitle, new LinearLayout.LayoutParams(-2, -2));
        historySummary = new TextView(activity);
        historySummary.setTextSize(UxTokens.FS_SMALL);
        historySummary.setTextColor(UxTokens.MUTED);
        historySummary.setGravity(Gravity.END);
        historySummary.setPadding(dp(10), 0, dp(6), 0);
        UxTokens.tabular(historySummary);
        histHead.addView(historySummary, new LinearLayout.LayoutParams(0, -2, 1f));
        historyArrow = rowArrow("›");
        histHead.addView(historyArrow);

        historySection = new LinearLayout(activity);
        historySection.setOrientation(LinearLayout.VERTICAL);
        historySection.setVisibility(View.GONE);
        historySection.setPadding(dp(16), 0, dp(16), dp(14));
        tools.addView(historySection, new LinearLayout.LayoutParams(-1, -2));

        historyList = new LinearLayout(activity);
        historyList.setOrientation(LinearLayout.VERTICAL);
        historySection.addView(historyList, new LinearLayout.LayoutParams(-1, -2));

        histHead.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean open = historySection.getVisibility() != View.VISIBLE;
                historySection.setVisibility(open ? View.VISIBLE : View.GONE);
                historyArrow.setText(open ? "⌄" : "›");
            }
        });
    }

    // ---- small ui helpers -------------------------------------------------

    private LinearLayout.LayoutParams sectionParams(int topMarginDp) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(topMarginDp);
        return lp;
    }

    /** 1px separator, inset from both edges like a grouped list. */
    private View divider() {
        View v = new View(activity);
        v.setBackgroundColor(UxTokens.BORDER);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, Math.max(1, dp(0.6f)));
        lp.leftMargin = dp(16);
        lp.rightMargin = dp(16);
        v.setLayoutParams(lp);
        return v;
    }

    /** One traffic column: small arrow, then the value in tabular figures. */
    private TextView trafficCell(String arrow, String value) {
        TextView t = new TextView(activity);
        t.setText(arrow + "  " + value);
        t.setTextSize(19f);
        t.setTypeface(UxTokens.titleFace());
        t.setTextColor(UxTokens.INK_2);
        UxTokens.tabular(t);
        return t;
    }

    private TextView rowTitle(String text) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(UxTokens.FS_BODY);
        t.setTextColor(UxTokens.INK);
        return t;
    }

    private TextView rowArrow(String text) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(UxTokens.FS_BODY);
        t.setTextColor(UxTokens.MUTED);
        return t;
    }

    private TextView importAction(String text, View.OnClickListener click) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(UxTokens.FS_BODY);
        t.setTextColor(UxTokens.INK);
        t.setGravity(Gravity.CENTER);
        t.setClickable(true);
        t.setOnClickListener(click);
        return t;
    }

    @Override
    public void onShow() {
        refreshState();
        ui.removeCallbacks(refresh);
        ui.post(refresh);
    }

    @Override
    public void onHide() {
        ui.removeCallbacks(refresh);
    }

    @Override
    public boolean onBackPressed() {
        activity.switchTo(7); // back to the "更多" page
        return true;
    }

    // ------------------------------------------------------------------ state

    private void refreshState() {
        try {
            String state = UxVpnState.state(activity);
            String message = UxVpnState.message(activity);
            String profile = UxVpnState.profile(activity);
            String traffic = "↑ " + UxVpnState.formatBytes(UxVpnState.bytesOut(activity))
                    + "   ↓ " + UxVpnState.formatBytes(UxVpnState.bytesIn(activity));
            String logText = UxVpnState.logs(activity);
            boolean authorized = VpnService.prepare(activity) == null;
            List<UxVpnProfileStore.Profile> profiles = UxVpnProfileStore.all(activity);

            // Rebuilding views every second makes the whole page relayout and swallows taps
            // (DOWN and UP land on different layouts). Only touch the UI when something changed.
            StringBuilder sig = new StringBuilder(64);
            sig.append(state).append('|').append(message).append('|').append(profile)
                    .append('|').append(traffic).append('|').append(logText == null ? 0 : logText.length())
                    .append('|').append(authorized).append('|').append(profiles.size());
            for (int i = 0; i < profiles.size(); i++) {
                sig.append(',').append(profiles.get(i).name);
            }
            long[] hist = UxVpnHistory.totals(activity);
            sig.append('#').append(hist[0]).append(',').append(hist[1]).append(',').append(hist[2]);
            String signature = sig.toString();
            if (signature.equals(lastSignature)) {
                return;
            }
            lastSignature = signature;

            int dotColor = UxTokens.MUTED;
            String label = "未连接";
            if (UxVpnState.CONNECTING.equals(state)) {
                dotColor = UxTokens.INK;
                label = "连接中";
            } else if (UxVpnState.ON.equals(state)) {
                dotColor = UxTokens.INK;
                label = "已连接";
            } else if (UxVpnState.ERROR.equals(state)) {
                dotColor = UxTokens.DANGER;
                label = "连接失败";
            }
            subtitleView.setText("需要系统 VPN 授权，点此授权");
            subtitleView.setVisibility(authorized ? View.GONE : View.VISIBLE);
            stateDot.setBackground(UxTokens.dot(activity, dotColor));
            stateLabel.setText(label);
            renderHistory();
            stateMessage.setText(profiles.isEmpty()
                    ? "导入 .ovpn 配置后点击连接"
                    : (profile.isEmpty() ? "" : profile + " · ") + message);

            boolean connected = UxVpnState.ON.equals(state)
                    || UxVpnState.CONNECTING.equals(state);
            trafficUp.setText("↑  " + UxVpnState.formatBytes(UxVpnState.bytesOut(activity)));
            trafficDown.setText("↓  " + UxVpnState.formatBytes(UxVpnState.bytesIn(activity)));
            // Live counters only make sense during a session; history keeps the past, so a paused
            // tunnel must not leave stale numbers on screen.
            trafficRow.setVisibility(connected ? View.VISIBLE : View.GONE);

            connectButton.setText(connected ? "断开" : "连接");
            connectButton.setTextColor(connected ? UxTokens.INK : UxTokens.ON_INK);
            connectButton.setBackground(connected
                    ? UxTokens.outline(activity, UxTokens.RADIUS_PILL)
                    : UxTokens.solid(activity, UxTokens.INK, UxTokens.RADIUS_PILL));

            if (logText == null || logText.isEmpty()) {
                logView.setText("尚无日志");
                logSummary.setText("暂无");
            } else {
                logView.setText(logText);
                logSummary.setText(logText.split("\n").length + " 行");
            }
            historySummary.setText("↑ " + UxVpnState.formatBytes(hist[1])
                    + "  ↓ " + UxVpnState.formatBytes(hist[0]));
            logScroll.post(new Runnable() {
                @Override
                public void run() {
                    logScroll.fullScroll(View.FOCUS_DOWN);
                }
            });
            renderProfiles(profile);
        } catch (Throwable ignored) {
        }
    }

    /** Rebuilds the "历史流量" card: all-time totals plus the latest few sessions. */
    private void renderHistory() {
        if (historyList == null) {
            return;
        }
        historyList.removeAllViews();
        long[] totals = UxVpnHistory.totals(activity);
        List<UxVpnHistory.Session> recent = UxVpnHistory.recent(activity);

        LinearLine head = new LinearLine();
        TextView label = new TextView(activity);
        label.setText("累计");
        label.setTextSize(UxTokens.FS_SMALL);
        label.setTextColor(UxTokens.MUTED);
        head.add(label, new LinearLayout.LayoutParams(-2, -2));

        TextView total = new TextView(activity);
        total.setText("↑ " + UxVpnState.formatBytes(totals[1])
                + "   ↓ " + UxVpnState.formatBytes(totals[0]));
        total.setTextSize(UxTokens.FS_BODY);
        total.setTypeface(UxTokens.titleFace());
        total.setTextColor(UxTokens.INK);
        UxTokens.tabular(total);
        total.setPadding(dp(10), 0, 0, 0);
        head.add(total, new LinearLayout.LayoutParams(0, -2, 1f));
        historyList.addView(head, new LinearLayout.LayoutParams(-1, -2));

        TextView count = new TextView(activity);
        count.setText(totals[2] > 0 ? "共 " + totals[2] + " 次会话" : "还没有会话记录");
        count.setTextSize(UxTokens.FS_SMALL);
        count.setTextColor(UxTokens.MUTED);
        count.setPadding(0, dp(4), 0, 0);
        historyList.addView(count, new LinearLayout.LayoutParams(-1, -2));

        int shown = Math.min(3, recent.size());
        for (int i = 0; i < shown; i++) {
            UxVpnHistory.Session s = recent.get(i);
            TextView row = new TextView(activity);
            row.setText(UxVpnHistory.stamp(s.start) + "  ·  " + UxVpnHistory.duration(s.seconds())
                    + "  ·  ↑" + UxVpnState.formatBytes(s.out)
                    + "  ↓" + UxVpnState.formatBytes(s.in));
            row.setTextSize(UxTokens.FS_SMALL);
            row.setTextColor(UxTokens.INK_2);
            row.setSingleLine(true);
            row.setEllipsize(TextUtils.TruncateAt.END);
            UxTokens.tabular(row);
            row.setPadding(0, dp(6), 0, 0);
            historyList.addView(row, new LinearLayout.LayoutParams(-1, -2));
        }
    }

    private void renderProfiles(String activeName) {
        profileList.removeAllViews();
        List<UxVpnProfileStore.Profile> profiles = UxVpnProfileStore.all(activity);
        if (profiles.isEmpty()) {
            TextView empty = new TextView(activity);
            empty.setText("还没有配置，用下方按钮导入 .ovpn");
            empty.setTextSize(UxTokens.FS_SMALL);
            empty.setTextColor(UxTokens.MUTED);
            empty.setGravity(Gravity.CENTER);
            empty.setPadding(dp(16), dp(24), dp(16), dp(24));
            profileList.addView(empty, new LinearLayout.LayoutParams(-1, -2));
            return;
        }
        for (int i = 0; i < profiles.size(); i++) {
            final UxVpnProfileStore.Profile p = profiles.get(i);
            final boolean isActive = p.name.equals(activeName);
            final String target = p.name;

            LinearLayout row = new LinearLayout(activity);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(16), dp(13), dp(10), dp(13));
            row.setClickable(true);
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    UxOvpnEditor.open(activity, target, new Runnable() {
                        @Override
                        public void run() {
                            refreshState();
                        }
                    });
                }
            });
            profileList.addView(row, new LinearLayout.LayoutParams(-1, -2));

            // Active marker: a small filled dot, reserved space so names stay aligned.
            TextView mark = new TextView(activity);
            mark.setBackground(UxTokens.dot(activity, UxTokens.INK));
            mark.setVisibility(isActive ? View.VISIBLE : View.INVISIBLE);
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(dp(6), dp(6));
            mlp.rightMargin = dp(12);
            row.addView(mark, mlp);

            LinearLayout col = new LinearLayout(activity);
            col.setOrientation(LinearLayout.VERTICAL);
            row.addView(col, new LinearLayout.LayoutParams(0, -2, 1f));

            TextView name = new TextView(activity);
            name.setText(p.name);
            name.setTextSize(16f);
            name.setTypeface(UxTokens.titleFace());
            name.setTextColor(UxTokens.INK);
            name.setSingleLine(true);
            name.setEllipsize(TextUtils.TruncateAt.END);
            col.addView(name, new LinearLayout.LayoutParams(-1, -2));

            UxOvpnConfig cfg = UxOvpnConfig.parse(p.config);
            TextView desc = new TextView(activity);
            desc.setText(cfg.serverSummary());
            desc.setTextSize(UxTokens.FS_SMALL);
            desc.setTextColor(UxTokens.MUTED);
            desc.setPadding(0, dp(3), 0, 0);
            desc.setSingleLine(true);
            desc.setEllipsize(TextUtils.TruncateAt.END);
            col.addView(desc, new LinearLayout.LayoutParams(-1, -2));

            TextView del = textAction("删除", UxTokens.MUTED, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    UxDialog.Opts opts = new UxDialog.Opts();
                    opts.positive = "删除";
                    opts.negative = "取消";
                    opts.onPositive = new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface d, int which) {
                            UxVpnProfileStore.remove(activity, target);
                            if (UxVpnProfileStore.all(activity).isEmpty()) {
                                UxVpnState.set(activity, UxVpnState.OFF,
                                        "导入 .ovpn 配置后点击连接", "");
                            }
                            refreshState();
                        }
                    };
                    UxDialog.message(activity, "删除配置", "删除「" + target + "」？", opts);
                }
            });
            row.addView(del, new LinearLayout.LayoutParams(dp(46), -2));

            if (i < profiles.size() - 1) {
                profileList.addView(divider());
            }
        }
    }

    // ---------------------------------------------------------------- connect

    private void onConnectClick() {
        final String state = UxVpnState.state(activity);
        if (UxVpnState.ON.equals(state) || UxVpnState.CONNECTING.equals(state)) {
            Intent stop = new Intent(activity, UxVpnService.class)
                    .setAction(UxVpnService.ACTION_DISCONNECT);
            try {
                activity.startService(stop);
            } catch (Throwable t) {
                activity.toast("断开失败: " + t.getClass().getSimpleName());
            }
            return;
        }
        if (UxVpnProfileStore.active(activity) == null) {
            activity.toast("请先导入并选择一个 .ovpn 配置");
            return;
        }
        askVpnPermission(new Runnable() {
            @Override
            public void run() {
                askCredentialsIfNeeded();
            }
        });
    }

    private void askVpnPermission() {
        askVpnPermission(null);
    }

    /** Android requires an explicit user grant before a VpnService may establish a TUN. */
    private void askVpnPermission(final Runnable then) {
        Intent prepare;
        try {
            prepare = VpnService.prepare(activity);
        } catch (Throwable t) {
            activity.toast("VPN 授权检查失败: " + t.getClass().getSimpleName());
            return;
        }
        if (prepare == null) {
            if (then != null) {
                then.run();
            }
            return;
        }
        // The system dialog stays alive with startActivityForResult, but this shell activity is
        // singleTop and the result is not forwarded, so we do not depend on a callback: ask the
        // user to grant once, then tap connect again (one-time step per install).
        try {
            activity.startActivityForResult(prepare, REQ_VPN);
            activity.toast("请允许 VPN 授权，然后回到此页再点一次连接");
        } catch (Throwable t) {
            activity.toast("无法打开 VPN 授权界面: " + t.getClass().getSimpleName());
        }
    }

    private void askCredentialsIfNeeded() {
        UxVpnProfileStore.Profile p = UxVpnProfileStore.find(activity,
                UxVpnProfileStore.active(activity));
        if (p == null) {
            activity.toast("配置不存在");
            return;
        }
        UxOvpnConfig cfg = UxOvpnConfig.parse(p.config);
        if (!cfg.needsUserPass() && !cfg.keyEncrypted) {
            startVpn(null, null, null);
            return;
        }
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(20), dp(14), dp(20), 0);
        final EditText user = cfg.needsUserPass() ? field("账号") : null;
        final EditText pass = cfg.needsUserPass() ? field("密码") : null;
        final EditText key = cfg.keyEncrypted ? field("私钥密码") : null;
        if (user != null) {
            box.addView(labeled("账号", user));
        }
        if (pass != null) {
            box.addView(labeled("密码", pass));
        }
        if (key != null) {
            box.addView(labeled("私钥密码", key));
        }
        showInputDialog("连接凭据", box, new Runnable() {
            @Override
            public void run() {
                startVpn(user == null ? null : user.getText().toString().trim(),
                        pass == null ? null : pass.getText().toString(),
                        key == null ? null : key.getText().toString());
            }
        });
    }

    private void startVpn(String user, String pass, String key) {
        try {
            Intent i = new Intent(activity, UxVpnService.class)
                    .setAction(UxVpnService.ACTION_CONNECT);
            if (user != null) {
                i.putExtra(UxVpnService.EXTRA_USERNAME, user);
            }
            if (pass != null) {
                i.putExtra(UxVpnService.EXTRA_PASSWORD, pass);
            }
            if (key != null) {
                i.putExtra(UxVpnService.EXTRA_KEY_PASSWORD, key);
            }
            activity.startService(i);
            activity.toast("正在连接 OpenVPN…");
        } catch (Throwable t) {
            activity.toast("启动失败: " + t.getClass().getSimpleName());
        }
    }

    // ------------------------------------------------------------------ import

    private void showPasteImport() {
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(20), dp(12), dp(20), 0);
        final EditText name = field("配置名称");
        name.setSingleLine(true);
        box.addView(labeled("名称", name));
        final EditText text = field("粘贴完整 .ovpn 内容");
        text.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        text.setLines(8);
        text.setGravity(Gravity.TOP | Gravity.START);
        box.addView(labeled(".ovpn 内容", text));
        showInputDialog("导入配置", box, new Runnable() {
            @Override
            public void run() {
                String raw = text.getText().toString();
                String n = name.getText().toString().trim();
                if (n.isEmpty()) {
                    n = "配置" + (UxVpnProfileStore.all(activity).size() + 1);
                }
                importConfig(n, raw);
            }
        });
    }

    /** Opens the system document picker instead of asking for an absolute path. */
    private void showFileImport() {
        Intent pick = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        pick.addCategory(Intent.CATEGORY_OPENABLE);
        pick.setType("*/*");
        try {
            // No createChooser: a chooser wrapper can drop the requestCode on some ROMs,
            // so call the system document picker directly to keep the result callback intact.
            activity.startActivityForResult(pick, REQ_FILE);
        } catch (Throwable t) {
            activity.toast("无法打开文件选择器: " + t.getClass().getSimpleName());
        }
    }

    private void importFromUri(Uri uri) {
        String name = queryDisplayName(uri);
        StringBuilder sb = new StringBuilder();
        try {
            InputStream in = activity.getContentResolver().openInputStream(uri);
            if (in == null) {
                activity.toast("无法读取所选文件");
                return;
            }
            BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line).append('\n');
            }
            r.close();
        } catch (Throwable t) {
            activity.toast("读取失败: " + t.getClass().getSimpleName());
            return;
        }
        if (name == null || name.trim().isEmpty()) {
            name = "配置" + (UxVpnProfileStore.all(activity).size() + 1);
        }
        importConfig(name, sb.toString());
    }

    private String queryDisplayName(Uri uri) {
        String name = null;
        Cursor cur = null;
        try {
            cur = activity.getContentResolver().query(uri,
                    new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (cur != null && cur.moveToFirst()) {
                name = cur.getString(0);
            }
        } catch (Throwable ignored) {
        } finally {
            if (cur != null) {
                cur.close();
            }
        }
        return name;
    }

    /** Opens the same name+body editor used for pasting, pre-filled for an existing profile. */
    private void showEditProfile(String profileName) {
        final UxVpnProfileStore.Profile p = UxVpnProfileStore.find(activity, profileName);
        if (p == null) {
            activity.toast("配置已不存在");
            return;
        }
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(20), dp(12), dp(20), 0);

        final EditText nameField = field("配置名称");
        nameField.setSingleLine(true);
        nameField.setText(p.name);
        box.addView(labeled("名称", nameField));

        final EditText text = field("完整 .ovpn 内容");
        text.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        text.setLines(8);
        text.setGravity(Gravity.TOP | Gravity.START);
        text.setText(p.config);
        box.addView(labeled(".ovpn 内容", text));

        showInputDialog("编辑配置", box, new Runnable() {
            @Override
            public void run() {
                String n = nameField.getText().toString().trim();
                if (n.isEmpty()) {
                    n = p.name;
                }
                String raw = text.getText().toString();
                String error = UxOvpnConfig.validate(raw);
                if (error != null) {
                    activity.toast(error);
                    return;
                }
                if (!n.equals(p.name)) {
                    UxVpnProfileStore.remove(activity, p.name);
                }
                UxVpnProfileStore.save(activity, n, raw);
                UxVpnProfileStore.setActive(activity, n);
                activity.toast("已保存「" + n + "」");
                refreshState();
            }
        });
    }

    private void importConfig(String name, String raw) {
        String error = UxOvpnConfig.validate(raw);
        if (error != null) {
            activity.toast(error);
            return;
        }
        UxVpnProfileStore.save(activity, name, raw);
        activity.toast("已导入「" + name + "」");
        refreshState();
    }

    // -------------------------------------------------------------- UI helpers

    private final class LinearLine extends LinearLayout {
        LinearLine() {
            super(activity);
            setOrientation(LinearLayout.HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);
        }

        void add(View v, LinearLayout.LayoutParams lp) {
            addView(v, lp);
        }
    }

    private TextView pill(String text, boolean ink, View.OnClickListener click) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setGravity(Gravity.CENTER);
        t.setTextSize(UxTokens.FS_SMALL);
        t.setTypeface(UxTokens.titleFace());
        t.setTextColor(ink ? UxTokens.ON_INK : UxTokens.INK);
        t.setBackground(UxTokens.solid(activity,
                ink ? UxTokens.INK : UxTokens.SURFACE_2, UxTokens.RADIUS_PILL));
        t.setClickable(true);
        t.setOnClickListener(click);
        return t;
    }

    /** Plain, background-free text button for secondary/destructive actions. */
    private TextView textAction(String text, int color, View.OnClickListener click) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(UxTokens.FS_SMALL);
        t.setGravity(Gravity.CENTER);
        t.setTextColor(color);
        t.setClickable(true);
        t.setBackgroundColor(0x00000000);
        t.setPadding(dp(8), 0, dp(8), 0);
        t.setOnClickListener(click);
        return t;
    }

    private TextView sectionLabel(String text) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(UxTokens.FS_SMALL);
        t.setTextColor(UxTokens.MUTED);
        t.setTypeface(UxTokens.titleFace());
        t.setLetterSpacing(0.06f);
        t.setPadding(dp(4), dp(20), dp(4), dp(8));
        return t;
    }

    private EditText field(String hint) {
        EditText e = new EditText(activity);
        e.setHint(hint);
        e.setTextSize(UxTokens.FS_BODY);
        e.setTextColor(UxTokens.INK);
        e.setHintTextColor(UxTokens.MUTED);
        e.setBackground(UxTokens.field(activity));
        e.setPadding(dp(12), dp(10), dp(12), dp(10));
        return e;
    }

    private LinearLayout labeled(String label, EditText edit) {
        LinearLayout wrap = new LinearLayout(activity);
        wrap.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(activity);
        t.setText(label);
        t.setTextSize(UxTokens.FS_SMALL);
        t.setTextColor(UxTokens.MUTED);
        wrap.addView(t, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(6);
        wrap.addView(edit, lp);
        return wrap;
    }

    private void showInputDialog(String title, View content, final Runnable onOk) {
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(UxTokens.cardBg(activity));
        card.setPadding(dp(UxTokens.CARD_PAD), dp(UxTokens.CARD_PAD),
                dp(UxTokens.CARD_PAD), dp(UxTokens.CARD_PAD));
        TextView h = new TextView(activity);
        h.setText(title);
        h.setTextSize(UxTokens.FS_H2);
        h.setTypeface(UxTokens.titleFace());
        h.setTextColor(UxTokens.INK);
        card.addView(h);
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(-1, -2);
        cp.topMargin = dp(14);
        card.addView(content, cp);

        LinearLine row = new LinearLine();
        row.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(-1, -2);
        rp.topMargin = dp(16);
        card.addView(row, rp);
        row.add(pill("取消", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                inputDialog.dismiss();
            }
        }), new LinearLayout.LayoutParams(dp(64), dp(34)));
        TextView ok = pill("确定", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                inputDialog.dismiss();
                onOk.run();
            }
        });
        LinearLayout.LayoutParams okLp = new LinearLayout.LayoutParams(dp(64), dp(34));
        okLp.leftMargin = dp(8);
        row.add(ok, okLp);

        inputDialog = new Dialog(activity);
        inputDialog.setContentView(card);
        inputDialog.setCanceledOnTouchOutside(true);
        inputDialog.show();
        // Default dialog width is wrap_content, which squeezes the multi-line .ovpn body into
        // one or two words per line. Pin it to most of the screen instead.
        Window win = inputDialog.getWindow();
        if (win != null) {
            int w = (int) (activity.getResources().getDisplayMetrics().widthPixels * 0.92f);
            win.setLayout(w, ViewGroup.LayoutParams.WRAP_CONTENT);
        }
    }

    private Dialog inputDialog;

    private int resDrawable(String name) {
        return activity.getResources().getIdentifier(name, "drawable", activity.getPackageName());
    }

    private int dp(float v) {
        return UxTokens.dp(activity, v);
    }
}
