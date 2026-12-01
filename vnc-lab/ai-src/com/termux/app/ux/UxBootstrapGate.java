package com.termux.app.ux;

import android.app.Activity;
import android.util.Log;

import java.io.File;

/**
 * Self-healing guard for the Termux bootstrap.
 *
 * <p>Called from {@code UxShellActivity.onCreate}. When {@code $PREFIX} is missing (fresh install
 * or after "环境重建" wiped it) the shipped installer is asked to re-extract it. When the prefix
 * exists but is incomplete -- e.g. an extraction that was interrupted half way -- it is removed
 * first, because {@code TermuxInstaller.setupBootstrapIfNeeded} treats any non-empty
 * {@code files/usr} as "already installed" and would otherwise skip the install forever.
 *
 * <p>Deletion cannot go through {@code java.io.File}: the bootstrap installs hundreds of symlinks
 * ({@code awk -> gawk}, {@code libbz2.so -> libbz2.so.1.0.8}, ...). Once their targets are deleted
 * the links dangle, {@code exists()} follows the link and reports {@code false} for them, so a
 * {@code File} based recursive delete silently skips every one of them and {@code files/usr} can
 * never be emptied. {@code rm -rf} works on the directory entry itself, which is what we need.
 */
public final class UxBootstrapGate {

    private static final String TAG = "UxBootstrapGate";
    private static final String FILES = "/data/data/com.termux/files";
    private static final String USR = FILES + "/usr";
    /** Extraction target of {@code TermuxInstaller}; leftovers here break a fresh extract. */
    private static final String USR_STAGING = FILES + "/usr-staging";

    private UxBootstrapGate() {
    }

    public static void ensure(final Activity act) {
        if (act == null) {
            return;
        }
        try {
            if (installed()) {
                // 环境已就绪：顺手确认上游包漏声明的库（libpixman / libacl）在不在
                UxDepSetup.ensure(act);
                // 后台签到：crond 被系统回收 / 重启后不会自己回来，这里拉起来并补跑当天漏掉的
                UxSigninBoot.ensure(act);
                return;
            }
            Log.i(TAG, "bootstrap incomplete, prefix=" + lexists(USR)
                    + " staging=" + lexists(USR_STAGING));
            new Thread(new Runnable() {
                public void run() {
                    int n = wipe(USR_STAGING) + wipe(USR);
                    boolean gone = !lexists(USR) && !lexists(USR_STAGING);
                    Log.i(TAG, "wiped " + n + " entries, prefix removed=" + gone);
                    act.runOnUiThread(new Runnable() {
                        public void run() {
                            install(act);
                        }
                    });
                }
            }).start();
        } catch (Throwable t) {
            Log.e(TAG, "ensure failed", t);
        }
    }

    /** bash + pkg both present and resolvable means the extraction finished. */
    public static boolean installed() {
        return new File(USR + "/bin/bash").exists() && new File(USR + "/bin/pkg").exists();
    }

    private static void install(final Activity act) {
        try {
            Class<?> c = Class.forName("com.termux.app.TermuxInstaller");
            java.lang.reflect.Method m = c.getDeclaredMethod("setupBootstrapIfNeeded",
                    Activity.class, Runnable.class);
            m.setAccessible(true);
            m.invoke(null, act, new Runnable() {
                public void run() {
                    boolean ok = installed();
                    Log.i(TAG, "bootstrap install finished, installed=" + ok);
                    if (ok) {
                        // 刚解压出来的新 prefix：补上缺失的库，不打扰用户
                        UxDepSetup.ensure(act);
                    } else {
                        // The installer only reports through this callback, so make a failed
                        // extraction visible instead of leaving a dead prefix behind.
                        Log.e(TAG, "installer returned without a usable prefix");
                    }
                }
            });
        } catch (Throwable t) {
            Log.e(TAG, "install failed", t);
        }
    }

    // ---------------------------------------------------------------- deletion

    /**
     * Deletes {@code path} recursively without following symlinks.
     *
     * @return number of entries removed (1 for the path itself plus its children)
     */
    public static int wipe(String path) {
        try {
            File f = new File(path);
            if (!lexists(path)) {
                return 0;
            }
            int n = 1 + countChildren(f, 0);
            rmrf(path);
            return lexists(path) ? 0 : n;
        } catch (Throwable t) {
            Log.w(TAG, "wipe error " + path + ": " + t);
            return 0;
        }
    }

    /** Best-effort entry count; dangling links are counted because readdir still lists them. */
    private static int countChildren(File dir, int depth) {
        if (depth > 64 || !isRealDirectory(dir)) {
            return 0;
        }
        File[] kids = dir.listFiles();
        if (kids == null) {
            return 0;
        }
        int n = 0;
        for (int i = 0; i < kids.length; i++) {
            n += 1 + countChildren(kids[i], depth + 1);
        }
        return n;
    }

    /** True for a directory that is not a symlink, so the walk never leaves the sandbox. */
    private static boolean isRealDirectory(File f) {
        try {
            return f.isDirectory() && f.getCanonicalPath().equals(f.getAbsolutePath());
        } catch (Throwable t) {
            return false;
        }
    }

    private static void rmrf(String path) {
        try {
            String quoted = "'" + path.replace("'", "'\\''") + "'";
            Runtime.getRuntime().exec(new String[]{"/system/bin/sh", "-c", "rm -rf " + quoted})
                    .waitFor();
        } catch (Throwable t) {
            Log.w(TAG, "rm -rf failed for " + path + ": " + t);
        }
    }

    /** True if the entry itself exists, including when it is a dangling symlink. */
    public static boolean lexists(String path) {
        try {
            File f = new File(path);
            if (f.exists()) {
                return true;
            }
            File parent = f.getParentFile();
            String[] sib = parent == null ? null : parent.list();
            if (sib != null) {
                for (int i = 0; i < sib.length; i++) {
                    if (sib[i].equals(f.getName())) {
                        return true;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return false;
    }
}
