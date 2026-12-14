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
    private TextView trafficView;
    private TextView logView;
    private TextView connectButton;
    private TextView prepareButton;
    private TextView subtitleView;
    private LinearLayout historyList;
    private ScrollView logScroll;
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
        body.setPadding(dp(UxTokens.PAGE_PAD), dp(14), dp(UxTokens.PAGE_PAD), dp(36));
        scroll.addView(body, new ViewGroup.LayoutParams(-1, -2));

        // ---- header -------------------------------------------------------
        LinearLayout head = new LinearLayout(activity);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setPadding(0, dp(18), 0, dp(4));
        body.addView(head, new LinearLayout.LayoutParams(-1, -2));

        // 返回按钮：与工具页/设置页一致，回「更多」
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
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(dp(40), dp(40));
        blp.rightMargin = dp(10);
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
            icon.setColorFilter(UxTokens.INK);
        }
        head.addView(icon, new LinearLayout.LayoutParams(dp(26), dp(26)));

        subtitleView = new TextView(activity);
        subtitleView.setText("代理手机所有 App 流量 · 需要系统 VPN 授权");
        subtitleView.setTextSize(UxTokens.FS_SMALL);
        subtitleView.setTextColor(UxTokens.MUTED);
        subtitleView.setPadding(0, dp(5), 0, 0);
        body.addView(subtitleView);

        // ---- status card --------------------------------------------------
        LinearLayout status = new LinearLayout(activity);
        status.setOrientation(LinearLayout.VERTICAL);
        UxTokens.applyCard(status);
        status.setPadding(dp(UxTokens.CARD_PAD), dp(UxTokens.CARD_PAD),
                dp(UxTokens.CARD_PAD), dp(UxTokens.CARD_PAD));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(-1, -2);
        slp.topMargin = dp(18);
        body.addView(status, slp);

        LinearLine top = new LinearLine();
        stateDot = new TextView(activity);
        stateDot.setBackground(UxTokens.dot(activity, UxTokens.MUTED));
        top.add(stateDot, new LinearLayout.LayoutParams(dp(8), dp(8)));
        stateLabel = new TextView(activity);
        stateLabel.setText("未连接");
        stateLabel.setTextSize(UxTokens.FS_H2);
        stateLabel.setTypeface(UxTokens.titleFace());
        stateLabel.setTextColor(UxTokens.INK);
        stateLabel.setPadding(dp(10), 0, 0, 0);
        top.add(stateLabel, new LinearLayout.LayoutParams(-2, -2));
        status.addView(top, new LinearLayout.LayoutParams(-1, -2));

        stateMessage = new TextView(activity);
        stateMessage.setText("导入 .ovpn 配置后点击连接");
        stateMessage.setTextSize(UxTokens.FS_BODY);
        stateMessage.setTextColor(UxTokens.MUTED);
        stateMessage.setPadding(0, dp(8), 0, 0);
        status.addView(stateMessage, new LinearLayout.LayoutParams(-1, -2));

        trafficView = new TextView(activity);
        trafficView.setText("↑ 0 B   ↓ 0 B");
        trafficView.setTextSize(UxTokens.FS_SMALL);
        trafficView.setTextColor(UxTokens.MUTED);
        UxTokens.tabular(trafficView);
        trafficView.setPadding(0, dp(8), 0, 0);
        status.addView(trafficView, new LinearLayout.LayoutParams(-1, -2));

        // ---- actions ------------------------------------------------------
        LinearLine actions = new LinearLine();
        actions.setPadding(0, dp(14), 0, 0);
        connectButton = pill("连接", true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                onConnectClick();
            }
        });
        actions.add(connectButton, new LinearLayout.LayoutParams(0, dp(40), 1f));

        prepareButton = pill("系统授权", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                askVpnPermission();
            }
        });
        LinearLayout.LayoutParams pbp = new LinearLayout.LayoutParams(0, dp(40), 1f);
        pbp.leftMargin = dp(8);
        actions.add(prepareButton, pbp);
        body.addView(actions, new LinearLayout.LayoutParams(-1, -2));

        // ---- profiles -----------------------------------------------------
        body.addView(sectionLabel("配置"));
        profileList = new LinearLayout(activity);
        profileList.setOrientation(LinearLayout.VERTICAL);
        body.addView(profileList, new LinearLayout.LayoutParams(-1, -2));

        LinearLine importRow = new LinearLine();
        importRow.setPadding(0, dp(10), 0, 0);
        TextView paste = pill("粘贴导入", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showPasteImport();
            }
        });
        importRow.add(paste, new LinearLayout.LayoutParams(0, dp(38), 1f));
        TextView fromFile = pill("文件导入", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showFileImport();
            }
        });
        LinearLayout.LayoutParams fbp = new LinearLayout.LayoutParams(0, dp(38), 1f);
        fbp.leftMargin = dp(8);
        importRow.add(fromFile, fbp);
        body.addView(importRow, new LinearLayout.LayoutParams(-1, -2));

        // ---- engine log ---------------------------------------------------
        body.addView(sectionLabel("引擎日志"));
        logScroll = new ScrollView(activity);
        logScroll.setBackgroundColor(UxTokens.SURFACE_2);
        logScroll.setBackground(UxTokens.solid(activity, UxTokens.SURFACE_2,
                UxTokens.RADIUS_CTL));
        logView = new TextView(activity);
        logView.setTextSize(UxTokens.FS_SMALL);
        logView.setTextColor(UxTokens.INK_2);
        logView.setPadding(dp(12), dp(10), dp(12), dp(10));
        logView.setLineSpacing(dp(2), 1.0f);
        logView.setText("尚无日志");
        // Must be FrameLayout.LayoutParams (ScrollView is a FrameLayout): a bare
        // ViewGroup.LayoutParams(-1,-2) gets measured against the viewport and the log body is
        // squashed to the box height, so long logs can be neither seen nor scrolled.
        logScroll.addView(logView, new FrameLayout.LayoutParams(-1, -2));
        logScroll.setClipToPadding(false);
        logScroll.setPadding(0, dp(6), 0, dp(6));
        // The page is itself inside a ScrollView: without this the outer one steals vertical
        // drags and the log box cannot be scrolled at all. Only intercept while it overflows.
        logScroll.setOnTouchListener(new View.OnTouchListener() {
            private final float[] lastY = {0f};

            @Override
            public boolean onTouch(View v, MotionEvent event) {
                // A gesture starting inside the log box belongs to the log box first, otherwise the
                // outer page ScrollView eats it and the log can never scroll. Once the log hits an
                // edge the outer page takes over again, so the page stays reachable.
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
        body.addView(logScroll, new LinearLayout.LayoutParams(-1, dp(190)));

        TextView clear = pill("清空日志", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxVpnState.clearLogs(activity);
                refreshState();
            }
        });
        LinearLayout logTools = new LinearLayout(activity);
        logTools.setOrientation(LinearLayout.HORIZONTAL);
        logTools.setGravity(Gravity.END);
        LinearLayout.LayoutParams ltlp = new LinearLayout.LayoutParams(-1, -2);
        ltlp.topMargin = dp(10);
        body.addView(logTools, ltlp);
        logTools.addView(clear, new LinearLayout.LayoutParams(-2, dp(34)));

        // ---- traffic history ----------------------------------------------
        body.addView(sectionLabel("历史流量"));
        historyList = new LinearLayout(activity);
        historyList.setOrientation(LinearLayout.VERTICAL);
        UxTokens.applyCard(historyList);
        historyList.setPadding(dp(14), dp(12), dp(14), dp(12));
        body.addView(historyList, new LinearLayout.LayoutParams(-1, -2));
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
                label = "已连接 · 全局代理";
            } else if (UxVpnState.ERROR.equals(state)) {
                dotColor = UxTokens.DANGER;
                label = "连接失败";
            }
            subtitleView.setText(authorized
                    ? "代理手机所有 App 流量"
                    : "代理手机所有 App 流量 · 需要系统 VPN 授权");
            stateDot.setBackground(UxTokens.dot(activity, dotColor));
            stateLabel.setText(label);
            renderHistory();
            stateMessage.setText(profiles.isEmpty()
                    ? "导入 .ovpn 配置后点击连接"
                    : (profile.isEmpty() ? "" : profile + " · ") + message);
            trafficView.setText(traffic);
            // Live counters only make sense during a session; the history card keeps the past,
            // so a paused tunnel must not leave stale numbers on screen.
            trafficView.setVisibility(
                    UxVpnState.ON.equals(state) || UxVpnState.CONNECTING.equals(state)
                            ? View.VISIBLE : View.GONE);

            boolean connected = UxVpnState.ON.equals(state)
                    || UxVpnState.CONNECTING.equals(state);
            connectButton.setText(connected ? "断开" : "连接");
            prepareButton.setVisibility(authorized ? View.GONE : View.VISIBLE);
            prepareButton.setText(authorized ? "已授权" : "系统授权");

            if (logText == null || logText.isEmpty()) {
                logView.setText("尚无日志");
            } else {
                logView.setText(logText);
            }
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
            LinearLayout empty = new LinearLayout(activity);
            empty.setOrientation(LinearLayout.VERTICAL);
            empty.setGravity(Gravity.CENTER_HORIZONTAL);
            empty.setBackground(UxTokens.solid(activity, UxTokens.SURFACE, UxTokens.RADIUS_CARD));
            empty.setPadding(dp(16), dp(24), dp(16), dp(24));

            TextView emptyTitle = new TextView(activity);
            emptyTitle.setText("还没有配置");
            emptyTitle.setTextSize(UxTokens.FS_BODY);
            emptyTitle.setTypeface(UxTokens.titleFace());
            emptyTitle.setTextColor(UxTokens.INK);
            empty.addView(emptyTitle, new LinearLayout.LayoutParams(-2, -2));

            TextView emptyHint = new TextView(activity);
            emptyHint.setText("用下方按钮导入 .ovpn 文件");
            emptyHint.setTextSize(UxTokens.FS_SMALL);
            emptyHint.setTextColor(UxTokens.MUTED);
            emptyHint.setPadding(0, dp(6), 0, 0);
            empty.addView(emptyHint, new LinearLayout.LayoutParams(-2, -2));

            profileList.addView(empty, new LinearLayout.LayoutParams(-1, -2));
            return;
        }
        for (final UxVpnProfileStore.Profile p : profiles) {
            final boolean isActive = p.name.equals(activeName);
            final String activeTarget = p.name;

            // Two lines: name + actions on top, server summary on its own full-width line,
            // so the summary is never squeezed into a vertical sliver.
            LinearLayout card = new LinearLayout(activity);
            card.setOrientation(LinearLayout.VERTICAL);
            UxTokens.applyCard(card);
            card.setPadding(dp(14), dp(12), dp(12), dp(12));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.bottomMargin = dp(8);
            profileList.addView(card, lp);

            LinearLayout top = new LinearLayout(activity);
            top.setOrientation(LinearLayout.HORIZONTAL);
            top.setGravity(Gravity.CENTER_VERTICAL);
            card.addView(top, new LinearLayout.LayoutParams(-1, -2));

            TextView name = new TextView(activity);
            name.setText(p.name);
            name.setTextSize(UxTokens.FS_H2);
            name.setTypeface(UxTokens.titleFace());
            name.setTextColor(UxTokens.INK);
            name.setSingleLine(true);
            name.setEllipsize(TextUtils.TruncateAt.END);
            top.addView(name, new LinearLayout.LayoutParams(0, -2, 1f));

            if (isActive) {
                TextView badge = new TextView(activity);
                badge.setText("当前");
                badge.setTextSize(UxTokens.FS_SMALL);
                badge.setTextColor(UxTokens.INK);
                badge.setGravity(Gravity.CENTER);
                badge.setBackground(UxTokens.solid(activity, UxTokens.SURFACE_2,
                        UxTokens.RADIUS_PILL));
                badge.setPadding(dp(10), 0, dp(10), 0);
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(-2, dp(26));
                blp.leftMargin = dp(6);
                top.addView(badge, blp);
            } else {
                TextView pick = pill("选择", false, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        UxVpnProfileStore.setActive(activity, activeTarget);
                        refreshState();
                    }
                });
                LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(dp(54), dp(26));
                plp.leftMargin = dp(6);
                top.addView(pick, plp);
            }

            TextView edit = textAction("编辑", UxTokens.MUTED, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    UxOvpnEditor.open(activity, activeTarget, new Runnable() {
                        @Override
                        public void run() {
                            refreshState();
                        }
                    });
                }
            });
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(-2, dp(26));
            elp.leftMargin = dp(2);
            top.addView(edit, elp);

            TextView del = textAction("删除", UxTokens.MUTED, new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    UxDialog.Opts opts = new UxDialog.Opts();
                    opts.positive = "删除";
                    opts.negative = "取消";
                    opts.onPositive = new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface d, int which) {
                            UxVpnProfileStore.remove(activity, activeTarget);
                            if (UxVpnProfileStore.all(activity).isEmpty()) {
                                UxVpnState.set(activity, UxVpnState.OFF,
                                        "导入 .ovpn 配置后点击连接", "");
                            }
                            refreshState();
                        }
                    };
                    UxDialog.message(activity, "删除配置", "删除「" + activeTarget + "」？",
                            opts);
                }
            });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(-2, dp(26));
            dlp.leftMargin = dp(2);
            top.addView(del, dlp);

            UxOvpnConfig cfg = UxOvpnConfig.parse(p.config);
            TextView desc = new TextView(activity);
            desc.setText(cfg.serverSummary());
            desc.setTextSize(UxTokens.FS_SMALL);
            desc.setTextColor(UxTokens.MUTED);
            desc.setPadding(0, dp(4), 0, 0);
            desc.setSingleLine(true);
            desc.setEllipsize(TextUtils.TruncateAt.END);
            card.addView(desc, new LinearLayout.LayoutParams(-1, -2));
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
