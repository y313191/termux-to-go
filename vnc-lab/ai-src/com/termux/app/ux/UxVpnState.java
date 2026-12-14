package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import java.util.Locale;

/**
 * Shared state between {@link UxVpnService}, the notification and the UI page.
 * Plain SharedPreferences is enough here: all writes are small strings/longs and the UI polls
 * once a second while visible.
 */
public final class UxVpnState {

    public static final String OFF = "off";
    public static final String CONNECTING = "connecting";
    public static final String ON = "on";
    public static final String ERROR = "error";

    private static final String PREFS = "ux_vpn_state";

    private UxVpnState() {
    }

    private static SharedPreferences p(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static void set(Context c, String state, String message, String profile) {
        try {
            p(c).edit()
                    .putString("state", state)
                    .putString("message", message == null ? "" : message)
                    .putString("profile", profile == null ? "" : profile)
                    .putLong("time", System.currentTimeMillis())
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    public static String state(Context c) {
        try {
            String s = p(c).getString("state", OFF);
            return s == null ? OFF : s;
        } catch (Throwable t) {
            return OFF;
        }
    }

    public static String message(Context c) {
        try {
            String s = p(c).getString("message", "");
            return s == null ? "" : s;
        } catch (Throwable t) {
            return "";
        }
    }

    public static String profile(Context c) {
        try {
            String s = p(c).getString("profile", "");
            return s == null ? "" : s;
        } catch (Throwable t) {
            return "";
        }
    }

    public static long time(Context c) {
        try {
            return p(c).getLong("time", 0L);
        } catch (Throwable t) {
            return 0L;
        }
    }

    public static void setTraffic(Context c, long in, long out, long packets) {
        try {
            p(c).edit().putLong("in", in).putLong("out", out).putLong("packets", packets).apply();
        } catch (Throwable ignored) {
        }
    }

    public static long bytesIn(Context c) {
        try {
            return p(c).getLong("in", 0L);
        } catch (Throwable t) {
            return 0L;
        }
    }

    public static long bytesOut(Context c) {
        try {
            return p(c).getLong("out", 0L);
        } catch (Throwable t) {
            return 0L;
        }
    }

    /** Append one engine log line; keep the last 200 to bound memory/prefs size. */
    public static void log(Context c, String line) {
        if (line == null || line.trim().isEmpty()) {
            return;
        }
        try {
            String text = line.trim();
            if (text.length() > 500) {
                text = text.substring(0, 500) + "…";
            }
            SharedPreferences sp = p(c);
            String old = sp.getString("log", "");
            StringBuilder sb = new StringBuilder();
            if (old != null && !old.isEmpty()) {
                String[] lines = old.split("\n");
                int from = Math.max(0, lines.length - 199);
                for (int i = from; i < lines.length; i++) {
                    sb.append(lines[i]).append('\n');
                }
            }
            sb.append(text).append('\n');
            sp.edit().putString("log", sb.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    public static String logs(Context c) {
        try {
            String s = p(c).getString("log", "");
            return s == null ? "" : s;
        } catch (Throwable t) {
            return "";
        }
    }

    public static void clearLogs(Context c) {
        try {
            p(c).edit().putString("log", "").apply();
        } catch (Throwable ignored) {
        }
    }

    public static String formatBytes(long b) {
        if (b < 1024L) {
            return b + " B";
        }
        if (b < 1024L * 1024L) {
            return String.format(Locale.ROOT, "%.1f KB", b / 1024.0);
        }
        return String.format(Locale.ROOT, "%.1f MB", b / (1024.0 * 1024.0));
    }
}
