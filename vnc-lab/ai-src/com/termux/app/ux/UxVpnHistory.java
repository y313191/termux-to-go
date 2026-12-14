package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Rolling record of finished VPN sessions, plus all-time totals.
 *
 * <p>Each finished session is stored as one line: {@code start|end|in|out|profile}. Only the
 * most recent {@link #MAX} sessions are kept; all-time totals are accumulated separately so
 * dropping old rows never loses the grand total.
 */
public final class UxVpnHistory {

    private static final String PREFS = "ux_vpn_history";
    private static final String KEY_LIST = "list";
    private static final String KEY_TOTAL_IN = "total_in";
    private static final String KEY_TOTAL_OUT = "total_out";
    private static final String KEY_COUNT = "count";
    private static final int MAX = 60;

    private UxVpnHistory() {
    }

    private static SharedPreferences p(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static final class Session {
        public final long start;
        public final long end;
        public final long in;
        public final long out;
        public final String profile;

        Session(long start, long end, long in, long out, String profile) {
            this.start = start;
            this.end = end;
            this.in = in;
            this.out = out;
            this.profile = profile == null ? "" : profile;
        }

        /** Duration in seconds, never negative. */
        public long seconds() {
            long d = (end - start) / 1000L;
            return d < 0 ? 0 : d;
        }
    }

    /** Append a finished session and fold it into the running totals. */
    public static void record(Context c, String profile, long start, long end, long in, long out) {
        if (in <= 0 && out <= 0) {
            return;
        }
        try {
            SharedPreferences sp = p(c);
            List<Session> list = parse(sp.getString(KEY_LIST, ""));
            list.add(new Session(start, end, in, out, profile));
            while (list.size() > MAX) {
                list.remove(0);
            }
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < list.size(); i++) {
                Session s = list.get(i);
                sb.append(s.start).append('|').append(s.end).append('|')
                        .append(s.in).append('|').append(s.out).append('|')
                        .append(s.profile.replace('|', '/')).append('\n');
            }
            sp.edit()
                    .putString(KEY_LIST, sb.toString())
                    .putLong(KEY_TOTAL_IN, sp.getLong(KEY_TOTAL_IN, 0L) + in)
                    .putLong(KEY_TOTAL_OUT, sp.getLong(KEY_TOTAL_OUT, 0L) + out)
                    .putInt(KEY_COUNT, sp.getInt(KEY_COUNT, 0) + 1)
                    .apply();
        } catch (Throwable ignored) {
        }
    }

    /** Most recent sessions first. */
    public static List<Session> recent(Context c) {
        List<Session> list = parse(p(c).getString(KEY_LIST, ""));
        List<Session> out = new ArrayList<>(list.size());
        for (int i = list.size() - 1; i >= 0; i--) {
            out.add(list.get(i));
        }
        return out;
    }

    /** @return {@code {totalIn, totalOut, sessionCount}} */
    public static long[] totals(Context c) {
        try {
            SharedPreferences sp = p(c);
            return new long[]{sp.getLong(KEY_TOTAL_IN, 0L), sp.getLong(KEY_TOTAL_OUT, 0L),
                    sp.getInt(KEY_COUNT, 0)};
        } catch (Throwable t) {
            return new long[]{0L, 0L, 0L};
        }
    }

    public static void clear(Context c) {
        try {
            p(c).edit().remove(KEY_LIST).remove(KEY_TOTAL_IN)
                    .remove(KEY_TOTAL_OUT).remove(KEY_COUNT).apply();
        } catch (Throwable ignored) {
        }
    }

    /** "12-14 17:05" style stamp, compact enough for a list row. */
    public static String stamp(long millis) {
        try {
            return new SimpleDateFormat("MM-dd HH:mm", Locale.getDefault())
                    .format(new Date(millis));
        } catch (Throwable t) {
            return "";
        }
    }

    /** "3分12秒" / "48秒" / "1小时04分". */
    public static String duration(long seconds) {
        if (seconds < 60) {
            return seconds + "秒";
        }
        long m = seconds / 60;
        long s = seconds % 60;
        if (m < 60) {
            return m + "分" + (s < 10 ? "0" + s : String.valueOf(s)) + "秒";
        }
        long h = m / 60;
        long mm = m % 60;
        return h + "小时" + (mm < 10 ? "0" + mm : String.valueOf(mm)) + "分";
    }

    private static List<Session> parse(String raw) {
        List<Session> list = new ArrayList<>();
        if (raw == null || raw.isEmpty()) {
            return list;
        }
        for (String line : raw.split("\n")) {
            if (line == null || line.trim().isEmpty()) {
                continue;
            }
            String[] parts = line.split("\\|", 5);
            if (parts.length < 4) {
                continue;
            }
            try {
                long start = Long.parseLong(parts[0]);
                long end = Long.parseLong(parts[1]);
                long in = Long.parseLong(parts[2]);
                long out = Long.parseLong(parts[3]);
                String profile = parts.length > 4 ? parts[4] : "";
                list.add(new Session(start, end, in, out, profile));
            } catch (Throwable ignored) {
            }
        }
        return list;
    }
}
