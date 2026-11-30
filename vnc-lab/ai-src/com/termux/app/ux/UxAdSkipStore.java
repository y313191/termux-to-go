package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONObject;

import java.util.StringTokenizer;

/**
 * Persisted settings and counters for the "skip splash ads" tool.
 *
 * <p>Kept in its own preferences file, separate from the auto clicker, so toggling ad skipping
 * can never disturb a recorded click script (and vice versa). Everything is stored as one JSON
 * object; reading tolerates a missing or malformed blob by falling back to defaults.
 */
public class UxAdSkipStore {

    private static final String PREFS = "ux_adskip";
    private static final String KEY = "config";

    /** Runtime configuration of the splash ad scanner. */
    public static class Config {
        /** Master switch. The scanner does nothing at all while this is false. */
        public boolean enabled = false;
        /** How long after a new window opens the scanner keeps looking for a skip button, in ms. */
        public int scanWindowMs = 8000;
        /** Delay between two scans, in ms. Higher values cost less battery. */
        public int scanIntervalMs = 400;
        /** Comma / space separated package names that must never be touched. */
        public String blacklist = "";
        /** Total number of skip buttons pressed since install. */
        public int skippedCount = 0;
        /** Package name of the last successful skip. */
        public String lastSkipPkg = "";
        /** Wall clock time of the last successful skip. */
        public long lastSkipAt = 0;

        public boolean isBlacklisted(String pkg) {
            if (pkg == null || blacklist == null) {
                return false;
            }
            StringTokenizer st = new StringTokenizer(blacklist, ",; \n\t");
            while (st.hasMoreTokens()) {
                if (pkg.equals(st.nextToken().trim())) {
                    return true;
                }
            }
            return false;
        }
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static Config load(Context c) {
        Config cfg = new Config();
        if (c == null) {
            return cfg;
        }
        try {
            String raw = prefs(c).getString(KEY, "");
            if (raw == null || raw.length() == 0) {
                return cfg;
            }
            JSONObject o = new JSONObject(raw);
            cfg.enabled = o.optBoolean("enabled", false);
            cfg.scanWindowMs = clamp(o.optInt("scanWindowMs", 8000), 1000, 30000);
            cfg.scanIntervalMs = clamp(o.optInt("scanIntervalMs", 400), 150, 3000);
            cfg.blacklist = o.optString("blacklist", "");
            cfg.skippedCount = o.optInt("skippedCount", 0);
            cfg.lastSkipPkg = o.optString("lastSkipPkg", "");
            cfg.lastSkipAt = o.optLong("lastSkipAt", 0);
        } catch (Throwable ignored) {
        }
        return cfg;
    }

    public static void save(Context c, Config cfg) {
        if (c == null || cfg == null) {
            return;
        }
        try {
            JSONObject o = new JSONObject();
            o.put("enabled", cfg.enabled);
            o.put("scanWindowMs", cfg.scanWindowMs);
            o.put("scanIntervalMs", cfg.scanIntervalMs);
            o.put("blacklist", cfg.blacklist);
            o.put("skippedCount", cfg.skippedCount);
            o.put("lastSkipPkg", cfg.lastSkipPkg);
            o.put("lastSkipAt", cfg.lastSkipAt);
            prefs(c).edit().putString(KEY, o.toString()).commit();
        } catch (Throwable ignored) {
        }
    }

    private static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }
}
