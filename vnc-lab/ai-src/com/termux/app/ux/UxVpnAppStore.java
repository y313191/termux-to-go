package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/**
 * Per-app VPN selection. This is Android-specific state, not part of the .ovpn profile, so it
 * lives in its own prefs file keyed by profile name.
 *
 * <p>Modes: {@code all} (default), {@code allow} (only listed apps go through the tunnel),
 * {@code exclude} (listed apps bypass it).
 */
public final class UxVpnAppStore {

    public static final String MODE_ALL = "all";
    public static final String MODE_ALLOW = "allow";
    public static final String MODE_EXCLUDE = "exclude";

    private static final String PREFS = "ux_vpn_apps";

    private UxVpnAppStore() {
    }

    private static SharedPreferences p(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** Mode for the currently active profile (single-profile scope keeps the UI simple). */
    public static String mode(Context c) {
        try {
            String m = p(c).getString("mode", MODE_ALL);
            return m == null ? MODE_ALL : m;
        } catch (Throwable t) {
            return MODE_ALL;
        }
    }

    public static void setMode(Context c, String mode) {
        try {
            p(c).edit().putString("mode", mode == null ? MODE_ALL : mode).apply();
        } catch (Throwable ignored) {
        }
    }

    public static Set<String> apps(Context c) {
        try {
            Set<String> s = p(c).getStringSet("apps", null);
            return s == null ? Collections.<String>emptySet() : new HashSet<>(s);
        } catch (Throwable t) {
            return Collections.emptySet();
        }
    }

    public static void setApps(Context c, Set<String> packages) {
        try {
            Set<String> copy = packages == null
                    ? new HashSet<String>() : new HashSet<>(packages);
            p(c).edit().putStringSet("apps", copy).apply();
        } catch (Throwable ignored) {
        }
    }
}
