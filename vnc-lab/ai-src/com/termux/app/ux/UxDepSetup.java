package com.termux.app.ux;

import android.content.Context;
import android.util.Log;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * 补齐 Termux 上游包漏声明的原生库。
 *
 * <p>背景：{@code vim 9.2.1400-1}（Termux 2026-11-29 构建）的 ELF 里 {@code DT_NEEDED} 硬链接了
 * {@code libpixman-1.so} 和 {@code libacl.so}，但 deb 的 control 只写
 * {@code Depends: libiconv, libsodium, ncurses} —— apt 不会带上这两个库，装完一执行就
 * {@code CANNOT LINK EXECUTABLE "vim": library "libpixman-1.so" not found}。
 * 这不是本 APK 的问题（装了对应包就好），所以在新环境解压完成后自动补一次。
 *
 * <p>触发点：{@link UxBootstrapGate#ensure}（bootstrap 就绪 / 刚解压完）与
 * {@link DefaultTermuxConfig#installIfNeeded}（进程启动）。两条路径都走 {@link #ensure}，
 * 内部用 {@link AtomicBoolean} 保证一个进程里只跑一次；库已经在了就直接返回，零开销。
 *
 * <p>失败不阻塞界面：apt 装不上（离线 / 源不可用 / dpkg 锁被终端里的 pkg 占着）时只写日志，
 * 并在 {@code $PREFIX/var/lib/ux-dep-setup.stamp} 记时间，一小时内不再重试；stamp 放在
 * {@code $PREFIX} 内，所以「重建环境」把它一起清掉后下次启动会立刻重试。
 */
public final class UxDepSetup {

    private static final String TAG = "UxDepSetup";
    private static final String FILES = "/data/data/com.termux/files";
    private static final String PREFIX = FILES + "/usr";
    private static final String HOME = FILES + "/home";
    private static final String STAMP = PREFIX + "/var/lib/ux-dep-setup.stamp";
    private static final String LOG = FILES + "/ux-dep-setup.log";

    /** 缺库 -> 提供它的包。只补「不装就会让用户可见功能不可用」的那几个。 */
    private static final String[][] NEEDED = {
            {"lib/libpixman-1.so", "libpixman"},
            {"lib/libacl.so", "libacl"},
    };

    private static final long RETRY_MS = 60L * 60L * 1000L;
    private static final long LOG_MAX = 256L * 1024L;

    private static final AtomicBoolean sRunning = new AtomicBoolean(false);
    private static volatile boolean sOk = false;

    private UxDepSetup() {
    }

    /** 全部依赖是否都已就位（供调试/其它模块查询）。 */
    public static boolean ok() {
        return sOk;
    }

    /**
     * 确保依赖库存在；缺就后台装。可重复调用，非阻塞。
     *
     * @param ctx 任意 context（只用 application context 写日志）
     */
    public static void ensure(Context ctx) {
        try {
            if (sOk) {
                return;
            }
            if (missing().isEmpty()) {
                sOk = true;
                return;
            }
            // 新环境还在解压 / bootstrap 没有 apt，等下次调用（UxBootstrapGate 完成回调会再来一次）
            if (!new File(PREFIX + "/bin/apt-get").exists()) {
                return;
            }
            if (recentlyTried()) {
                return;
            }
            if (!sRunning.compareAndSet(false, true)) {
                return;
            }
            final Context app = ctx == null ? null : ctx.getApplicationContext();
            Thread t = new Thread(new Runnable() {
                public void run() {
                    try {
                        runApt();
                    } finally {
                        sRunning.set(false);
                    }
                }
            }, "ux-dep-setup");
            t.setDaemon(true);
            t.start();
        } catch (Throwable e) {
            Log.w(TAG, "ensure failed: " + e);
        }
    }

    // ------------------------------------------------------------------ work

    private static void runApt() {
        markTried();
        StringBuilder out = new StringBuilder();
        out.append("=== ").append(new java.util.Date()).append(" missing=").append(missing())
                .append(" ===\n");
        try {
            // 空索引（刚解压的 bootstrap）先 update，否则 apt 找不到包
            String script = ""
                    + "U=" + PREFIX + "\n"
                    + "if ! compgen -G \"$U/var/lib/apt/lists/*Packages*\" >/dev/null 2>&1; then\n"
                    + "  apt-get update >/dev/null 2>&1 || true\n"
                    + "fi\n"
                    + "export DEBIAN_FRONTEND=noninteractive\n"
                    + "apt-get install -y " + packages() + " 2>&1\n";
            ProcessBuilder pb = new ProcessBuilder(PREFIX + "/bin/bash", "-c", script);
            pb.redirectErrorStream(true);
            pb.environment().put("PREFIX", PREFIX);
            pb.environment().put("HOME", HOME);
            pb.environment().put("PATH", PREFIX + "/bin:/system/bin:/system/xbin");
            pb.environment().put("TMPDIR", PREFIX + "/tmp");
            pb.environment().put("LANG", "C.UTF-8");
            pb.environment().remove("LD_PRELOAD");
            pb.environment().remove("LD_LIBRARY_PATH");

            final Process p = pb.start();
            // min-api 21 没有 waitFor(timeout)，用看门狗兜住「网络挂着不返回」
            Thread watchdog = new Thread(new Runnable() {
                public void run() {
                    try {
                        Thread.sleep(180000L);
                        p.destroy();
                    } catch (Throwable ignored) {
                    }
                }
            }, "ux-dep-setup-watchdog");
            watchdog.setDaemon(true);
            watchdog.start();

            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()));
            String line;
            while ((line = br.readLine()) != null) {
                out.append(line).append('\n');
            }
            int rc = p.waitFor();
            watchdog.interrupt();
            out.append("rc=").append(rc).append(" after=").append(missing()).append('\n');
        } catch (Throwable e) {
            out.append("exception: ").append(e).append('\n');
        }
        sOk = missing().isEmpty();
        out.append("ok=").append(sOk).append('\n');
        appendLog(out.toString());
        Log.i(TAG, "done, ok=" + sOk);
    }

    private static String packages() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < NEEDED.length; i++) {
            if (new File(PREFIX, NEEDED[i][0]).exists()) {
                continue;
            }
            if (sb.length() > 0) {
                sb.append(' ');
            }
            sb.append(NEEDED[i][1]);
        }
        // 全都在时 packages() 不会被调用（ensure 已提前返回），这里兜底给个合法值
        return sb.length() == 0 ? "libpixman libacl" : sb.toString();
    }

    private static List<String> missing() {
        List<String> out = new ArrayList<String>();
        for (int i = 0; i < NEEDED.length; i++) {
            if (!new File(PREFIX, NEEDED[i][0]).exists()) {
                out.add(NEEDED[i][0]);
            }
        }
        return out;
    }

    // ------------------------------------------------------------------ state

    private static boolean recentlyTried() {
        try {
            File f = new File(STAMP);
            if (!f.isFile()) {
                return false;
            }
            return System.currentTimeMillis() - f.lastModified() < RETRY_MS;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void markTried() {
        try {
            File f = new File(STAMP);
            File dir = f.getParentFile();
            if (dir != null && !dir.isDirectory()) {
                dir.mkdirs();
            }
            new FileOutputStream(f).close();
            f.setLastModified(System.currentTimeMillis());
        } catch (Throwable ignored) {
        }
    }

    private static void appendLog(String text) {
        try {
            File f = new File(LOG);
            if (f.isFile() && f.length() > LOG_MAX) {
                // 只留最近一次，避免无限增长
                f.delete();
            }
            FileOutputStream os = new FileOutputStream(f, true);
            os.write(text.getBytes("UTF-8"));
            os.close();
        } catch (Throwable ignored) {
        }
    }
}
