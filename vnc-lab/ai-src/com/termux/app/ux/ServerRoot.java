package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import java.io.File;

/**
 * Root directory selector for the embedded web / FTP servers.
 *
 * Each service keeps its own root, so the web server can expose phone shared
 * storage while the FTP server exposes the Termux home directory at the same
 * time. Two modes per service: shared storage ("/storage/emulated/0") and the
 * Termux home directory ("/data/data/com.termux/files/home").
 */
public final class ServerRoot {

    public static final int MODE_STORAGE = 0;
    public static final int MODE_TERMUX = 1;

    /** Service ids used to keep the two roots apart. */
    public static final int SVC_WEB = 0;
    public static final int SVC_FTP = 1;

    private static final String PREFS = "filesvc";
    private static final String KEY_WEB = "root_mode_web";
    private static final String KEY_FTP = "root_mode_ftp";
    /** Legacy shared key, used as the fallback for a first run after upgrade. */
    private static final String KEY_OLD = "root_mode";

    private static Context sCtx;
    private static volatile int sWeb = MODE_STORAGE;
    private static volatile int sFtp = MODE_STORAGE;
    private static volatile boolean sLoaded = false;

    private ServerRoot() {
    }

    private static String key(int svc) {
        return svc == SVC_FTP ? KEY_FTP : KEY_WEB;
    }

    /** Bind an app context and load the persisted modes once. */
    public static synchronized void init(Context ctx) {
        if (ctx == null) {
            return;
        }
        sCtx = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
        if (sLoaded) {
            return;
        }
        try {
            SharedPreferences p = sCtx.getSharedPreferences(PREFS, 0);
            int fallback = p.getInt(KEY_OLD, MODE_STORAGE);
            sWeb = p.getInt(KEY_WEB, fallback);
            sFtp = p.getInt(KEY_FTP, fallback);
        } catch (Throwable ignored) {
        }
        sLoaded = true;
    }

    private static int clamp(int m) {
        return m == MODE_TERMUX ? MODE_TERMUX : MODE_STORAGE;
    }

    /** App context bound by {@link #init(Context)}, may be null before the UI starts. */
    public static Context context() {
        return sCtx;
    }

    /** Current mode of one service. */
    public static int mode(int svc) {
        return svc == SVC_FTP ? sFtp : sWeb;
    }

    /** Persist a new mode for one service (does not restart the server). */
    public static void setMode(Context ctx, int svc, int m) {
        if (ctx != null) {
            init(ctx);
        }
        int v = clamp(m);
        if (svc == SVC_FTP) {
            sFtp = v;
        } else {
            sWeb = v;
        }
        if (sCtx != null) {
            try {
                sCtx.getSharedPreferences(PREFS, 0).edit().putInt(key(svc), v).apply();
            } catch (Throwable ignored) {
            }
        }
    }

    /** Root directory for one service. */
    public static File resolveFor(int svc) {
        return resolve(mode(svc));
    }

    public static File resolve(int mode) {
        if (mode == MODE_TERMUX) {
            File home = termuxHome();
            if (home != null && home.canRead()) {
                return home;
            }
        }
        File r = new File("/storage/emulated/0");
        if (!r.canRead()) {
            r = new File("/sdcard");
        }
        return r;
    }

    /** True when the Termux home directory really exists and is readable. */
    public static boolean termuxAvailable() {
        File h = termuxHome();
        return h != null && h.canRead();
    }

    /**
     * Locate the Termux home directory. The app runs inside its own data
     * directory, so the private path is directly readable without root.
     */
    public static File termuxHome() {
        if (sCtx != null) {
            try {
                File filesDir = sCtx.getFilesDir();
                if (filesDir != null) {
                    // Termux layout: <data>/files/home (not <data>/home)
                    File home = new File(filesDir, "home");
                    if (home.isDirectory()) {
                        return home;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        String[] candidates = {
                "/data/data/com.termux/files/home",
                "/data/user/0/com.termux/files/home",
                "/data/data/com.termux/files",
        };
        for (String c : candidates) {
            File f = new File(c);
            if (f.isDirectory()) {
                return f;
            }
        }
        return null;
    }

    /** Breadcrumb label for one service root. */
    public static String labelFor(int svc) {
        return label(mode(svc));
    }

    public static String label(int mode) {
        return mode == MODE_TERMUX ? "Termux 主目录" : "内部存储";
    }
}
