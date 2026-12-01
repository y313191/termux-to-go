package com.termux.app.ux;

import android.content.Context;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;

import android.util.Log;

/**
 * Ships a default Termux look (extra key row, neon palette, font) inside the
 * APK and restores it whenever {@code ~/.termux} is incomplete — which is
 * exactly what happens after "clear app data".
 *
 * Existing files are never overwritten, so anything the user edits inside the
 * terminal survives app upgrades.
 */
public final class DefaultTermuxConfig {

    private static final String ASSET_DIR = "termux_defaults";
    private static final String[] FILES = {
            "termux.properties", "colors.properties", "font.ttf"
    };

    private static final String TAG = "TgDefaults";
    private static volatile boolean sDone = false;

    private DefaultTermuxConfig() {
    }

    /** Copy any missing default file into ~/.termux. Safe to call on every start. */
    public static void installIfNeeded(Context ctx) {
        if (ctx == null) {
            return;
        }
        // 进程启动时就确认一遍「上游包漏声明的库」是否齐全（库齐时只是一次 File.exists）
        UxDepSetup.ensure(ctx);
        // 后台签到兜底：crond 不在就拉起来，并补跑今天还没成功的任务（内部 30 分钟节流）
        UxSigninBoot.ensure(ctx);
        if (sDone) {
            return;
        }
        try {
            File home = homeDir(ctx);
            log(ctx, "home=" + (home == null ? "null" : home.getAbsolutePath()));
            if (home == null) {
                return;
            }
            if (!home.isDirectory() && !home.mkdirs()) {
                log(ctx, "mkdir home failed");
                return;
            }
            File dir = new File(home, ".termux");
            if (!dir.isDirectory() && !dir.mkdirs()) {
                log(ctx, "mkdir .termux failed");
                return;
            }
            boolean allPresent = true;
            for (int i = 0; i < FILES.length; i++) {
                File out = new File(dir, FILES[i]);
                if (out.isFile() && out.length() > 0) {
                    continue;
                }
                allPresent = false;
                boolean ok = copy(ctx, ASSET_DIR + "/" + FILES[i], out);
                log(ctx, "copy " + FILES[i] + " -> " + ok + " len=" + out.length());
            }
            sDone = allPresent;
        } catch (Throwable t) {
            log(ctx, "install failed: " + t);
        }
    }

    private static void log(Context ctx, String msg) {
        try {
            Log.i(TAG, msg);
            Context c = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
            File f = new File(c.getFilesDir(), "termux-defaults.log");
            FileOutputStream os = new FileOutputStream(f, true);
            os.write((msg + "\n").getBytes("UTF-8"));
            os.close();
        } catch (Throwable ignored) {
        }
    }

    /** Overwrite everything with the shipped defaults (user triggered). */
    public static boolean restore(Context ctx) {
        if (ctx == null) {
            return false;
        }
        boolean ok = true;
        try {
            File home = homeDir(ctx);
            if (home == null) {
                return false;
            }
            File dir = new File(home, ".termux");
            if (!dir.isDirectory() && !dir.mkdirs()) {
                return false;
            }
            for (int i = 0; i < FILES.length; i++) {
                if (!copy(ctx, ASSET_DIR + "/" + FILES[i], new File(dir, FILES[i]))) {
                    ok = false;
                }
            }
        } catch (Throwable t) {
            ok = false;
        }
        return ok;
    }

    /** True when ~/.termux already holds all three default files. */
    public static boolean installed(Context ctx) {
        try {
            File home = homeDir(ctx);
            if (home == null) {
                return false;
            }
            File dir = new File(home, ".termux");
            for (int i = 0; i < FILES.length; i++) {
                File f = new File(dir, FILES[i]);
                if (!f.isFile() || f.length() <= 0) {
                    return false;
                }
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static File homeDir(Context ctx) {
        try {
            Context c = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
            File files = c.getFilesDir();
            if (files == null) {
                return null;
            }
            // Termux layout: <data>/files/usr, <data>/files/home
            return new File(files, "home");
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean copy(Context ctx, String asset, File out) {
        InputStream in = null;
        FileOutputStream os = null;
        File tmp = null;
        try {
            in = ctx.getAssets().open(asset);
            tmp = new File(out.getAbsolutePath() + ".tmp");
            os = new FileOutputStream(tmp);
            byte[] buf = new byte[16 * 1024];
            int n;
            while ((n = in.read(buf)) > 0) {
                os.write(buf, 0, n);
            }
            os.flush();
            os.close();
            os = null;
            if (out.exists() && !out.delete()) {
                return false;
            }
            return tmp.renameTo(out);
        } catch (Throwable t) {
            return false;
        } finally {
            try {
                if (in != null) {
                    in.close();
                }
            } catch (Throwable ignored) {
            }
            try {
                if (os != null) {
                    os.close();
                }
            } catch (Throwable ignored) {
            }
            if (tmp != null && tmp.exists() && !out.exists()) {
                tmp.delete();
            }
        }
    }
}
