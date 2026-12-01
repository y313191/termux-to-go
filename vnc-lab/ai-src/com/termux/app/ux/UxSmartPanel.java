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

import java.util.ArrayList;
import java.util.List;

/**
 * UI of the smart recorder: record a task by performing it once, then replay it by widget.
 *
 * <p>Deliberately a separate page from {@link UxAutoClickerPanel}: the classic clicker is about
 * repeating a pixel pattern, this one is about "do this chore on that app tomorrow too". Mixing
 * the two would make both harder to reason about, and the ticket asked for them to stay apart.
 */
public class UxSmartPanel implements UxSmartFlow.Ui {

    private final UxShellActivity act;
    private final Runnable onBack;

    private ScrollView scroll;
    private LinearLayout content;
    private LinearLayout listBox;
    private TextView enableDot;
    private TextView enableText;
    private TextView enableBtn;
    private TextView recordBtn;
    private TextView recordHint;
    private TextView stopBtn;

    private final List<UxSmartStore.Task> tasks = new ArrayList<UxSmartStore.Task>();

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

    public UxSmartPanel(UxShellActivity activity, Runnable back) {
        this.act = activity;
        this.onBack = back;
        build();
    }

    public View getView() {
        return scroll;
    }

    public void onShow() {
        UxSmartFlow.bindUi(this);
        reload();
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
            scroll.postDelayed(ticker, 1000);
        }
    }

    public void onHide() {
        if (scroll != null) {
            scroll.removeCallbacks(ticker);
        }
        UxSmartFlow.bindUi(null);
    }

    // ------------------------------------------------------------------ build

    private void build() {
        resolveTheme();

        scroll = new ScrollView(act);
        scroll.setBackgroundColor(pageBg);
        scroll.setFillViewport(true);
        scroll.setTag("ux_smart_panel");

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
        title.setText("智能录制");
        title.setTextSize(24f);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        title.setTextColor(textMain);
        title.setPadding(dp(8), 0, 0, 0);
        titleRow.addView(title, new LinearLayout.LayoutParams(-2, -2));
        head.addView(titleRow);

        TextView sub = new TextView(act);
        sub.setText("按控件录制 · 等页面加载再点 · 支持滑动");
        sub.setTextSize(12.5f);
        sub.setTextColor(textDim);
        sub.setPadding(dp(4), dp(4), 0, 0);
        head.addView(sub);

        content.addView(head);

        content.addView(sectionLabel("权限"));
        content.addView(permissionCard());

        content.addView(sectionLabel("录制"));
        content.addView(recordCard());

        content.addView(sectionLabel("我的任务"));
        listBox = new LinearLayout(act);
        listBox.setOrientation(LinearLayout.VERTICAL);
        listBox.setTag("ux_smart_list");
        content.addView(listBox, new LinearLayout.LayoutParams(-1, -2));

        content.addView(sectionLabel("说明"));
        content.addView(helpCard());
    }

    private LinearLayout permissionCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(14), dp(12));

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(row);

        enableDot = new TextView(act);
        enableDot.setText("●");
        enableDot.setTextSize(13f);
        row.addView(enableDot);

        LinearLayout mid = new LinearLayout(act);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        midLp.leftMargin = dp(8);
        row.addView(mid, midLp);

        enableText = new TextView(act);
        enableText.setTextSize(14f);
        enableText.setTextColor(textMain);
        mid.addView(enableText);

        TextView sub = new TextView(act);
        sub.setText("和自动点击器共用同一个无障碍服务");
        sub.setTextSize(11.5f);
        sub.setTextColor(textDim);
        sub.setPadding(0, dp(2), 0, 0);
        mid.addView(sub);

        enableBtn = pill("去开启", accent, Color.WHITE);
        enableBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxClickService.openSettings(act);
            }
        });
        row.addView(enableBtn);
        return card;
    }

    private LinearLayout recordCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 18, stroke));
        card.setPadding(dp(14), dp(14), dp(14), dp(12));
        card.setTag("ux_smart_record_card");

        TextView name = new TextView(act);
        name.setText("录制新任务");
        name.setTextSize(15.5f);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        name.setTextColor(textMain);
        card.addView(name);

        recordHint = new TextView(act);
        recordHint.setText("点开始后切到目标 App，正常点一遍要做的操作，回来点「完成」。"
                + "录制时不会挡住屏幕，也不会吃掉你的点击。");
        recordHint.setTextSize(12f);
        recordHint.setTextColor(textDim);
        recordHint.setLineSpacing(dp(2), 1f);
        recordHint.setPadding(0, dp(6), 0, dp(10));
        card.addView(recordHint);

        LinearLayout btnRow = new LinearLayout(act);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        card.addView(btnRow);

        recordBtn = pill("开始录制", accent, Color.WHITE);
        recordBtn.setTextSize(13.5f);
        recordBtn.setGravity(Gravity.CENTER);
        recordBtn.setPadding(0, dp(10), 0, dp(10));
        recordBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                toggleRecord();
            }
        });
        btnRow.addView(recordBtn, new LinearLayout.LayoutParams(0, -2, 1f));

        stopBtn = pill("停止任务", 0x14E5484D, 0xFFE5484D);
        stopBtn.setTextSize(13f);
        stopBtn.setGravity(Gravity.CENTER);
        stopBtn.setPadding(0, dp(10), 0, dp(10));
        stopBtn.setVisibility(View.GONE);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(0, -2, 1f);
        slp.leftMargin = dp(8);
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
        btnRow.addView(stopBtn, slp);
        return card;
    }

    private LinearLayout helpCard() {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(14), dp(12));

        TextView body = new TextView(act);
        body.setText("· 每个步骤记录的是控件（资源 id / 文字 / 描述 / 所在窗口），不是屏幕坐标；"
                + "页面加载慢、按钮挪位、被弹窗挡住时，会等控件真正出现再点。\n"
                + "· 无法按控件定位的界面（部分混合渲染页面），录制时点浮条上的「记手势」，"
                + "在屏幕上点一下或划一下即可记一个坐标步骤或滑动步骤。\n"
                + "· 找不到控件时默认回退到录制时的坐标，可在任务菜单里关掉，改成直接停止。");
        body.setTextSize(11.5f);
        body.setTextColor(textDim);
        body.setLineSpacing(dp(3), 1f);
        card.addView(body);
        return card;
    }

    // ------------------------------------------------------------------ actions

    private void toggleRecord() {
        UxClickService svc = UxClickService.get();
        if (svc == null || svc.smart() == null) {
            toast("无障碍服务还没连上，先点「去开启」");
            return;
        }
        UxSmartFlow f = svc.smart();
        if (f.isRecording()) {
            f.stopRecording(true);
        } else {
            f.startRecording();
        }
        refreshState();
    }

    private void runTask(final UxSmartStore.Task t, final boolean forever) {
        UxClickService svc = UxClickService.get();
        if (svc == null || svc.smart() == null) {
            toast("无障碍服务还没连上，先点「去开启」");
            return;
        }
        svc.smart().play(t, forever ? 0 : 1);
        refreshState();
    }

    private void taskMenu(final UxSmartStore.Task t) {
        final String[] items = {
                "运行一次",
                "循环运行（点停止结束）",
                "查看步骤（" + t.steps.size() + "）",
                "重命名",
                "元素等待超时（" + (t.timeout / 1000f) + "s）",
                "找不到时按坐标点击：" + (t.fallbackCoord ? "开" : "关"),
                "删除任务"
        };
        new AlertDialog.Builder(act)
                .setTitle(t.name)
                .setItems(items, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        switch (which) {
                            case 0:
                                runTask(t, false);
                                break;
                            case 1:
                                runTask(t, true);
                                break;
                            case 2:
                                showSteps(t);
                                break;
                            case 3:
                                rename(t);
                                break;
                            case 4:
                                t.timeout = nextTimeout(t.timeout);
                                UxSmartStore.update(act, t);
                                toast("等待超时改为 " + (t.timeout / 1000f) + "s");
                                reload();
                                break;
                            case 5:
                                t.fallbackCoord = !t.fallbackCoord;
                                UxSmartStore.update(act, t);
                                toast(t.fallbackCoord ? "找不到控件时按坐标点击" : "找不到控件就停止");
                                reload();
                                break;
                            default:
                                confirmDelete(t);
                                break;
                        }
                    }
                })
                .show();
    }

    private int nextTimeout(int cur) {
        if (cur < 6000) {
            return 6000;
        }
        if (cur < 10000) {
            return 10000;
        }
        if (cur < 15000) {
            return 15000;
        }
        return 3000;
    }

    private void showSteps(UxSmartStore.Task t) {
        final String[] rows = new String[t.steps.size()];
        for (int i = 0; i < t.steps.size(); i++) {
            UxSmartStore.Step s = t.steps.get(i);
            String sel = s.selector();
            rows[i] = (i + 1) + ". " + s.describe() + (sel.length() > 0 ? "\n     " + sel : "");
        }
        new AlertDialog.Builder(act)
                .setTitle("步骤（" + t.steps.size() + "）")
                .setItems(rows, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        // Long lists are for reading, not for selecting a step: do nothing.
                    }
                })
                .setPositiveButton("关闭", null)
                .show();
    }

    private void rename(final UxSmartStore.Task t) {
        final EditText input = new EditText(act);
        input.setInputType(InputType.TYPE_CLASS_TEXT);
        input.setText(t.name);
        input.setSelection(input.getText().length());
        new AlertDialog.Builder(act)
                .setTitle("重命名")
                .setView(input)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        String n = input.getText().toString().trim();
                        if (n.length() == 0) {
                            return;
                        }
                        t.name = n;
                        UxSmartStore.update(act, t);
                        reload();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void confirmDelete(final UxSmartStore.Task t) {
        new AlertDialog.Builder(act)
                .setTitle("删除任务")
                .setMessage("删除「" + t.name + "」？")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int w) {
                        UxSmartStore.remove(act, t.id);
                        reload();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    // ------------------------------------------------------------------ list

    public void reload() {
        if (listBox == null) {
            return;
        }
        tasks.clear();
        tasks.addAll(UxSmartStore.load(act));
        listBox.removeAllViews();
        if (tasks.isEmpty()) {
            TextView empty = new TextView(act);
            empty.setText("还没有任务。点上面的「开始录制」，去目标 App 里做一遍要重复的操作。");
            empty.setTextSize(12.5f);
            empty.setTextColor(textDim);
            empty.setLineSpacing(dp(3), 1f);
            empty.setPadding(dp(14), dp(16), dp(14), dp(16));
            empty.setBackground(round(cardBg, 16, stroke));
            listBox.addView(empty, new LinearLayout.LayoutParams(-1, -2));
            return;
        }
        for (int i = 0; i < tasks.size(); i++) {
            View card = taskCard(tasks.get(i), i == tasks.size() - 1);
            listBox.addView(card);
        }
    }

    private View taskCard(final UxSmartStore.Task t, boolean last) {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(round(cardBg, 16, stroke));
        card.setPadding(dp(14), dp(12), dp(12), dp(12));
        card.setTag("ux_smart_task");
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(8);
        if (last) {
            lp.bottomMargin = 0;
        }
        card.setLayoutParams(lp);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        card.addView(row);

        LinearLayout mid = new LinearLayout(act);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        row.addView(mid, midLp);

        TextView name = new TextView(act);
        name.setText(t.name);
        name.setTextSize(15f);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        name.setTextColor(textMain);
        name.setSingleLine(true);
        name.setEllipsize(TextUtils.TruncateAt.END);
        mid.addView(name);

        TextView meta = new TextView(act);
        meta.setText(t.summary());
        meta.setTextSize(11.5f);
        meta.setTextColor(textDim);
        meta.setPadding(0, dp(3), 0, 0);
        meta.setSingleLine(true);
        meta.setEllipsize(TextUtils.TruncateAt.END);
        mid.addView(meta);

        TextView run = pill("运行", accent, Color.WHITE);
        run.setTextSize(12.5f);
        run.setPadding(dp(14), dp(6), dp(14), dp(6));
        run.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                runTask(t, false);
            }
        });
        row.addView(run);

        TextView more = pill("⋯", withAlpha(textMain, 0x14), textMain);
        more.setTextSize(14f);
        more.setPadding(dp(12), dp(4), dp(12), dp(4));
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(-2, -2);
        mlp.leftMargin = dp(8);
        more.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                taskMenu(t);
            }
        });
        row.addView(more, mlp);
        return card;
    }

    // ------------------------------------------------------------------ state

    private void refreshState() {
        UxClickService svc = UxClickService.get();
        boolean enabled = UxClickService.isEnabled(act);
        if (enableDot != null) {
            enableDot.setTextColor(enabled ? 0xFF22C55E : 0xFFE5484D);
        }
        if (enableText != null) {
            enableText.setText(enabled ? "无障碍服务已连接" : "无障碍服务未开启");
        }
        if (enableBtn != null) {
            enableBtn.setVisibility(enabled ? View.GONE : View.VISIBLE);
        }
        boolean recording = svc != null && svc.smart() != null && svc.smart().isRecording();
        boolean playing = svc != null && svc.smart() != null && svc.smart().isPlaying();
        if (recordBtn != null) {
            if (recording) {
                recordBtn.setText("完成并保存");
                recordBtn.setBackground(round(0xFF22C55E, 12, 0));
            } else {
                recordBtn.setText("开始录制");
                recordBtn.setBackground(round(accent, 12, 0));
            }
            recordBtn.setEnabled(!playing);
            recordBtn.setAlpha(playing ? 0.5f : 1f);
        }
        if (recordHint != null) {
            recordHint.setText(recording
                    ? "录制中：浮条上可以「记手势」/「等 2s」，也可以直接切回本页点「完成并保存」。"
                    : "点开始后切到目标 App，正常点一遍要做的操作，回来点「完成」。"
                    + "录制时不会挡住屏幕，也不会吃掉你的点击。");
        }
        if (stopBtn != null) {
            stopBtn.setVisibility(playing ? View.VISIBLE : View.GONE);
        }
    }

    // ------------------------------------------------------------------ UxSmartFlow.Ui

    @Override
    public void onTasksChanged() {
        reload();
        refreshState();
    }

    @Override
    public void onRecordStateChanged(boolean recording) {
        refreshState();
    }

    @Override
    public void onPlayStateChanged(boolean playing, String taskName) {
        refreshState();
        if (!playing && taskName != null && taskName.length() > 0) {
            toast("任务结束：" + taskName);
        }
    }

    // ------------------------------------------------------------------ helpers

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
        t.setPadding(dp(4), dp(18), dp(4), dp(6));
        return t;
    }

    private TextView pill(String text, int bgColor, int fgColor) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(12.5f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(fgColor);
        t.setGravity(Gravity.CENTER);
        t.setBackground(round(bgColor, 12, 0));
        t.setPadding(dp(12), dp(6), dp(12), dp(6));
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
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    private void toast(String s) {
        Toast.makeText(act, s, Toast.LENGTH_SHORT).show();
    }

    private int dp(float v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }
}
