package com.termux.app.ux;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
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

/**
 * 「自动签到」面板：{@code ~/.signin} 的图形界面。
 *
 * <p>v33 只有命令行：改任务靠 vim、看结果靠 {@code cat state.json}、改时间靠 {@code bash setup.sh}。
 * 这个面板把常用动作搬到工具页 —— 看状态、跑一次、停用某个任务、改定时、看日志、新建并编辑脚本。
 *
 * <p>布局语言与 {@link UxAdSkipPanel} / {@link UxAutoClickerPanel} 一致：左上返回、24f 粗标题、
 * 圆角卡片、12f 小标题、12.5f 药丸按钮。
 *
 * <p>所有磁盘/进程操作走 {@link UxSigninStore} 并放到后台线程；界面只消费结果。
 */
public class UxSigninPanel {

    private static final long TICK_MS = 5000L;

    private final UxShellActivity act;
    private final Runnable onBack;

    private ScrollView scroll;
    private LinearLayout content;
    private LinearLayout taskBox;

    private TextView statusDot;
    private TextView statusText;
    private TextView statusSub;
    private TextView todayText;
    private TextView fixBtn;
    private TextView runAllBtn;
    private TextView logPreview;
    private TextView schedValue;
    private TextView emptyHint;
    private View newTaskCard;

    private UxSigninStore.Snap snap;
    private String taskSig = "";
    private volatile boolean probing;
    /** 每次点「运行」自增，晚到的回调就不会写进新对话框。 */
    private int runToken;

    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int accent;

    private static final int OK_COLOR = 0xFF2FA84F;
    private static final int FAIL_COLOR = 0xFFE03131;
    private static final int IDLE_COLOR = 0xFF9AA4B2;

    private final Runnable ticker = new Runnable() {
        @Override
        public void run() {
            refreshAsync();
            if (scroll != null) {
                scroll.postDelayed(this, TICK_MS);
            }
        }
    };

    public UxSigninPanel(UxShellActivity activity, Runnable back) {
        this.act = activity;
        this.onBack = back;
        build();
    }

    public View getView() {
        return scroll;
    }

    public void onShow() {
        refreshAsync();
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
            scroll.postDelayed(ticker, TICK_MS);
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

        scroll = new ScrollView(act);
        scroll.setBackgroundColor(pageBg);
        scroll.setFillViewport(true);
        scroll.setTag("ux_signin_panel");

        content = new LinearLayout(act);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16), 0, dp(16), dp(30));
        scroll.addView(content, new ViewGroup.LayoutParams(-1, -2));

        content.addView(buildHead());
        content.addView(buildStatusCard());

        content.addView(sectionLabel("任务"));
        taskBox = new LinearLayout(act);
        taskBox.setOrientation(LinearLayout.VERTICAL);
        taskBox.setTag("ux_signin_tasks");
        content.addView(taskBox, new LinearLayout.LayoutParams(-1, -2));
        content.addView(buildNewTaskCard());

        content.addView(sectionLabel("日志"));
        content.addView(buildLogCard());

        content.addView(sectionLabel("设置"));
        content.addView(buildScheduleCard());
    }

    private View buildHead() {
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
        title.setText("自动签到");
        title.setTextSize(24f);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        title.setTextColor(textMain);
        title.setPadding(dp(8), 0, 0, 0);
        titleRow.addView(title);
        head.addView(titleRow);

        TextView sub = new TextView(act);
        sub.setText("脚本按点自动跑 · 结果留在本机");
        sub.setTextSize(12.5f);
        sub.setTextColor(textDim);
        sub.setPadding(dp(34), dp(3), 0, 0);
        head.addView(sub);
        return head;
    }

    private View buildStatusCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(14), dp(12));

        LinearLayout top = new LinearLayout(act);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(top);

        statusDot = new TextView(act);
        statusDot.setText("●");
        statusDot.setTextSize(13f);
        statusDot.setTextColor(IDLE_COLOR);
        top.addView(statusDot);

        statusText = new TextView(act);
        statusText.setText("正在读取…");
        statusText.setTextSize(14f);
        statusText.setTextColor(textMain);
        LinearLayout.LayoutParams stLp = new LinearLayout.LayoutParams(0, -2, 1f);
        stLp.leftMargin = dp(8);
        top.addView(statusText, stLp);

        runAllBtn = pill("立即运行", accent, Color.WHITE);
        runAllBtn.setTag("ux_signin_run_all");
        runAllBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                runAll();
            }
        });
        top.addView(runAllBtn);

        statusSub = new TextView(act);
        statusSub.setText("—");
        statusSub.setTextSize(11.5f);
        statusSub.setTextColor(textDim);
        statusSub.setPadding(dp(18), dp(6), 0, 0);
        card.addView(statusSub);

        todayText = new TextView(act);
        todayText.setText("—");
        todayText.setTextSize(11.5f);
        todayText.setTextColor(textDim);
        todayText.setPadding(dp(18), dp(3), 0, 0);
        card.addView(todayText);

        fixBtn = pill("重启调度", withAlpha(FAIL_COLOR, 0x1E), FAIL_COLOR);
        fixBtn.setVisibility(View.GONE);
        fixBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                fixSchedule();
            }
        });
        LinearLayout.LayoutParams fixLp = new LinearLayout.LayoutParams(-2, -2);
        fixLp.leftMargin = dp(18);
        fixLp.topMargin = dp(8);
        card.addView(fixBtn, fixLp);
        return card;
    }

    private View buildNewTaskCard() {
        LinearLayout card = new LinearLayout(act);
        newTaskCard = card;
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER);
        card.setBackground(round(withAlpha(accent, 0x14), 14, withAlpha(accent, 0x40)));
        card.setPadding(dp(14), dp(11), dp(14), dp(11));
        card.setTag("ux_signin_new");
        card.setClickable(true);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(8);
        card.setLayoutParams(lp);
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                askNewTask();
            }
        });

        TextView t = new TextView(act);
        t.setText("＋ 新建任务");
        t.setTextSize(13f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(accent);
        card.addView(t);
        return card;
    }

    private View buildLogCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(14), dp(10));

        LinearLayout top = new LinearLayout(act);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(top);

        TextView name = new TextView(act);
        name.setText("今天");
        name.setTextSize(14f);
        name.setTextColor(textMain);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        top.addView(name, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView open = pill("查看全部", withAlpha(textDim, 0x1E), textDim);
        open.setTag("ux_signin_log");
        open.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showLog();
            }
        });
        top.addView(open);

        logPreview = new TextView(act);
        logPreview.setText("—");
        logPreview.setTextSize(10.5f);
        logPreview.setTextColor(textDim);
        logPreview.setTypeface(Typeface.MONOSPACE);
        logPreview.setLineSpacing(dp(1), 1f);
        logPreview.setPadding(0, dp(8), 0, 0);
        logPreview.setMaxLines(8);
        logPreview.setVerticalScrollBarEnabled(false);
        card.addView(logPreview);
        return card;
    }

    private View buildScheduleCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(13), dp(12), dp(13));
        card.setTag("ux_signin_sched");
        card.setClickable(true);
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (snap != null && !snap.installed) {
                    toast("先安装签到框架");
                    return;
                }
                showScheduleDialog();
            }
        });

        LinearLayout mid = new LinearLayout(act);
        mid.setOrientation(LinearLayout.VERTICAL);
        card.addView(mid, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView name = new TextView(act);
        name.setText("定时时间");
        name.setTextSize(14f);
        name.setTextColor(textMain);
        mid.addView(name);

        TextView sub = new TextView(act);
        sub.setText("改完立即写进 crontab，不用开终端");
        sub.setTextSize(11.5f);
        sub.setTextColor(textDim);
        sub.setPadding(0, dp(2), 0, 0);
        mid.addView(sub);

        schedValue = new TextView(act);
        schedValue.setText("—");
        schedValue.setTextSize(12.5f);
        schedValue.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        schedValue.setTextColor(accent);
        schedValue.setPadding(dp(8), 0, 0, 0);
        card.addView(schedValue);
        return card;
    }

    // ------------------------------------------------------------------ refresh

    private void refreshAsync() {
        if (probing) {
            return;
        }
        probing = true;
        new Thread(new Runnable() {
            @Override
            public void run() {
                final UxSigninStore.Snap s;
                try {
                    s = UxSigninStore.probe();
                } catch (Throwable e) {
                    probing = false;
                    return;
                }
                probing = false;
                act.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        apply(s);
                    }
                });
            }
        }, "ux-signin-probe").start();
    }

    private void apply(UxSigninStore.Snap s) {
        snap = s;
        if (scroll == null) {
            return;
        }
        if (!s.installed) {
            statusDot.setTextColor(FAIL_COLOR);
            statusText.setText("签到框架没装好");
            statusSub.setText("缺 ~/.signin/run.py 或 python3");
            todayText.setText("点下面的按钮可从 App 内置文件恢复");
            fixBtn.setVisibility(View.VISIBLE);
            fixBtn.setText("安装签到框架");
            fixBtn.setTag("ux_signin_install");
            runAllBtn.setVisibility(View.GONE);
            if (newTaskCard != null) {
                newTaskCard.setVisibility(View.GONE);
            }
            setTasksEmpty("框架装好后这里会列出任务");
            logPreview.setText("—");
            schedValue.setText("—");
            return;
        }
        if (newTaskCard != null) {
            newTaskCard.setVisibility(View.VISIBLE);
        }
        fixBtn.setTag("ux_signin_fix");
        fixBtn.setText("重启调度");
        runAllBtn.setVisibility(View.VISIBLE);

        String sched = UxSigninStore.describe(s.schedule);
        if (s.crond) {
            statusDot.setTextColor(OK_COLOR);
            statusText.setText("调度正常");
            fixBtn.setVisibility(View.GONE);
        } else {
            statusDot.setTextColor(FAIL_COLOR);
            statusText.setText("调度没在跑");
            fixBtn.setVisibility(View.VISIBLE);
        }
        statusSub.setText("定时 " + sched + " · 下次 " + UxSigninStore.describeNext(s.nextAt));
        todayText.setText("今日 " + s.okToday + " 成功 · " + s.failToday + " 失败 · 共 "
                + s.tasks.length + " 个任务"
                + (s.lastAt.isEmpty() ? " · 还没跑过" : " · 最近 " + shortTime(s.lastAt)));
        schedValue.setText(sched);

        rebuildTasks(s);
        logPreview.setText(previewLines(UxSigninStore.readTodayLog(), 8));
    }

    private void setTasksEmpty(String text) {
        taskSig = "!" + text;
        taskBox.removeAllViews();
        emptyHint = new TextView(act);
        emptyHint.setText(text);
        emptyHint.setTextSize(12f);
        emptyHint.setTextColor(textDim);
        emptyHint.setPadding(dp(4), dp(4), dp(4), dp(6));
        taskBox.addView(emptyHint);
    }

    /** 任务列表只在内容真变了才重建：每 5 秒无脑重建会让正在滚动的页面抖。 */
    private void rebuildTasks(UxSigninStore.Snap s) {
        StringBuilder sig = new StringBuilder();
        for (UxSigninStore.Task t : s.tasks) {
            sig.append(t.name).append(t.disabled ? 'd' : 'e').append(t.ok ? '1' : '0')
                    .append(t.at).append(t.msg).append('\u0001');
        }
        if (sig.toString().equals(taskSig)) {
            return;
        }
        taskSig = sig.toString();
        taskBox.removeAllViews();
        if (s.tasks.length == 0) {
            emptyHint = new TextView(act);
            emptyHint.setText("还没有任务。点「新建任务」从模板开始。");
            emptyHint.setTextSize(12f);
            emptyHint.setTextColor(textDim);
            emptyHint.setPadding(dp(4), dp(4), dp(4), dp(6));
            taskBox.addView(emptyHint);
            return;
        }
        for (int i = 0; i < s.tasks.length; i++) {
            taskBox.addView(taskCard(s.tasks[i], i == s.tasks.length - 1));
        }
    }

    private View taskCard(final UxSigninStore.Task t, boolean last) {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(10), dp(12));
        card.setTag("ux_signin_task_" + t.name);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = last ? 0 : dp(8);
        card.setLayoutParams(lp);

        LinearLayout top = new LinearLayout(act);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(top);

        TextView dot = new TextView(act);
        dot.setText("●");
        dot.setTextSize(11f);
        // 停用的任务灰掉：状态点只表示「它会不会被跑」，不代表上次成败
        dot.setTextColor(t.disabled ? IDLE_COLOR
                : (!t.hasState ? IDLE_COLOR : (t.ok ? OK_COLOR : FAIL_COLOR)));
        top.addView(dot);

        TextView name = new TextView(act);
        name.setText(t.name);
        name.setTextSize(14.5f);
        name.setTextColor(t.disabled ? textDim : textMain);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        name.setPadding(dp(6), 0, 0, 0);
        top.addView(name, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView run = pill("▶ 运行", withAlpha(accent, 0x22), accent);
        run.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startRun(new String[]{t.name}, t.name);
            }
        });
        top.addView(run);

        final TextView more = pill("⋯", withAlpha(textDim, 0x1E), textDim);
        LinearLayout.LayoutParams moreLp = new LinearLayout.LayoutParams(-2, -2);
        moreLp.leftMargin = dp(6);
        more.setLayoutParams(moreLp);
        more.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                taskMenu(t);
            }
        });
        top.addView(more);

        TextView meta = new TextView(act);
        meta.setText(taskMeta(t));
        meta.setTextSize(11.5f);
        meta.setTextColor(textDim);
        meta.setPadding(dp(17), dp(3), 0, 0);
        meta.setMaxLines(3);
        card.addView(meta);
        return card;
    }

    private String taskMeta(UxSigninStore.Task t) {
        if (t.disabled) {
            return t.hasState ? "已停用 · 上次 " + shortTime(t.at) + " " + (t.ok ? "成功" : "失败")
                    : "已停用，不会被定时任务执行";
        }
        if (!t.hasState) {
            return "还没跑过";
        }
        return (t.ok ? "成功" : "失败") + " · " + shortTime(t.at)
                + (t.ms > 0 ? " · " + t.ms + "ms" : "") + " · " + t.msg;
    }

    private static String shortTime(String at) {
        // 2026-12-01 21:16:25 → 21:16（今天的）/ 12-01 21:16（往前的）
        if (at == null || at.length() < 16) {
            return at == null ? "" : at;
        }
        if (at.startsWith(UxSigninStore.today())) {
            return at.substring(11, 16);
        }
        return at.substring(5, 10) + " " + at.substring(11, 16);
    }

    private String previewLines(String text, int n) {
        if (text == null || text.trim().isEmpty()) {
            return "今天还没有记录。点「立即运行」跑一次。";
        }
        String[] lines = text.trim().split("\n");
        int from = Math.max(0, lines.length - n);
        StringBuilder sb = new StringBuilder();
        for (int i = from; i < lines.length; i++) {
            if (sb.length() > 0) {
                sb.append('\n');
            }
            sb.append(lines[i]);
        }
        return sb.toString();
    }

    // ------------------------------------------------------------------ actions

    private void runAll() {
        if (snap == null || !snap.installed) {
            toast("先让签到框架跑起来");
            return;
        }
        if (snap.tasks.length == 0) {
            toast("还没有任务，先新建一个");
            return;
        }
        startRun(null, "全部任务");
    }

    private void fixSchedule() {
        if (snap != null && !snap.installed) {
            confirmInstall();
            return;
        }
        final String cron = snap == null ? UxSigninStore.DEFAULT_SCHEDULE : snap.schedule;
        toast("正在重启调度…");
        new Thread(new Runnable() {
            @Override
            public void run() {
                String msg;
                try {
                    msg = UxSigninStore.applySchedule(cron);
                } catch (Throwable e) {
                    msg = "失败：" + e.getMessage();
                }
                final String m = lastLine(msg);
                act.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        toast(m);
                        refreshAsync();
                    }
                });
            }
        }, "ux-signin-fix").start();
    }

    private void confirmInstall() {
        new AlertDialog.Builder(act)
                .setTitle("安装签到框架")
                .setMessage("把 App 内置的 run.py / lib.py / 模板写到 ~/.signin，"
                        + "再写 crontab 并启动 crond。已有的任务脚本不会被覆盖。")
                .setNegativeButton("取消", null)
                .setPositiveButton("安装", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        doInstall();
                    }
                })
                .show();
    }

    private void doInstall() {
        final AlertDialog progress = new AlertDialog.Builder(act)
                .setTitle("安装中…")
                .setMessage("正在解压框架文件，请稍等")
                .setCancelable(false)
                .create();
        progress.show();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final String msg;
                String m;
                try {
                    UxSigninStore.install(act.getAssets());
                    m = "安装完成";
                } catch (Throwable e) {
                    m = "安装失败：" + e.getMessage();
                }
                msg = m;
                act.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        progress.dismiss();
                        toast(msg);
                        refreshAsync();
                    }
                });
            }
        }, "ux-signin-install").start();
    }

    /** 跑任务：names 为 null 表示全部。输出流式打进对话框，关掉对话框不影响进程。 */
    private void startRun(final String[] names, String label) {
        runToken++;
        final int token = runToken;
        final boolean single = names != null && names.length == 1;

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(16), dp(6), dp(16), 0);

        final TextView state = new TextView(act);
        state.setText("运行中…");
        state.setTextSize(12.5f);
        state.setTextColor(textDim);
        box.addView(state);

        final ScrollView bodyScroll = new ScrollView(act);
        // 高度跟着行数长，最多 320dp：只跑一个任务时不该留一大片白
        final LinearLayout.LayoutParams slp =
                new LinearLayout.LayoutParams(-1, dp(46));
        slp.topMargin = dp(8);
        box.addView(bodyScroll, slp);

        final TextView body = new TextView(act);
        body.setTextSize(10.5f);
        body.setTypeface(Typeface.MONOSPACE);
        body.setTextColor(textMain);
        body.setLineSpacing(dp(1), 1f);
        body.setText("（等待输出…）");
        bodyScroll.addView(body);

        final AlertDialog dlg = new AlertDialog.Builder(act)
                .setTitle("运行 · " + label)
                .setView(box)
                .setPositiveButton("后台运行", null)
                .create();
        dlg.show();
        if (dlg.getButton(DialogInterface.BUTTON_POSITIVE) != null) {
            dlg.getButton(DialogInterface.BUTTON_POSITIVE).setEnabled(false);
        }

        new Thread(new Runnable() {
            @Override
            public void run() {
                final StringBuilder all = new StringBuilder();
                int rc = UxSigninStore.run(names, new UxSigninStore.Sink() {
                    @Override
                    public void line(String text) {
                        all.append(text).append('\n');
                        act.runOnUiThread(new Runnable() {
                            @Override
                            public void run() {
                                if (token == runToken && body.getParent() != null) {
                                    body.setText(all.toString());
                                    int lines = 0;
                                    for (int i = 0; i < all.length(); i++) {
                                        if (all.charAt(i) == '\n') {
                                            lines++;
                                        }
                                    }
                                    int want = Math.min(dp(320), dp(18) + lines * dp(16));
                                    if (slp.height != want) {
                                        slp.height = want;
                                        bodyScroll.setLayoutParams(slp);
                                    }
                                    bodyScroll.post(new Runnable() {
                                        @Override
                                        public void run() {
                                            bodyScroll.fullScroll(View.FOCUS_DOWN);
                                        }
                                    });
                                }
                            }
                        });
                    }
                }, 10L * 60L * 1000L);
                final int code = rc;
                act.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        if (token == runToken) {
                            state.setTextColor(code == 0 ? OK_COLOR : FAIL_COLOR);
                            state.setText(code == 0 ? (single ? "✔ 成功" : "✔ 全部成功")
                                    : (single ? "✘ 失败（看日志）" : "✘ 有失败（看日志）"));
                            if (dlg.getButton(DialogInterface.BUTTON_POSITIVE) != null) {
                                dlg.getButton(DialogInterface.BUTTON_POSITIVE)
                                        .setEnabled(true);
                                dlg.getButton(DialogInterface.BUTTON_POSITIVE)
                                        .setText("关闭");
                            }
                        }
                        refreshAsync();
                    }
                });
            }
        }, "ux-signin-run").start();
    }

    private void taskMenu(final UxSigninStore.Task t) {
        final String[] items = t.disabled
                ? new String[]{"上次结果", "编辑脚本", "启用", "删除"}
                : new String[]{"上次结果", "编辑脚本", "停用", "删除"};
        new AlertDialog.Builder(act)
                .setTitle(t.name)
                .setItems(items, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) {
                            showResult(t);
                        } else if (which == 1) {
                            showEditor(t);
                        } else if (which == 2) {
                            UxSigninStore.setDisabled(t.name, !t.disabled);
                            toast(t.disabled ? "已启用" : "已停用");
                            refreshAsync();
                        } else {
                            confirmDelete(t);
                        }
                    }
                })
                .show();
    }

    private void showResult(UxSigninStore.Task t) {
        String body;
        if (!t.hasState) {
            body = "还没有执行记录。";
        } else {
            body = (t.ok ? "成功" : "失败") + "\n"
                    + "时间：" + t.at + "\n"
                    + "耗时：" + t.ms + "ms\n\n"
                    + t.msg;
        }
        new AlertDialog.Builder(act)
                .setTitle(t.name)
                .setMessage(body)
                .setPositiveButton("知道了", null)
                .show();
    }

    private void confirmDelete(final UxSigninStore.Task t) {
        new AlertDialog.Builder(act)
                .setTitle("删除 " + t.name + "？")
                .setMessage("脚本文件会被删掉，账号文件 accounts/" + t.name
                        + ".json 保留。删了不可恢复。")
                .setNegativeButton("取消", null)
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        UxSigninStore.remove(t.name);
                        toast("已删除");
                        refreshAsync();
                    }
                })
                .show();
    }

    private void askNewTask() {
        if (snap != null && !snap.installed) {
            toast("先安装签到框架");
            return;
        }
        final EditText input = new EditText(act);
        input.setHint("例如 taobao");
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_TEXT);
        input.setTextSize(14f);
        input.setPadding(dp(16), dp(10), dp(16), dp(10));

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(8), dp(4), dp(8), 0);
        TextView hint = new TextView(act);
        hint.setText("名字只当文件名用：字母、数字、_ 和 -。建好后会打开模板脚本，"
                + "把接口和判定改掉就能跑。");
        hint.setTextSize(12f);
        hint.setTextColor(textDim);
        hint.setPadding(dp(16), 0, dp(16), dp(4));
        box.addView(hint);
        box.addView(input);

        AlertDialog nd = new AlertDialog.Builder(act)
                .setTitle("新建任务")
                .setView(box)
                .setNegativeButton("取消", null)
                .setPositiveButton("创建", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String name = input.getText().toString().trim();
                        try {
                            UxSigninStore.createTask(name);
                            refreshAsync();
                            final UxSigninStore.Task t = new UxSigninStore.Task();
                            t.name = name;
                            // 等「新建」这个对话框自己关掉再开编辑器，否则两个窗口抢焦点
                            scroll.post(new Runnable() {
                                @Override
                                public void run() {
                                    showEditor(t);
                                }
                            });
                        } catch (Throwable e) {
                            toast(e.getMessage() == null ? "创建失败" : e.getMessage());
                        }
                    }
                })
                .create();
        nd.show();
        // 直接弹键盘：每次都要点一下输入框太啰嗦
        input.requestFocus();
        if (nd.getWindow() != null) {
            nd.getWindow().setSoftInputMode(android.view.WindowManager.LayoutParams
                    .SOFT_INPUT_STATE_VISIBLE | android.view.WindowManager.LayoutParams
                    .SOFT_INPUT_ADJUST_RESIZE);
        }
    }

    private void showEditor(final UxSigninStore.Task t) {
        String text = UxSigninStore.read(t.file());
        if (text.isEmpty()) {
            toast("读不到脚本文件");
            return;
        }
        final EditText et = new EditText(act);
        et.setText(text);
        et.setTextSize(11.5f);
        et.setTypeface(Typeface.MONOSPACE);
        et.setGravity(Gravity.TOP | Gravity.START);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        // 代码不折行：折了之后缩进全乱，宁可左右滑
        et.setHorizontallyScrolling(true);
        et.setBackgroundColor(withAlpha(textDim, 0x12));
        et.setPadding(dp(10), dp(10), dp(10), dp(10));

        ScrollView wrap = new ScrollView(act);
        wrap.addView(et, new ViewGroup.LayoutParams(-1, -2));
        wrap.setBackgroundColor(withAlpha(textDim, 0x06));

        // 全屏对话框：小窗 + 键盘会把标题挤到屏幕外（踩过），全屏 + ADJUST_RESIZE 才稳
        AlertDialog edlg = new AlertDialog.Builder(act)
                .setTitle(t.name + ".py")
                .setView(wrap)
                .setNegativeButton("取消", null)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        try {
                            UxSigninStore.write(t.file(), et.getText().toString());
                            toast("已保存");
                        } catch (Throwable e) {
                            toast("保存失败：" + e.getMessage());
                        }
                    }
                })
                .create();
        edlg.show();
        if (edlg.getWindow() != null) {
            edlg.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT);
            edlg.getWindow().setSoftInputMode(
                    android.view.WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        }
    }

    private void showLog() {
        final ScrollView sv = new ScrollView(act);
        TextView tv = new TextView(act);
        tv.setTextSize(10.5f);
        tv.setTypeface(Typeface.MONOSPACE);
        tv.setTextColor(textMain);
        tv.setTextIsSelectable(true);
        tv.setPadding(dp(16), dp(8), dp(16), dp(8));
        String text = UxSigninStore.readTodayLog();
        tv.setText(text.trim().isEmpty() ? "今天还没有记录。" : text);
        tv.setBackgroundColor(pageBg);
        sv.addView(tv);
        sv.setBackgroundColor(pageBg);

        AlertDialog dlg = new AlertDialog.Builder(act)
                .setTitle("日志 · " + UxSigninStore.today())
                .setView(sv)
                .setPositiveButton("关闭", null)
                .create();
        dlg.show();
        // 日志通常比对话框长：撑满屏幕再滚到底部（最新的一行在最后）
        if (dlg.getWindow() != null) {
            dlg.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT);
        }
        sv.post(new Runnable() {
            @Override
            public void run() {
                sv.fullScroll(View.FOCUS_DOWN);
            }
        });
    }

    private void showScheduleDialog() {
        final String cur = snap == null ? UxSigninStore.DEFAULT_SCHEDULE : snap.schedule;

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(16), dp(4), dp(16), 0);

        LinearLayout presets = new LinearLayout(act);
        presets.setOrientation(LinearLayout.HORIZONTAL);
        box.addView(presets);

        final EditText et = new EditText(act);
        et.setText(cur);
        et.setSingleLine(true);
        et.setTextSize(14f);
        et.setTypeface(Typeface.MONOSPACE);
        et.setTag("ux_signin_sched_input");

        final String[] quick = {"30 7 * * *", "10 8 * * *", "0 12 * * *", "0 20 * * *"};
        final String[] quickLabel = {"07:30", "08:10", "12:00", "20:00"};
        for (int i = 0; i < quick.length; i++) {
            final String expr = quick[i];
            TextView p = pill(quickLabel[i], withAlpha(accent, 0x1A), accent);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
            if (i > 0) {
                lp.leftMargin = dp(6);
            }
            p.setLayoutParams(lp);
            p.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    et.setText(expr);
                }
            });
            presets.addView(p);
        }

        TextView hint = new TextView(act);
        hint.setText("crontab 五段：分 时 日 月 周。\n"
                + "每天 8:10 → 10 8 * * *；每 2 小时 → 0 */2 * * *");
        hint.setTextSize(11.5f);
        hint.setTextColor(textDim);
        hint.setPadding(0, dp(10), 0, dp(2));
        box.addView(hint);
        box.addView(et);

        new AlertDialog.Builder(act)
                .setTitle("定时时间")
                .setView(box)
                .setNegativeButton("取消", null)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String expr = et.getText().toString().trim().replaceAll("\\s+", " ");
                        if (!UxSigninStore.validCron(expr)) {
                            toast("格式不对，要 5 段：分 时 日 月 周");
                            return;
                        }
                        saveSchedule(expr);
                    }
                })
                .show();
    }

    private void saveSchedule(final String expr) {
        toast("正在写入 crontab…");
        new Thread(new Runnable() {
            @Override
            public void run() {
                String out;
                try {
                    UxSigninStore.applySchedule(expr);
                    out = "定时已改为 " + UxSigninStore.describe(expr);
                } catch (Throwable e) {
                    out = "保存失败：" + e.getMessage();
                }
                final String msg = out;
                act.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        toast(msg);
                        refreshAsync();
                    }
                });
            }
        }, "ux-signin-sched").start();
    }

    // ------------------------------------------------------------------ ui helpers

    private void toast(String text) {
        if (text == null || text.isEmpty()) {
            return;
        }
        Toast.makeText(act, text, Toast.LENGTH_SHORT).show();
    }

    private String lastLine(String text) {
        if (text == null) {
            return "";
        }
        String[] lines = text.trim().split("\n");
        for (int i = lines.length - 1; i >= 0; i--) {
            if (!lines[i].trim().isEmpty()) {
                return lines[i].trim();
            }
        }
        return text.trim();
    }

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
        t.setPadding(dp(4), dp(16), dp(4), dp(6));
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

    private int dp(float v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }
}
