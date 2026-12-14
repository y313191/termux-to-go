package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/** Persisted .ovpn profiles. Credentials are never written here - they live only in the
 * Intent that starts the service and in the service's memory for that one session. */
public final class UxVpnProfileStore {

    public static final class Profile {
        public final String name;
        public final String config;

        public Profile(String name, String config) {
            this.name = name;
            this.config = config;
        }
    }

    private static final String PREFS = "ux_vpn_profiles";
    private static final String KEY_LIST = "list";
    private static final String KEY_ACTIVE = "active";

    private UxVpnProfileStore() {
    }

    private static SharedPreferences p(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static List<Profile> all(Context c) {
        List<Profile> out = new ArrayList<>();
        try {
            String raw = p(c).getString(KEY_LIST, "");
            if (raw == null || raw.isEmpty()) {
                return out;
            }
            JSONArray arr = new JSONArray(raw);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.getJSONObject(i);
                String name = o.optString("name", "");
                String config = o.optString("config", "");
                if (!name.isEmpty() && !config.isEmpty()) {
                    out.add(new Profile(name, config));
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    public static void save(Context c, String name, String config) {
        try {
            List<Profile> list = all(c);
            for (int i = 0; i < list.size(); i++) {
                if (list.get(i).name.equals(name)) {
                    list.remove(i);
                    break;
                }
            }
            list.add(new Profile(name, config));
            write(c, list);
            if (active(c) == null) {
                setActive(c, name);
            }
        } catch (Throwable ignored) {
        }
    }

    public static void remove(Context c, String name) {
        try {
            List<Profile> list = all(c);
            for (int i = list.size() - 1; i >= 0; i--) {
                if (list.get(i).name.equals(name)) {
                    list.remove(i);
                }
            }
            write(c, list);
            if (name.equals(active(c))) {
                setActive(c, list.isEmpty() ? null : list.get(0).name);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void write(Context c, List<Profile> list) {
        try {
            JSONArray arr = new JSONArray();
            for (Profile p : list) {
                JSONObject o = new JSONObject();
                o.put("name", p.name);
                o.put("config", p.config);
                arr.put(o);
            }
            p(c).edit().putString(KEY_LIST, arr.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    public static String active(Context c) {
        try {
            String s = p(c).getString(KEY_ACTIVE, "");
            return s == null || s.isEmpty() ? null : s;
        } catch (Throwable t) {
            return null;
        }
    }

    public static void setActive(Context c, String name) {
        try {
            if (name == null) {
                p(c).edit().remove(KEY_ACTIVE).apply();
            } else {
                p(c).edit().putString(KEY_ACTIVE, name).apply();
            }
        } catch (Throwable ignored) {
        }
    }

    public static Profile find(Context c, String name) {
        if (name == null) {
            return null;
        }
        for (Profile p : all(c)) {
            if (p.name.equals(name)) {
                return p;
            }
        }
        return null;
    }
}
