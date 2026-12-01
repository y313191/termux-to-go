package com.termux.app.ux;

import android.app.AlertDialog;
import android.content.Context;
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

import java.util.ArrayList;
import java.util.List;

/**
 * UI of the auto clicker tool: it launches the floating controller and manages the saved configs.
 *
 * <p>The heavy lifting (gesture injection, recording, playback) lives in {@link UxClickService};
 * the floating surface lives in {@link UxClickOverlay}. This panel is the entry point: it checks the
 * permissions, shows a "start" button and lists the stored configs for renaming or deleting.
 */
public class UxAutoClickerPanel implements UxClickService.Ui {

    private final UxShellActivity act;
    private final Runnable onBack;
    private ScrollView scroll;
    private LinearLayout content;
    private LinearLayout listBox;
    private TextView statusDot;
    private TextView statusText;
    private TextView enableBtn;
    private TextView overlayDot;
    private TextView overlayText;
    private TextView startBtn;
    private TextView stopBtn;
    private TextView overlayState;
    /** Small dot next to the controller state text, tinted by what the overlay is doing. */
    private TextView ctlDot;

    private final List<UxClickStore.Script> scripts = new ArrayList<UxClickStore.Script>();

    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int accent;

    private final Runnable ticker = new Runnable() {
        @Override
        public void run() {
            refreshState();
            if (scroll != null) {
                scroll.postDelayed(this, 1000);
            }
        }
    };

    public UxAutoClickerPanel(UxShellActivity activity, Runnable back) {
        this.act = activity;
        this.onBack = back;
        build();
    }

    public View getView() {
        return scroll;
    }

    public void onShow() {
        UxClickService.bindUi(this);
        reload();
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
            scroll.postDelayed(ticker, 1200);
        }
    }

    public void onHide() {
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
        }
        UxClickService.bindUi(null);
    }

    public boolean onBackPressed() {
        stopWatching();
        return false;
    }

    private void stopWatching() {
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
        }
        UxClickService.bindUi(null);
    }

    // ------------------------------------------------------------------ build

    private void build() {
        resolveTheme();

        scroll = new ScrollView(act);
        scroll.setBackgroundColor(pageBg);
        scroll.setFillViewport(true);
        scroll.setTag("ux_clicker_panel");

        content = new LinearLayout(act);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16), 0, dp(16), dp(30));
        scroll.addView(content, new ViewGroup.LayoutParams(-1, -2));

        // header: the back icon sits to the left of the title, matching the supplied glyph.
        LinearLayout head = new LinearLayout(act);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(4), dp(14), dp(4), dp(4));

        LinearLayout titleRow = new LinearLayout(act);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);

        ImageView back = new ImageView(act);
        back.setContentDescription("返回");
        int iconId = act.getResources().getIdentifier("ux_ic_back_circle", "drawable", act.getPackageName());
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
        title.setText("自动点击器");
        title.setTextSize(24f);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        title.setTextColor(textMain);
        title.setPadding(dp(8), 0, 0, 0);
        titleRow.addView(title, new LinearLayout.LayoutParams(-2, -2));
        head.addView(titleRow);

        content.addView(head);

        content.addView(sectionLabel("权限"));
        content.addView(buildStatusCard());

        LinearLayout controllerCard = buildStartBlock();
        LinearLayout.LayoutParams ctlLp = new LinearLayout.LayoutParams(-1, -2);
        ctlLp.topMargin = dp(12);
        content.addView(controllerCard, ctlLp);

        content.addView(sectionLabel("我的配置"));
        listBox = new LinearLayout(act);
        listBox.setOrientation(LinearLayout.VERTICAL);
        listBox.setTag("ux_clicker_list");
        content.addView(listBox, new LinearLayout.LayoutParams(-1, -2));
    }

    private LinearLayout buildStatusCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(14), dp(12));

        // row 1: accessibility
        LinearLayout row1 = new LinearLayout(act);
        row1.setOrientation(LinearLayout.HORIZONTAL);
        row1.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(row1);

        statusDot = new TextView(act);
        statusDot.setText("●");
        statusDot.setTextSize(13f);
        row1.addView(statusDot);

        LinearLayout mid1 = new LinearLayout(act);
        mid1.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mid1Lp = new LinearLayout.LayoutParams(0, -2, 1f);
        mid1Lp.leftMargin = dp(8);
        row1.addView(mid1, mid1Lp);

        statusText = new TextView(act);
        statusText.setTextSize(14f);
        statusText.setTextColor(textMain);
        mid1.addView(statusText);

        enableBtn = pill("去开启", accent, Color.WHITE);
        enableBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxClickService.openSettings(act);
            }
        });
        row1.addView(enableBtn);

        // row 2: overlay permission
        LinearLayout row2 = new LinearLayout(act);
        row2.setOrientation(LinearLayout.HORIZONTAL);
        row2.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams row2Lp = new LinearLayout.LayoutParams(-1, -2);
        row2Lp.topMargin = dp(12);
        card.addView(row2, row2Lp);

        overlayDot = new TextView(act);
        overlayDot.setText("●");
        overlayDot.setTextSize(13f);
        row2.addView(overlayDot);

        LinearLayout mid2 = new LinearLayout(act);
        mid2.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mid2Lp = new LinearLayout.LayoutParams(0, -2, 1f);
        mid2Lp.leftMargin = dp(8);
        row2.addView(mid2, mid2Lp);

        overlayText = new TextView(act);
        overlayText.setTextSize(14f);
        overlayText.setTextColor(textMain);
        mid2.addView(overlayText);

        TextView overlayBtn = pill("去开启", textDim, textMain);
        overlayBtn.setTag("ux_click_overlay_btn");
        overlayBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxClickOverlay.openOverlaySettings(act);
            }
        });
        row2.addView(overlayBtn);
        return card;
    }

    /**
     * The floating controller card. The mode switch ended up in the edge menu, so this card no
     * longer mirrors the two modes: it launches the controller, says what it is doing, and
     * offers the one thing the menu cannot (a stop button that is there even when the overlay is
     * gone).
     */
    private LinearLayout buildStartBlock() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 18, stroke));
        card.setPadding(dp(14), dp(14), dp(14), dp(12));
        card.setTag("ux_clicker_controller_card");

        // ---- top row: four-square badge, title + state, launch pill
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(row);

        row.addView(controllerBadge(), new LinearLayout.LayoutParams(dp(44), dp(44)));

        LinearLayout mid = new LinearLayout(act);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        midLp.leftMargin = dp(12);
        midLp.rightMargin = dp(10);
        row.addView(mid, midLp);

        TextView title = new TextView(act);
        title.setText("悬浮控制器");
        title.setTextSize(15.5f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        title.setTextColor(textMain);
        title.setSingleLine(true);
        mid.addView(title);

        LinearLayout stateRow = new LinearLayout(act);
        stateRow.setOrientation(LinearLayout.HORIZONTAL);
        stateRow.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams stateLp = new LinearLayout.LayoutParams(-1, -2);
        stateLp.topMargin = dp(3);
        mid.addView(stateRow, stateLp);

        ctlDot = new TextView(act);
        ctlDot.setText("●");
        ctlDot.setTextSize(9f);
        stateRow.addView(ctlDot);

        overlayState = new TextView(act);
        overlayState.setTextSize(12f);
        // It now also carries the active mode, so keep it on one line and let it ellipsize
        // instead of pushing the pill out of the card.
        overlayState.setSingleLine(true);
        overlayState.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams osLp = new LinearLayout.LayoutParams(-2, -2);
        osLp.leftMargin = dp(6);
        stateRow.addView(overlayState, osLp);

        startBtn = pill("启动", accent, Color.WHITE);
        startBtn.setTextSize(13f);
        startBtn.setPadding(dp(16), dp(8), dp(16), dp(8));
        startBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                toggleOverlay();
            }
        });
        row.addView(startBtn);

        // ---- stop: full width, only while a run is going. It stays reachable even when the
        // overlay is gone or its menu cannot be tapped, so a loop can always be stopped here.
        stopBtn = new TextView(act);
        stopBtn.setText("停止当前任务");
        stopBtn.setTextSize(13f);
        stopBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        stopBtn.setTextColor(0xFFE5484D);
        stopBtn.setGravity(Gravity.CENTER);
        stopBtn.setBackground(round(withAlpha(0xFFE5484D, 0x14), 12,
                withAlpha(0xFFE5484D, 0x4D)));
        stopBtn.setPadding(0, dp(9), 0, dp(9));
        stopBtn.setVisibility(View.GONE);
        stopBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxClickService svc = UxClickService.get();
                if (svc != null) {
                    svc.stopRun();
                }
                refreshState();
            }
        });
        LinearLayout.LayoutParams stopLp = new LinearLayout.LayoutParams(-1, -2);
        stopLp.topMargin = dp(12);
        card.addView(stopBtn, stopLp);

        // ---- footer: the two gestures worth knowing, plus the walkthrough
        View line = new View(act);
        line.setBackgroundColor(withAlpha(textDim, 0x24));
        LinearLayout.LayoutParams lineLp = new LinearLayout.LayoutParams(-1, Math.max(1, dp(1)));
        lineLp.topMargin = dp(12);
        card.addView(line, lineLp);

        LinearLayout foot = new LinearLayout(act);
        foot.setOrientation(LinearLayout.HORIZONTAL);
        foot.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams footLp = new LinearLayout.LayoutParams(-1, -2);
        footLp.topMargin = dp(9);
        card.addView(foot, footLp);

        TextView hint = new TextView(act);
        hint.setText("长按拖动 · 点按展开菜单");
        hint.setTextSize(11.5f);
        hint.setTextColor(textDim);
        hint.setSingleLine(true);
        foot.addView(hint, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView guide = new TextView(act);
        guide.setText("使用说明");
        guide.setTextSize(11.5f);
        guide.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        guide.setTextColor(accent);
        guide.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        guide.setPadding(dp(8), dp(4), 0, dp(4));
        guide.setContentDescription("打开使用说明");
        guide.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showGuide();
            }
        });
        foot.addView(guide);
        return card;
    }

    /**
     * A miniature copy of the four-square floating button. It ties the card to the thing the
     * user has to look for on screen, which a generic gear or switch icon never did.
     */
    private LinearLayout controllerBadge() {
        LinearLayout badge = new LinearLayout(act);
        badge.setOrientation(LinearLayout.VERTICAL);
        badge.setGravity(Gravity.CENTER);
        badge.setContentDescription("悬浮控制器的四宫格按钮");

        GradientDrawable bg = new GradientDrawable();
        bg.setColor(withAlpha(accent, 0x24));
        bg.setCornerRadius(dp(14));
        bg.setStroke(Math.max(1, dp(1)), withAlpha(accent, 0x38));
        badge.setBackground(bg);

        int tile = dp(10);
        int gap = dp(4);
        int[] colors = new int[]{0xFFF5B93A, accent, 0x8098A2B3, accent};
        for (int r = 0; r < 2; r++) {
            LinearLayout lineRow = new LinearLayout(act);
            lineRow.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams lineLp = new LinearLayout.LayoutParams(-2, -2);
            if (r == 1) {
                lineLp.topMargin = gap;
            }
            badge.addView(lineRow, lineLp);
            for (int c = 0; c < 2; c++) {
                View cell = new View(act);
                cell.setBackground(round(colors[r * 2 + c], 2.5f, 0));
                LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(tile, tile);
                if (c == 1) {
                    cellLp.leftMargin = gap;
                }
                lineRow.addView(cell, cellLp);
            }
        }
        return badge;
    }

    // ------------------------------------------------------------------ actions

    private void toggleOverlay() {
        UxClickService svc = UxClickService.get();
        if (!UxClickService.isEnabled(act) || svc == null) {
            new AlertDialog.Builder(act)
                    .setTitle("先开启无障碍服务")
                    .setMessage("自动点击需要「无障碍」权限来模拟触摸。\n\n"
                            + "去设置里找到「已下载的服务 / 已安装的应用 → Termux」并打开，"
                            + "再回到这里就能使用了。")
                    .setPositiveButton("去设置", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface d, int w) {
                            UxClickService.openSettings(act);
                        }
                    })
                    .setNegativeButton("取消", null)
                    .show();
            return;
        }
        if (svc.isOverlayVisible()) {
            svc.hideOverlay();
            refreshState();
            return;
        }
        if (!UxClickOverlay.canDrawOverlays(act)) {
            new AlertDialog.Builder(act)
                    .setTitle("需要悬浮窗权限")
                    .setMessage("悬浮按钮和菜单需要「显示在其他应用上层」权限。\n\n"
                            + "在系统设置里允许 Termux 显示在其他应用上层，然后回到这里点「启动」。")
                    .setPositiveButton("去设置", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface d, int w) {
                            UxClickOverlay.openOverlaySettings(act);
                        }
                    })
                    .setNegativeButton("取消", null)
                    .show();
            return;
        }
        if (!svc.showOverlay()) {
            String why = svc.getOverlayError();
            new AlertDialog.Builder(act)
                    .setTitle("悬浮层无法显示")
                    .setMessage("原因：" + (why == null ? "未知错误" : why)
                            + "\n\n如果确实是权限问题，请在系统设置里允许 Termux"
                            + "「显示在其他应用上层」，然后再试一次。")
                    .setPositiveButton("知道了", null)
                    .show();
            return;
        }
        refreshState();
    }

    /** A short walkthrough of the floating controller, which now hosts the whole workflow. */
    private void showGuide() {
        new AlertDialog.Builder(act)
                .setTitle("悬浮控制器怎么用")
                .setMessage("1. 点「启动」，屏幕边缘会出现一个四宫格圆角按钮。\n"
                        + "2. 长按可把它拖到任何位置，松手后自动贴边。\n"
                        + "3. 点一下展开菜单：切「单点 / 多点」、调间隔与循环、开始或停止。\n\n"
                        + "单点模式：屏幕上有个蓝色圆圈，把它拖到要点的位置，"
                        + "回菜单点「开始」就会按间隔一直点。\n\n"
                        + "多点模式：在菜单里点「录制新配置」，按提示把一串操作做一遍，"
                        + "再回到「我的配置」里回放。录制时点一下是点击，按住划一下是滑动，"
                        + "滑动的方向和时长都会按你的手势回放。\n\n"
                        + "要按控件录制（页面加载慢、按钮会挪位、可能被弹窗遮住），"
                        + "用工具页的「智能录制」，两者互不影响。\n\n"
                        + "菜单里的「点击标记」可以收起蓝色圆圈，不需要时眼不见为净。")
                .setPositiveButton("知道了", null)
                .show();
    }

    /** Scroll the config list into view. */
    private void scrollToList() {
        if (scroll == null || listBox == null) {
            return;
        }
        scroll.post(new Runnable() {
            @Override
            public void run() {
                scroll.smoothScrollTo(0, Math.max(0, listBox.getTop() - dp(8)));
            }
        });
    }

    private void playScript(final UxClickStore.Script s, final int loops) {
        UxClickService svc = UxClickService.get();
        if (!UxClickService.isEnabled(act) || svc == null) {
            toggleOverlay();
            return;
        }
        // The floating controller holds the stop button, so bring it up before playing: a script
        // that runs without it could not be stopped from the screen.
        if (!svc.isOverlayVisible() && !svc.showOverlay()) {
            new AlertDialog.Builder(act)
                    .setTitle("悬浮层无法显示")
                    .setMessage("原因：" + (svc.getOverlayError() == null ? "未知错误" : svc.getOverlayError())
                            + "\n\n先允许 Termux「显示在其他应用上层」，再运行配置。")
                    .setPositiveButton("知道了", null)
                    .show();
            return;
        }
        svc.play(s, loops);
        refreshState();
    }

    private void scriptMenu(final UxClickStore.Script s) {
        final String[] items = new String[]{"运行一次", "无限循环", "重命名", "删除"};
        new AlertDialog.Builder(act)
                .setTitle(s.name)
                .setItems(items, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) {
                            playScript(s, 1);
                        } else if (which == 1) {
                            playScript(s, 0);
                        } else if (which == 2) {
                            renameScript(s);
                        } else {
                            confirmDelete(s);
                        }
                    }
                })
                .show();
    }

    private void renameScript(final UxClickStore.Script s) {
        final EditText et = new EditText(act);
        et.setText(s.name);
        et.setSelection(s.name.length());
        et.setInputType(InputType.TYPE_CLASS_TEXT);
        et.setSingleLine(true);
        new AlertDialog.Builder(act)
                .setTitle("重命名配置")
                .setView(et)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String name = et.getText().toString().trim();
                        if (name.length() == 0) {
                            return;
                        }
                        UxClickStore.rename(act, s.id, name);
                        reload();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmDelete(final UxClickStore.Script s) {
        new AlertDialog.Builder(act)
                .setTitle("删除配置")
                .setMessage("删除「" + s.name + "」？点位记录会一起丢掉。")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        UxClickStore.remove(act, s.id);
                        reload();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    // ------------------------------------------------------------------ render

    public void reload() {
        scripts.clear();
        scripts.addAll(UxClickStore.load(act));
        if (listBox == null) {
            return;
        }
        listBox.removeAllViews();
        if (scripts.isEmpty()) {
            TextView empty = new TextView(act);
            empty.setText("还没有配置。启动悬浮控制器后在菜单里点「录制新配置」。");
            empty.setTextSize(12.5f);
            empty.setTextColor(textDim);
            empty.setGravity(Gravity.CENTER);
            empty.setBackground(round(cardBg, 16, stroke));
            empty.setPadding(dp(14), dp(20), dp(14), dp(20));
            LinearLayout.LayoutParams emptyLp = new LinearLayout.LayoutParams(-1, -2);
            emptyLp.topMargin = dp(8);
            empty.setLayoutParams(emptyLp);
            listBox.addView(empty);
        } else {
            for (int i = 0; i < scripts.size(); i++) {
                listBox.addView(scriptCard(scripts.get(i), i == scripts.size() - 1));
            }
        }
        refreshState();
    }

    private View scriptCard(final UxClickStore.Script s, boolean last) {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(10), dp(12));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = last ? 0 : dp(8);
        card.setLayoutParams(lp);

        LinearLayout top = new LinearLayout(act);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(top);

        LinearLayout mid = new LinearLayout(act);
        mid.setOrientation(LinearLayout.VERTICAL);
        top.addView(mid, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView name = new TextView(act);
        name.setText(s.name);
        name.setTextSize(14.5f);
        name.setTextColor(textMain);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        mid.addView(name);

        TextView meta = new TextView(act);
        int swipes = s.swipes();
        meta.setText(s.points.size() + " 步" + (swipes > 0 ? "（含 " + swipes + " 滑动）" : "")
                + " · 每轮约 " + seconds(s.duration()));
        meta.setTextSize(11.5f);
        meta.setTextColor(textDim);
        meta.setPadding(0, dp(2), 0, 0);
        mid.addView(meta);

        LinearLayout btns = new LinearLayout(act);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        btns.setGravity(Gravity.CENTER_VERTICAL);
        btns.setPadding(dp(8), 0, 0, 0);
        top.addView(btns);

        TextView once = pill("▶ 一次", withAlpha(accent, 0x22), accent);
        once.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                playScript(s, 1);
            }
        });
        btns.addView(once);

        TextView loop = pill("∞ 循环", accent, Color.WHITE);
        LinearLayout.LayoutParams loopLp = new LinearLayout.LayoutParams(-2, -2);
        loopLp.leftMargin = dp(6);
        loop.setLayoutParams(loopLp);
        loop.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                playScript(s, 0);
            }
        });
        btns.addView(loop);

        TextView more = pill("⋯", withAlpha(textDim, 0x1E), textDim);
        LinearLayout.LayoutParams moreLp = new LinearLayout.LayoutParams(-2, -2);
        moreLp.leftMargin = dp(6);
        more.setLayoutParams(moreLp);
        more.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                scriptMenu(s);
            }
        });
        btns.addView(more);
        return card;
    }

    private void refreshState() {
        boolean enabled = UxClickService.isEnabled(act);
        UxClickService svc = UxClickService.get();
        boolean ready = enabled && svc != null;

        if (statusDot != null) {
            statusDot.setTextColor(ready ? 0xFF2FA84F : 0xFFE03131);
        }
        if (statusText != null) {
            statusText.setText(ready ? "无障碍服务已开启"
                    : (enabled ? "无障碍服务未就绪" : "无障碍服务未开启"));
        }
        if (enableBtn != null) {
            enableBtn.setVisibility(ready ? View.GONE : View.VISIBLE);
        }

        boolean canDraw = UxClickOverlay.canDrawOverlays(act);
        if (overlayDot != null) {
            overlayDot.setTextColor(canDraw ? 0xFF2FA84F : 0xFFE03131);
        }
        if (overlayText != null) {
            overlayText.setText(canDraw ? "悬浮窗权限已开启" : "缺少悬浮窗权限");
        }
        View ovBtn = null;
        if (content != null) {
            ovBtn = content.findViewWithTag("ux_click_overlay_btn");
        }
        if (ovBtn != null) {
            ovBtn.setVisibility(canDraw ? View.GONE : View.VISIBLE);
        }

        // The controller card: the state line carries the mode, because the menu can switch it
        // without this page ever being open.
        boolean visible = svc != null && svc.isOverlayVisible();
        boolean running = svc != null && svc.isRunning();
        int mode = svc == null ? UxClickOverlay.MODE_SINGLE : svc.getMode();
        if (startBtn != null) {
            startBtn.setText(visible ? "关闭" : "启动");
            // A tinted fill instead of a fixed white alpha, so the "already running" state also
            // reads correctly on the light theme.
            startBtn.setBackground(round(visible ? withAlpha(textMain, 0x14) : accent, 14, 0));
            startBtn.setTextColor(visible ? textMain : Color.WHITE);
        }
        // The stop button appears whenever something is actually running, so the user always has
        // one guaranteed way to stop the clicker from this page.
        if (stopBtn != null) {
            stopBtn.setVisibility(running ? View.VISIBLE : View.GONE);
        }
        if (overlayState != null) {
            if (!visible) {
                overlayState.setText("未启动");
            } else if (running) {
                overlayState.setText(mode == UxClickOverlay.MODE_SINGLE
                        ? "运行中 · 单点模式" : "运行中 · 多点模式");
            } else {
                overlayState.setText("已启动 · 待命");
            }
            overlayState.setTextColor(running ? 0xFF2FA84F : textDim);
        }
        if (ctlDot != null) {
            ctlDot.setTextColor(running ? 0xFF2FA84F
                    : (visible ? accent : withAlpha(textDim, 0x59)));
        }
    }

    // ------------------------------------------------------------------ UxClickService.Ui

    @Override
    public void onScriptsChanged() {
        reload();
    }

    @Override
    public void onPlayStateChanged(boolean playing) {
        refreshState();
    }

    // ------------------------------------------------------------------ ui helpers

    private void resolveTheme() {
        boolean dark = (act.getResources().getConfiguration().uiMode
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
        t.setBackground(round(bgColor, 14, 0));
        t.setPadding(dp(10), dp(7), dp(10), dp(7));
        return t;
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

    private String seconds(int ms) {
        if (ms < 1000) {
            return ms + " 毫秒";
        }
        return String.format(java.util.Locale.US, "%.1f 秒", ms / 1000f);
    }

    private int dp(float v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }
}
