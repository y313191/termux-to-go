package com.termux.app.ux;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.File;

/**
 * "Environment rebuild" card appended to the settings page.
 *
 * <p>Lets the user reset the Termux side of the sandbox (shell config, apt state,
 * home directory) without wiping the whole app data from Android settings.
 * Everything runs as the app uid inside its own private directory, so no root is
 * involved.
 */
public final class UxEnvRebuildHelper {

    private static final String TAG_DONE = "ux_env_rebuild_card";

    /** Files kept when the home directory is wiped: SSH hosts, keys and terminal theme. */
    private static final String[] KEEP_IN_HOME = {
            ".ssh", ".uxssh", ".termux", ".termux_bootstrap", ".termux_authinfo"
    };

    private static final String[] SHELL_CONFIG = {
            ".bashrc", ".bash_profile", ".bash_login", ".profile", ".bash_logout",
            ".bash_history", ".zshrc", ".zprofile", ".zshenv", ".zsh_history",
            ".zsh_sessions", ".viminfo", ".wget-hsts", ".python_history",
            ".node_repl_history", ".lesshst", ".gitconfig"
    };

    private UxEnvRebuildHelper() {
    }

    // ------------------------------------------------------------------ install

    public static void install(final Activity act, View root) {
        if (act == null || root == null) {
            return;
        }
        try {
            // The settings page is a ScrollView > LinearLayout holding one card per
            // section. The version TextView is the last child, so its parent is the
            // container we append to (walking up from the "restore" row lands on the
            // ScrollView instead, because that row is itself a card).
            View version = root.findViewById(id(act, "ux_settings_version"));
            ViewGroup outer = version != null && version.getParent() instanceof ViewGroup
                    ? (ViewGroup) version.getParent() : null;
            if (outer == null) {
                View anchor = root.findViewById(id(act, "ux_settings_restore"));
                if (anchor != null && anchor.getParent() instanceof ViewGroup) {
                    outer = (ViewGroup) anchor.getParent();
                }
            }
            if (outer == null || TAG_DONE.equals(outer.getTag())) {
                return;
            }
            if (outer instanceof android.widget.ScrollView) {
                return;
            }
            outer.setTag(TAG_DONE);
            View card = buildCard(act);
            int index = version != null && version.getParent() == outer
                    ? outer.indexOfChild(version) : -1;
            if (index >= 0) {
                outer.addView(card, index, marginLp(act, -1, -2, 0, 16, 0, 0));
            } else {
                outer.addView(card, marginLp(act, -1, -2, 0, 16, 0, 0));
            }
        } catch (Throwable ignored) {
        }
    }

    /** Walks up until the vertical list that holds the settings cards. */
    private static ViewGroup containerOf(View v) {
        if (v == null || !(v.getParent() instanceof ViewGroup)) {
            return null;
        }
        ViewGroup card = (ViewGroup) v.getParent();
        if (card.getParent() instanceof ViewGroup) {
            return (ViewGroup) card.getParent();
        }
        return null;
    }

    // ---------------------------------------------------------------------- ui

    private static View buildCard(final Activity act) {
        int cardBg = themeColor(act, "uxSurface", 0xFFFFFFFF);
        int stroke = themeColor(act, "uxDivider", UxTokens.BORDER);
        int textMain = themeColor(act, "uxText", UxTokens.INK);
        int textDim = themeColor(act, "uxTextSecondary", UxTokens.MUTED);
        int accent = themeColor(act, "colorPrimary", UxTokens.INK);
        int danger = UxTokens.DANGER;

        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(act, 16), dp(act, 16), dp(act, 16), dp(act, 8));
        card.setBackground(round(act, cardBg, 16, 1, stroke));

        TextView title = new TextView(act);
        title.setText("环境重建");
        title.setTextSize(15f);
        title.setTextColor(textMain);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        card.addView(title);

        TextView sub = new TextView(act);
        sub.setText("环境崩了或想重新测试时用，不必清空应用数据");
        sub.setTextSize(11.5f);
        sub.setTextColor(textDim);
        sub.setLineSpacing(dp(act, 3), 1f);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(-1, -2);
        subLp.topMargin = dp(act, 4);
        subLp.bottomMargin = dp(act, 6);
        card.addView(sub, subLp);

        card.addView(row(act, "重装基础环境",
                "重解压自带 bootstrap，修复命令丢失与 pkg 损坏",
                accent, new Runnable() {
                    public void run() {
                        confirm(act, "重装基础环境",
                                "将清空 $PREFIX，并在下次启动时重新解压 bootstrap。\n\n"
                                        + "已安装的软件包会丢失；家目录与 SSH 配置保留。重启后自动安装，不可撤销。",
                                "重装", accent, new Runnable() {
                                    public void run() {
                                        reinstallBootstrap(act);
                                    }
                                });
                    }
                }));

        card.addView(divider(act, stroke));

        card.addView(row(act, "清理终端配置",
                "删除 dotfiles 与历史，恢复默认终端配置",
                accent, new Runnable() {
                    public void run() {
                        confirm(act, "清理终端配置",
                                "将删除 ~/.bashrc、~/.profile、命令历史等，并恢复默认终端配置。\n\n文件与已装软件不受影响。",
                                "清理", accent, new Runnable() {
                                    public void run() {
                                        execute(act, new Task() {
                                            public String work(Activity a) {
                                                return cleanShellConfig(a);
                                            }
                                        });
                                    }
                                });
                    }
                }));

        card.addView(divider(act, stroke));

        card.addView(row(act, "修复软件包环境",
                "清理 apt 缓存与 dpkg 锁",
                accent, new Runnable() {
                    public void run() {
                        confirm(act, "修复软件包环境",
                                "将清理 apt 缓存、索引与 dpkg/apt 锁文件，完成后在终端执行 pkg update。",
                                "修复", accent, new Runnable() {
                                    public void run() {
                                        execute(act, new Task() {
                                            public String work(Activity a) {
                                                return repairPackages(a);
                                            }
                                        });
                                    }
                                });
                    }
                }));

        card.addView(divider(act, stroke));

        card.addView(row(act, "重置家目录",
                "清空 ~，保留 .ssh / .uxssh / .termux",
                danger, new Runnable() {
                    public void run() {
                        confirm(act, "重置家目录",
                                "将删除 ~ 下所有文件，仅保留 .ssh、.uxssh、.termux。不可撤销。",
                                "重置家目录", danger, new Runnable() {
                                    public void run() {
                                        execute(act, new Task() {
                                            public String work(Activity a) {
                                                return resetHome(a);
                                            }
                                        });
                                    }
                                });
                    }
                }));

        return card;
    }

    private static View row(final Activity act, String title, String desc,
                            int tint, final Runnable click) {
        int textMain = themeColor(act, "uxText", UxTokens.INK);
        int textDim = themeColor(act, "uxTextSecondary", UxTokens.MUTED);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, dp(act, 10), 0, dp(act, 10));
        row.setClickable(true);
        row.setBackground(new RippleDrawable(ColorStateList.valueOf(withAlpha(tint, 0x1F)), null, null));
        row.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                click.run();
            }
        });

        LinearLayout texts = new LinearLayout(act);
        texts.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(act);
        t.setText(title);
        t.setTextSize(13.5f);
        t.setTextColor(textMain);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        texts.addView(t);
        TextView d = new TextView(act);
        d.setText(desc);
        d.setTextSize(11f);
        d.setTextColor(textDim);
        d.setLineSpacing(dp(act, 2), 1f);
        LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(-1, -2);
        dLp.topMargin = dp(act, 3);
        texts.addView(d, dLp);
        row.addView(texts, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView chev = new TextView(act);
        chev.setText("\u203A");
        chev.setTextSize(18f);
        chev.setTextColor(tint);
        chev.setPadding(dp(act, 8), 0, 0, 0);
        row.addView(chev);
        return row;
    }

    private static View divider(Activity act, int color) {
        View v = new View(act);
        v.setBackgroundColor(color);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, Math.max(1, dp(act, 1)));
        lp.topMargin = dp(act, 2);
        lp.bottomMargin = dp(act, 2);
        v.setLayoutParams(lp);
        return v;
    }

    // ------------------------------------------------------------------ actions

    /**
     * Wipes $PREFIX. The actual re-install happens on the next app start: {@link UxBootstrapGate}
     * notices the missing prefix and lets the shipped installer extract it again.
     *
     * <p>Extraction is deliberately not started from this activity -- the installer shows its own
     * dialog and extracts on a background thread, and if this activity goes away mid-way the
     * prefix would be left half populated with no way to retry.
     */
    private static void reinstallBootstrap(final Activity act) {
        File home = home(act);
        final File prefix = home == null ? null : prefixOf(home);
        if (prefix == null) {
            toast(act, "找不到 $PREFIX，无法重建");
            return;
        }
        final android.app.ProgressDialog pd = new android.app.ProgressDialog(act);
        pd.setMessage("正在清理 $PREFIX…");
        pd.setCancelable(false);
        pd.show();
        new Thread(new Runnable() {
            public void run() {
                int removed = 0;
                String err = null;
                try {
                    removed = deleteRec(prefix);
                    // Retry once: anything left behind makes the installer think it is done.
                    if (prefix.exists()) {
                        removed += deleteRec(prefix);
                    }
                    android.util.Log.i("UxEnvRebuild", "prefix removed entries: " + removed);
                } catch (Throwable t) {
                    android.util.Log.e("UxEnvRebuild", "prefix delete failed", t);
                    err = String.valueOf(t.getMessage());
                }
                final int total = removed;
                final String fail = err;
                act.runOnUiThread(new Runnable() {
                    public void run() {
                        try {
                            pd.dismiss();
                        } catch (Throwable ignored) {
                        }
                        if (fail != null) {
                            showDone(act, "清理失败", "无法清理 $PREFIX：" + fail);
                            return;
                        }
                        android.util.Log.i("UxEnvRebuild", "prefix wiped: " + total);
                        showDone(act, "基础环境已清空",
                                "已删除 " + total + " 项。点「重启应用」后自动重装（约十几秒）。");
                    }
                });
            }
        }).start();
    }

    /** Terminates the process so the next launch picks up the fresh $PREFIX. */
    private static void restartApp(Activity act) {
        try {
            act.finishAffinity();
        } catch (Throwable ignored) {
        }
        new Thread(new Runnable() {
            public void run() {
                try {
                    Thread.sleep(300);
                } catch (Throwable ignored) {
                }
                android.os.Process.killProcess(android.os.Process.myPid());
            }
        }).start();
    }

    private static void toast(Activity act, String msg) {
        try {
            android.widget.Toast.makeText(act, msg, android.widget.Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) {
        }
    }

    /** Completion dialog; rebuild flows get a restart entry point. */
    private static void showDone(final Activity act, String title, String msg) {
        try {
            new AlertDialog.Builder(act)
                    .setTitle(title)
                    .setMessage(msg)
                    .setPositiveButton("重启应用", new DialogInterface.OnClickListener() {
                        public void onClick(DialogInterface d, int w) {
                            restartApp(act);
                        }
                    })
                    .setNegativeButton("稍后", null)
                    .show();
        } catch (Throwable t) {
            android.util.Log.e("UxEnvRebuild", "dialog failed", t);
        }
    }

    /** Deletes shell dotfiles and restores the shipped terminal defaults. */
    private static String cleanShellConfig(Activity act) {
        File home = home(act);
        if (home == null) {
            return "找不到 Termux 家目录";
        }
        int n = 0;
        for (int i = 0; i < SHELL_CONFIG.length; i++) {
            n += deleteRec(new File(home, SHELL_CONFIG[i]));
        }
        n += deleteChildren(new File(home, ".termux"));
        boolean restored = false;
        try {
            restored = DefaultTermuxConfig.restore(act);
        } catch (Throwable ignored) {
        }
        return "已清理 " + n + " 项，终端配置" + (restored ? "已恢复默认" : "已删除")
                + "。";
    }

    /** Clears apt cache / lists / stale locks so pkg works again. */
    private static String repairPackages(Activity act) {
        File home = home(act);
        if (home == null) {
            return "找不到 Termux 家目录";
        }
        File prefix = prefixOf(home);
        if (prefix == null || !prefix.isDirectory()) {
            return "找不到 $PREFIX，环境可能已经损坏，建议重装应用";
        }
        int n = 0;
        n += deleteChildren(new File(prefix, "var/cache/apt"));
        n += deleteChildren(new File(prefix, "var/lib/apt/lists"));
        n += deleteChildren(new File(prefix, "var/lib/dpkg/updates"));
        n += deleteChildren(new File(prefix, "var/lib/dpkg/lock.d"));
        n += deleteFile(new File(prefix, "var/lib/dpkg/lock"));
        n += deleteFile(new File(prefix, "var/lib/dpkg/lock-frontend"));
        n += deleteFile(new File(prefix, "var/cache/apt/archives/lock"));
        n += deleteFile(new File(prefix, "var/lib/apt/lists/lock"));
        n += deleteFile(new File(prefix, "var/lib/dpkg/triggers/Lock"));
        return "已清理 " + n + " 项缓存与锁。请执行：pkg update";
    }

    /** Wipes the home directory except SSH hosts/keys and terminal theme. */
    private static String resetHome(Activity act) {
        File home = home(act);
        if (home == null) {
            return "找不到 Termux 家目录";
        }
        File[] kids = home.listFiles();
        if (kids == null) {
            return "读取家目录失败";
        }
        int n = 0;
        for (int i = 0; i < kids.length; i++) {
            String name = kids[i].getName();
            if (keepInHome(name)) {
                continue;
            }
            n += deleteRec(kids[i]);
        }
        try {
            DefaultTermuxConfig.installIfNeeded(act);
        } catch (Throwable ignored) {
        }
        return "家目录已重置，删除 " + n + " 项。SSH 与终端配置已保留。";
    }

    private static boolean keepInHome(String name) {
        for (int i = 0; i < KEEP_IN_HOME.length; i++) {
            if (KEEP_IN_HOME[i].equals(name)) {
                return true;
            }
        }
        return false;
    }

    // ------------------------------------------------------------------ helpers

    private interface Task {
        String work(Activity act);
    }

    private static void execute(final Activity act, final Task task) {
        new Thread(new Runnable() {
            public void run() {
                final String msg;
                try {
                    msg = task.work(act);
                    android.util.Log.i("UxEnvRebuild", "work done: " + msg);
                } catch (Throwable t) {
                    android.util.Log.e("UxEnvRebuild", "work failed", t);
                    final String err = String.valueOf(t.getMessage());
                    act.runOnUiThread(new Runnable() {
                        public void run() {
                            new AlertDialog.Builder(act)
                                    .setTitle("执行失败")
                                    .setMessage(err)
                                    .setPositiveButton("知道了", null)
                                    .show();
                        }
                    });
                    return;
                }
                act.runOnUiThread(new Runnable() {
                    public void run() {
                        android.util.Log.i("UxEnvRebuild", "showing dialog");
                        try {
                            android.widget.Toast.makeText(act, firstLine(msg),
                                    android.widget.Toast.LENGTH_LONG).show();
                        } catch (Throwable ignored) {
                        }
                        try {
                            new AlertDialog.Builder(act)
                                    .setTitle("完成")
                                    .setMessage(msg)
                                    .setPositiveButton("好的", null)
                                    .show();
                        } catch (Throwable t) {
                            android.util.Log.e("UxEnvRebuild", "dialog failed", t);
                        }
                    }
                });
            }
        }).start();
    }

    /** One-line summary for the toast that fires before the detail dialog. */
    private static String firstLine(String msg) {
        if (msg == null) {
            return "";
        }
        int nl = msg.indexOf('\n');
        return nl > 0 ? msg.substring(0, nl) : msg;
    }

    private static void confirm(Activity act, String title, String msg, String positive,
                                int positiveColor, final Runnable ok) {
        AlertDialog dlg = new AlertDialog.Builder(act)
                .setTitle(title)
                .setMessage(msg)
                .setPositiveButton(positive, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        ok.run();
                    }
                })
                .setNegativeButton("取消", null)
                .create();
        dlg.show();
        try {
            dlg.getButton(AlertDialog.BUTTON_POSITIVE).setTextColor(positiveColor);
        } catch (Throwable ignored) {
        }
    }

    /** Refuses to touch anything that is not the Termux private home directory. */
    private static File home(Activity act) {
        try {
            if (!(act instanceof UxShellActivity)) {
                return null;
            }
            String path = ((UxShellActivity) act).getTermuxHomePath();
            if (path == null) {
                return null;
            }
            File f = new File(path);
            if (!f.isDirectory()) {
                return null;
            }
            String abs = f.getAbsolutePath();
            if (!abs.endsWith("/files/home")) {
                return null;
            }
            return f;
        } catch (Throwable t) {
            return null;
        }
    }

    /** files/home -> files/usr */
    private static File prefixOf(File home) {
        File files = home.getParentFile();
        if (files == null) {
            return null;
        }
        return new File(files, "usr");
    }

    /**
     * Deleting through {@code java.io.File} loses every dangling symlink ({@code exists()} follows
     * the link), which is exactly what a half extracted bootstrap and a symlink heavy home are
     * full of. {@link UxBootstrapGate#wipe(String)} uses lstat semantics instead.
     */
    private static int deleteRec(File f) {
        if (f == null) {
            return 0;
        }
        return UxBootstrapGate.wipe(f.getAbsolutePath());
    }

    private static int deleteChildren(File dir) {
        if (dir == null || !dir.isDirectory()) {
            return 0;
        }
        File[] kids = dir.listFiles();
        if (kids == null) {
            return 0;
        }
        int n = 0;
        for (int i = 0; i < kids.length; i++) {
            n += deleteRec(kids[i]);
        }
        return n;
    }

    private static int deleteFile(File f) {
        return f == null ? 0 : UxBootstrapGate.wipe(f.getAbsolutePath());
    }

    private static int id(Activity act, String name) {
        try {
            return act.getResources().getIdentifier(name, "id", act.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int themeColor(Activity act, String attr, int fallback) {
        try {
            int resId = act.getResources().getIdentifier(attr, "attr", act.getPackageName());
            if (resId == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (act.getTheme().resolveAttribute(resId, tv, true)) {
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

    private static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | (alpha << 24);
    }

    private static GradientDrawable round(Activity act, int color, int radius,
                                          int strokeWidth, int strokeColor) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(act, radius));
        if (strokeWidth > 0) {
            g.setStroke(Math.max(1, dp(act, strokeWidth)), strokeColor);
        }
        return g;
    }

    private static LinearLayout.LayoutParams marginLp(Activity act, int w, int h,
                                                     int l, int t, int r, int b) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(w, h);
        lp.setMargins(dp(act, l), dp(act, t), dp(act, r), dp(act, b));
        return lp;
    }

    private static int dp(Activity act, int v) {
        if (v == 0) {
            return 0;
        }
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v,
                act.getResources().getDisplayMetrics()));
    }

    /** Kept for callers that want to know whether dark colours are active. */
    static boolean isDark(Activity act) {
        return (act.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
    }
}
