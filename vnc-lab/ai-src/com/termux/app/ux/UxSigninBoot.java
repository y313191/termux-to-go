package com.termux.app.ux;

import android.content.Context;
import android.util.Log;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * 启动时兜一下后台签到（{@code ~/.signin}）。
 *
 * <p>为什么需要它：签到靠 Termux 里的 {@code crond} 定时触发，但 Android 会把后台进程回收，
 * 手机重启后 crond 也不会自己回来 —— 那时 cron 那一轮就静默丢了，用户只会发现"今天没签上"。
 * 这里在 App 启动时跑一次 {@code ~/.signin/boot.sh}：它负责（a）crond 没在跑就拉起来，
 * （b）调 {@code run.py --catchup} 把今天还没成功的任务补上。
 *
 * <p>不阻塞界面：独立守护线程 + 30 分钟节流；{@code ~/.signin} 不存在（没用这个功能）时
 * 直接返回，零开销。脚本自己的输出写在 {@code ~/.signin/logs/boot.log}。
 */
public final class UxSigninBoot {

    private static final String TAG = "UxSigninBoot";
    private static final String FILES = "/data/data/com.termux/files";
    private static final String PREFIX = FILES + "/usr";
    private static final String HOME = FILES + "/home";

    /** 两个进程内标志：一个防重入，一个做节流（同一次启动里会被多个入口调用）。 */
    private static final AtomicBoolean sRunning = new AtomicBoolean(false);
    private static volatile long sLastAt;

    public static void ensure(Context ctx) {
        try {
            long now = System.currentTimeMillis();
            // 30 分钟内不重复：切页面、回前台都会走到这里
            if (now - sLastAt < 30L * 60L * 1000L) {
                return;
            }
            if (!new java.io.File(HOME + "/.signin/boot.sh").exists()) {
                return;
            }
            if (!new java.io.File(PREFIX + "/bin/bash").exists()) {
                return;
            }
            if (!sRunning.compareAndSet(false, true)) {
                return;
            }
            sLastAt = now;
            Thread t = new Thread(new Runnable() {
                public void run() {
                    try {
                        runBoot();
                    } finally {
                        sRunning.set(false);
                    }
                }
            }, "ux-signin-boot");
            t.setDaemon(true);
            t.start();
        } catch (Throwable e) {
            Log.w(TAG, "ensure failed: " + e);
        }
    }

    private static void runBoot() {
        try {
            ProcessBuilder pb = new ProcessBuilder(PREFIX + "/bin/bash", HOME + "/.signin/boot.sh");
            pb.redirectErrorStream(true);
            pb.environment().put("PREFIX", PREFIX);
            pb.environment().put("HOME", HOME);
            pb.environment().put("PATH", PREFIX + "/bin:/system/bin:/system/xbin");
            pb.environment().put("TMPDIR", PREFIX + "/tmp");
            pb.environment().put("LANG", "C.UTF-8");
            // 和 Termux 自己的进程一样把这些清掉，否则 native 库会互相踩
            pb.environment().remove("LD_PRELOAD");
            pb.environment().remove("LD_LIBRARY_PATH");
            Process p = pb.start();
            BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
            String line;
            while ((line = r.readLine()) != null) {
                Log.i(TAG, line);
            }
            r.close();
            int rc = p.waitFor();
            Log.i(TAG, "boot.sh exit=" + rc);
        } catch (Throwable e) {
            Log.w(TAG, "runBoot failed: " + e);
        }
    }
}
