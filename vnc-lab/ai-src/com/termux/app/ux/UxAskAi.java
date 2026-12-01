package com.termux.app.ux;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.termux.app.TermuxActivity;
import com.termux.terminal.TerminalSession;

import java.io.File;
import java.io.FileOutputStream;

/**
 * 终端里长按选中文本 → 「问 AI」。
 *
 * <p>点菜单先弹一个输入框（预填上次用过的提问，可改），确认后把选中内容与提问分别写成文件，
 * 再把一条 {@code sh ~/.ux-ask-ai.sh} 敲进**当前**终端会话：回答就地打印，结束回到原来的
 * {@code $}，不开新标签。
 *
 * <p>两条关键设计：
 * <ul>
 *   <li>内容与提问都走文件（{@code --file} + {@code "$(cat 提问文件)"}），选中文本里的
 *       引号、反引号、换行、$ 都不用转义，也不会撞命令行长度上限；</li>
 *   <li>opencode 会在 stderr 打 {@code > build · <模型>} 这类横幅，终端里看着像噪音。
 *       包装脚本把 stderr 收进临时文件，只有退出码非 0 才把它翻出来，正常时终端里只剩回答。</li>
 * </ul>
 */
public final class UxAskAi {

    private static final String TAG = "UxAskAi";

    private static final String PREFIX = "/data/data/com.termux/files/usr";
    private static final String HOME = "/data/data/com.termux/files/home";
    private static final String OPENCODE = PREFIX + "/bin/opencode";

    /** 会话物：.ux-ask-ai.in 选中内容 / .q 提问 / .err stderr / .sh 包装脚本。 */
    private static final String BASE = HOME + "/.ux-ask-ai";
    private static final String SELECTION_FILE = BASE + ".in";
    private static final String PROMPT_FILE = BASE + ".q";
    private static final String WRAPPER_FILE = BASE + ".sh";

    private static final String PREFS = "ux_ask_ai";
    private static final String KEY_PROMPT = "last_prompt";

    /** opencode 配置：定义一个禁用全部工具的 ask agent，避免它自己 grep/读文件刷屏。 */
    private static final String OPENCODE_CONFIG = HOME + "/.config/opencode/opencode.json";

    private static final String DEFAULT_PROMPT =
            "解释我附加的这段内容；如果是代码，说明它的作用、关键点和可能的问题。请用中文回答。";

    /** 快捷话术：点一下替换输入框内容，省得每次手打。 */
    private static final String[][] PRESETS = {
            {"解释", "解释我附加的这段内容；如果是代码，说明它的作用、关键点和可能的问题。请用中文回答。"},
            {"找问题", "检查我附加的这段内容有没有 bug、边界问题或安全隐患，指出具体位置并给出修改建议。请用中文回答。"},
            {"优化", "优化我附加的这段内容；若是代码请给出改写后的完整版本，并说明优化点和理由。请用中文回答。"},
            {"翻译", "把我附加的这段内容翻译成中文；原文已经是中文就翻译成英文。只输出译文。"},
    };

    private UxAskAi() {
    }

    public static void ask(String selectedText) {
        final TermuxActivity activity = TermuxActivity.getLastInstance();
        if (activity == null) {
            return;
        }
        final Context context = activity.getApplicationContext();

        if (selectedText == null || selectedText.trim().isEmpty()) {
            toast(context, "没有选中内容");
            return;
        }
        if (!new File(OPENCODE).exists()) {
            toast(context, "还没安装 OpenCode：拉开侧边栏点一下「安装」");
            return;
        }
        showPromptDialog(activity, context, selectedText);
    }

    /** 弹提问框：预填上次的提问，可改；点「发送」才真正下发。 */
    private static void showPromptDialog(final TermuxActivity activity, final Context context,
                                         final String selection) {
        final EditText input = new EditText(activity);
        input.setText(lastPrompt(context));
        input.setSelection(0, input.getText().length());
        input.setTextSize(14f);
        input.setGravity(Gravity.TOP | Gravity.START);
        input.setInputType(InputType.TYPE_CLASS_TEXT
                | InputType.TYPE_TEXT_FLAG_MULTI_LINE
                | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
        input.setMinLines(3);
        input.setMaxLines(6);
        GradientDrawable inputBg = new GradientDrawable();
        inputBg.setCornerRadius(dp(activity, 10));
        inputBg.setColor(0x0F888888);
        inputBg.setStroke(dp(activity, 1), 0x33888888);
        input.setBackground(inputBg);
        input.setPadding(dp(activity, 10), dp(activity, 8), dp(activity, 10), dp(activity, 8));

        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(activity, 18);
        box.setPadding(pad, dp(activity, 6), pad, 0);

        TextView meta = new TextView(activity);
        meta.setText("已选中 " + lineCount(selection) + " 行 · " + selection.length() + " 字");
        meta.setTextSize(11f);
        meta.setAlpha(0.6f);
        box.addView(meta, new LinearLayout.LayoutParams(-1, -2));

        // 摘录选中内容，确认一下选对了没有（长内容压成一行 + 省略号）
        TextView preview = new TextView(activity);
        preview.setText(excerpt(selection));
        preview.setTextSize(11f);
        preview.setAlpha(0.75f);
        preview.setMaxLines(2);
        preview.setEllipsize(TextUtils.TruncateAt.END);
        preview.setPadding(dp(activity, 8), dp(activity, 6), dp(activity, 8), dp(activity, 6));
        GradientDrawable previewBg = new GradientDrawable();
        previewBg.setCornerRadius(dp(activity, 8));
        previewBg.setColor(0x0F888888);
        preview.setBackground(previewBg);
        LinearLayout.LayoutParams previewLp = new LinearLayout.LayoutParams(-1, -2);
        previewLp.topMargin = dp(activity, 8);
        box.addView(preview, previewLp);

        LinearLayout.LayoutParams inputLp = new LinearLayout.LayoutParams(-1, -2);
        inputLp.topMargin = dp(activity, 10);
        box.addView(input, inputLp);

        TextView hint = new TextView(activity);
        hint.setText("常用问法");
        hint.setTextSize(11f);
        hint.setAlpha(0.55f);
        LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(-1, -2);
        hintLp.topMargin = dp(activity, 12);
        box.addView(hint, hintLp);

        LinearLayout chips = new LinearLayout(activity);
        chips.setOrientation(LinearLayout.HORIZONTAL);
        for (final String[] preset : PRESETS) {
            TextView chip = new TextView(activity);
            chip.setText(preset[0]);
            chip.setTextSize(12f);
            chip.setGravity(Gravity.CENTER);
            chip.setPadding(dp(activity, 11), dp(activity, 6), dp(activity, 11), dp(activity, 6));
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(dp(activity, 14));
            bg.setColor(0x1F888888);
            chip.setBackground(bg);
            chip.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    input.setText(preset[1]);
                    input.setSelection(input.getText().length());
                }
            });
            LinearLayout.LayoutParams chipLp =
                    new LinearLayout.LayoutParams(-2, -2);
            chipLp.rightMargin = dp(activity, 8);
            chips.addView(chip, chipLp);
        }
        HorizontalScrollView scroll = new HorizontalScrollView(activity);
        scroll.setHorizontalScrollBarEnabled(false);
        scroll.addView(chips);
        LinearLayout.LayoutParams scrollLp = new LinearLayout.LayoutParams(-1, -2);
        scrollLp.topMargin = dp(activity, 6);
        box.addView(scroll, scrollLp);

        AlertDialog dialog = new AlertDialog.Builder(activity)
                .setTitle("问 AI")
                .setView(box)
                .setPositiveButton("发送", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dlg, int which) {
                        String prompt = input.getText().toString().trim();
                        if (prompt.isEmpty()) {
                            prompt = DEFAULT_PROMPT;
                        }
                        send(activity, context, selection, prompt);
                    }
                })
                .setNegativeButton("取消", null)
                .create();
        if (dialog.getWindow() != null) {
            dialog.getWindow().setSoftInputMode(
                    WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        }
        dialog.show();
    }

    /** 写入内容/提问/包装脚本，然后把入口命令敲进当前会话。 */
    private static void send(TermuxActivity activity, Context context,
                             String selection, String prompt) {
        if (!writeFile(SELECTION_FILE, selection)) {
            toast(context, "写入选中内容失败");
            return;
        }
        if (!writeFile(PROMPT_FILE, prompt)) {
            toast(context, "写入提问失败");
            return;
        }
        if (!writeFile(WRAPPER_FILE, wrapperScript())) {
            toast(context, "写入执行脚本失败");
            return;
        }
        ensureAskAgent();
        saveLastPrompt(context, prompt);

        TerminalSession session = activity.getCurrentSession();
        if (session == null || !session.isRunning()) {
            toast(context, "当前终端会话不可用");
            return;
        }
        try {
            // 走 sh 跑包装脚本：不依赖可执行位，也方便把 stderr 收起来。
            byte[] data = ("\nsh " + WRAPPER_FILE + "\n").getBytes("UTF-8");
            session.write(data, 0, data.length);
        } catch (Throwable t) {
            Log.e(TAG, "write command failed", t);
            toast(context, "发送命令失败：" + t.getClass().getSimpleName());
        }
    }

    /**
     * 包装脚本，做两件事：
     * <ol>
     *   <li>用禁用工具的 {@code ask} agent —— 默认的 build agent 会自己去 grep / 读目录，
     *       终端里刷一堆工具输出，而且慢；</li>
     *   <li>把 stderr（{@code > build · <模型>} 这类横幅与日志）收进文件，正常退出就丢掉，
     *       只有失败才把尾部吐出来。</li>
     * </ol>
     */
    private static String wrapperScript() {
        return "#!/data/data/com.termux/files/usr/bin/sh\n"
                + "# 由 UxAskAi 生成，删了会自动重建。\n"
                + "D=" + BASE + "\n"
                + "[ -s \"$D.q\" ] || printf '%s' '" + DEFAULT_PROMPT + "' > \"$D.q\"\n"
                + "A=\n"
                + "if [ -f " + OPENCODE_CONFIG + " ] && grep -q '\"ask\"' " + OPENCODE_CONFIG + "; then\n"
                + "  A=\"--agent ask\"\n"
                + "fi\n"
                // 用 tee 一边打印一边留一份，才能判断"一个字都没回"这种静默失败。
                // 退出码要自己存：$PREFIX/bin/sh 是 dash，没有 PIPESTATUS。
                // 代价是 stdout 变成管道，opencode 不再逐字流式，所以先给一行状态，别让人干等。
                + "printf '\\033[2m询问中…（Ctrl+C 可中断）\\033[0m\\n'\n"
                + "{\n"
                + "  opencode run $A --file \"$D.in\" \"$(cat \"$D.q\")\" 2>\"$D.err\"\n"
                + "  echo $? > \"$D.rc\"\n"
                + "} | tee \"$D.out\"\n"
                + "rc=$(cat \"$D.rc\" 2>/dev/null)\n"
                + "if [ \"${rc:-0}\" -ne 0 ]; then\n"
                + "  printf '\\n\\033[31mopencode 退出码 %s\\033[0m\\n' \"$rc\"\n"
                + "  sed -e 's/^/    /' \"$D.err\" 2>/dev/null | tail -n 30\n"
                + "elif [ ! -s \"$D.out\" ]; then\n"
                + "  printf '\\n\\033[33mAI 没有返回任何内容\\033[0m（可能额度用完或网络异常，重试或换模型）\\n'\n"
                // 横幅（"> ask · big-pickle"）对用户没意义，过滤掉
                + "  sed -e 's/^/    /' \"$D.err\" 2>/dev/null | grep -v '^ *> ' | tail -n 12\n"
                + "fi\n"
                + "rm -f \"$D.out\" \"$D.err\" \"$D.rc\"\n";
    }

    /**
     * 首次使用时补一个只读 agent 配置。已经存在 {@code opencode.json} 就完全不碰
     * （怕覆盖用户自己的模型/主题设置），此时包装脚本会自动退回到不带 {@code --agent}。
     *
     * <p>两个要点：{@code tools} 全关，省得它自己去 grep/读目录（默认 build agent 会这样，
     * 终端里刷一屏工具输出还慢）；{@code prompt} 里再叮嘱一遍只依据附加内容作答，
     * 因为光禁工具时模型仍可能去调 Web Search，然后抛一个「Cancelled」错误尾巴。
     */
    private static void ensureAskAgent() {
        File config = new File(OPENCODE_CONFIG);
        if (config.exists()) {
            // 早期实验版写了 "*": false（没验证过通配语义），见到就换成显式清单
            String old = readFile(config);
            if (old == null || old.contains("\"ask\"") && !old.contains("\"*\": false")) {
                return;
            }
        }
        String json = "{\n"
                + "  \"$schema\": \"https://opencode.ai/config.json\",\n"
                + "  \"agent\": {\n"
                + "    \"ask\": {\n"
                + "      \"description\": \"只回答用户问题，不使用任何工具（终端里选中文本提问用）\",\n"
                + "      \"mode\": \"primary\",\n"
                + "      \"prompt\": \"你是终端里的问答助手，用户会用 --file 附加一段材料。"
                + "只依据这段材料回答用户的问题：不要读取其它文件、不要联网搜索、不要执行命令。"
                + "用中文直接作答，先给结论再解释，不要罗列你的工作过程。\",\n"
                + "      \"tools\": {\n"
                + "        \"bash\": false,\n"
                + "        \"read\": false,\n"
                + "        \"write\": false,\n"
                + "        \"edit\": false,\n"
                + "        \"multiedit\": false,\n"
                + "        \"patch\": false,\n"
                + "        \"grep\": false,\n"
                + "        \"glob\": false,\n"
                + "        \"list\": false,\n"
                + "        \"webfetch\": false,\n"
                + "        \"websearch\": false,\n"
                + "        \"task\": false,\n"
                + "        \"todowrite\": false,\n"
                + "        \"todoread\": false,\n"
                + "        \"lsp\": false,\n"
                + "        \"skill\": false\n"
                + "      }\n"
                + "    }\n"
                + "  }\n"
                + "}\n";
        writeFile(OPENCODE_CONFIG, json);
    }

    private static String readFile(File file) {
        java.io.FileInputStream in = null;
        try {
            in = new java.io.FileInputStream(file);
            byte[] buf = new byte[(int) file.length()];
            int off = 0;
            while (off < buf.length) {
                int n = in.read(buf, off, buf.length - off);
                if (n <= 0) {
                    break;
                }
                off += n;
            }
            return new String(buf, 0, off, "UTF-8");
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static boolean writeFile(String path, String text) {
        FileOutputStream out = null;
        try {
            File file = new File(path);
            File parent = file.getParentFile();
            if (parent != null && !parent.exists()) {
                parent.mkdirs();
            }
            out = new FileOutputStream(file, false);
            out.write(text.getBytes("UTF-8"));
            out.flush();
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "write failed: " + path, t);
            return false;
        } finally {
            if (out != null) {
                try {
                    out.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static String lastPrompt(Context context) {
        try {
            SharedPreferences sp = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String v = sp.getString(KEY_PROMPT, null);
            if (v != null && !v.trim().isEmpty()) {
                return v;
            }
        } catch (Throwable ignored) {
        }
        return DEFAULT_PROMPT;
    }

    private static void saveLastPrompt(Context context, String prompt) {
        try {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit()
                    .putString(KEY_PROMPT, prompt)
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    private static int lineCount(String text) {
        int lines = 1;
        for (int i = 0; i < text.length(); i++) {
            if (text.charAt(i) == '\n') {
                lines++;
            }
        }
        return lines;
    }

    /** 选中内容摘录：换行压成空格，过长截断（预览用，不影响真正发给 opencode 的内容）。 */
    private static String excerpt(String text) {
        String one = text.replace("\r", "").replace("\n", " ").trim();
        while (one.contains("  ")) {
            one = one.replace("  ", " ");
        }
        if (one.length() > 120) {
            one = one.substring(0, 120) + "…";
        }
        return one;
    }

    private static int dp(Context context, int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static void toast(Context context, String message) {
        if (context == null) {
            return;
        }
        try {
            Toast.makeText(context, message, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }
}
