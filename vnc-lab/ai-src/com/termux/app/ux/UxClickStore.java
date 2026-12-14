package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/**
 * Storage for auto-clicker scripts.
 *
 * <p>A script is one recorded pass over the screen: an ordered list of points, where every point
 * carries the delay (ms) that was measured between the previous tap and this one. Replaying the
 * same delays reproduces the recorded rhythm instead of a fixed interval.
 *
 * <p>Everything lives in one JSON array inside the app private preferences, so a recording
 * survives an app restart and no storage permission is needed.
 */
public class UxClickStore {

    private static final String PREFS = "uxclick";
    private static final String KEY = "scripts";
    private static final String KEY_SETTINGS = "settings";

    /**
     * Persisted UI state of the floating controller: the single point interval (in ms), whether the
     * loop is endless, how many rounds to play, which config is selected and where the draggable
     * marker sits on screen.
     */
    public static class Settings {
        /** Interval between two single point clicks, in ms. */
        public long intervalMs = 1000;
        /** True when the user picked "ms" as the displayed unit, false for "s". */
        public boolean unitIsMs = false;
        /**
         * True = the single point loop never ends, false = it stops after
         * {@link #singleLoopCount} clicks.
         *
         * <p>The single point loop has its own fields on purpose: sharing one pair with the
         * config playback made the two modes overwrite each other, so a "play 10 rounds"
         * setting in the multi point mode silently turned the single point loop into a
         * 10 click run.
         */
        public boolean singleLoopForever = true;
        /** Number of clicks when {@link #singleLoopForever} is false. */
        public int singleLoopCount = 10;
        /** True = the config playback never ends, false = it plays {@link #loopCount} rounds. */
        public boolean loopForever = true;
        /** Number of rounds when {@link #loopForever} is false. */
        public int loopCount = 10;
        /** Id of the config used by config mode, 0 = none. */
        public long selectedConfigId = 0;
        /** Marker centre in screen pixels. */
        public int markerX = -1;
        public int markerY = -1;

        /**
         * Whether the blue target circle (single point mode) is shown. Users can tuck it away
         * from the menu when they don't need to see the click target.
         */
        public boolean showMarker = true;
        /**
         * Menu window position. {@code menuX} is the inset of the window's right edge from the
         * screen's right edge (0 = flush, positive = further left), matching WindowManager's
         * TOP|END anchor. {@code menuY} is the top edge in screen pixels, -1 = centred.
         */
        public int menuX = 0;
        public int menuY = -1;
        /**
         * Which mode the controller is in: {@link UxClickOverlay#MODE_SINGLE} repeats one
         * click at the marker, {@link UxClickOverlay#MODE_MULTI} replays a recorded config.
         */
        public int mode = UxClickOverlay.MODE_SINGLE;
    }

    public static class Point {
        /** A single tap at (x, y). */
        public static final int TYPE_TAP = 0;
        /** A drag from (x, y) to (ex, ey) taking {@link #dur} ms. */
        public static final int TYPE_SWIPE = 1;

        public int x;
        public int y;
        public int d;
        public int type = TYPE_TAP;
        /** Swipe end point; ignored for taps. */
        public int ex;
        public int ey;
        /** Swipe duration in ms; ignored for taps. */
        public int dur = 300;

        /**
         * Optional dense trajectory of a swipe: flat [x0,y0,x1,y1,...] in absolute screen pixels,
         * sampled while the finger moved (including {@link android.view.MotionEvent} historical
         * points). When present the replay draws a smooth curve through these points instead of a
         * straight line, which is what makes a recorded gesture look natural instead of stiff.
         *
         * <p>Null when the recording came from an older build or the finger barely moved, in which
         * case replay falls back to the straight {@code (x,y)->(ex,ey)} line. Keeping it nullable
         * and only writing it when non-empty means old scripts stay byte-identical and a downgrade
         * still reads them.
         */
        public int[] trail;

        /**
         * Optional multi-finger trajectory: one flat [x,y,...] array per pointer. Only used by
         * multi-touch sweeps; a single-finger swipe uses {@link #trail} instead. Null = single
         * finger. Replay dispatches one stroke per entry, all starting at the same time.
         */
        public int[][] multiTrail;

        public Point(int x, int y, int d) {
            this.x = x;
            this.y = y;
            this.d = d;
        }

        public Point(int x, int y, int d, int type, int ex, int ey, int dur) {
            this(x, y, d);
            this.type = type;
            this.ex = ex;
            this.ey = ey;
            this.dur = dur;
        }

        public boolean isSwipe() {
            return type == TYPE_SWIPE;
        }

        /** True when a dense single-finger trajectory is available for this swipe. */
        public boolean hasTrail() {
            return trail != null && trail.length >= 4;
        }

        /** True when this point is a multi-finger sweep with at least two captured fingers. */
        public boolean hasMultiTrail() {
            return multiTrail != null && multiTrail.length >= 2;
        }
    }

    public static class Script {
        public long id;
        public String name = "";
        public int w;
        public int h;
        public final List<Point> points = new ArrayList<Point>();

        public int totalDelay() {
            int sum = 0;
            for (Point p : points) {
                sum += p.d;
            }
            return sum;
        }

        public int swipes() {
            int n = 0;
            for (Point p : points) {
                if (p.isSwipe()) {
                    n++;
                }
            }
            return n;
        }

        /** Rough wall clock duration of one loop, in ms (delay + gesture time per point). */
        public int duration() {
            int gestures = 0;
            for (Point p : points) {
                gestures += p.isSwipe() ? p.dur : UxClickService.TAP_MS;
            }
            return totalDelay() + gestures;
        }
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static List<Script> load(Context c) {
        List<Script> out = new ArrayList<Script>();
        String raw;
        try {
            raw = prefs(c).getString(KEY, "[]");
        } catch (Throwable t) {
            return out;
        }
        try {
            JSONArray arr = new JSONArray(raw);
            for (int i = 0; i < arr.length(); i++) {
                Object el = arr.opt(i);
                Script s = null;
                if (el instanceof JSONObject) {
                    s = fromJson((JSONObject) el);
                } else if (el instanceof String) {
                    // Files written by an older build stored the script as a nested JSON
                    // string. Read that too, otherwise those recordings would be lost.
                    try {
                        s = fromJson(new JSONObject((String) el));
                    } catch (Throwable ignored) {
                    }
                }
                if (s != null && !s.points.isEmpty()) {
                    out.add(s);
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    public static void saveAll(Context c, List<Script> list) {
        JSONArray arr = new JSONArray();
        try {
            for (Script s : list) {
                // Must be put as an object. Putting the serialized string would wrap every
                // script in an extra layer of quotes, and load() reads the elements with
                // optJSONObject(), which returns null for a plain string. The scripts would
                // then be written to disk but never read back.
                arr.put(new JSONObject(toJson(s)));
            }
            // commit() instead of apply(): the recording must survive even if the process is
            // killed right afterwards, and saving happens rarely enough for the synchronous
            // write to not matter.
            prefs(c).edit().putString(KEY, arr.toString()).commit();
        } catch (Throwable ignored) {
        }
    }

    public static void add(Context c, Script s) {
        List<Script> all = load(c);
        all.add(0, s);
        saveAll(c, all);
    }

    public static void remove(Context c, long id) {
        List<Script> all = load(c);
        for (int i = 0; i < all.size(); i++) {
            if (all.get(i).id == id) {
                all.remove(i);
                break;
            }
        }
        saveAll(c, all);
    }

    public static void rename(Context c, long id, String name) {
        List<Script> all = load(c);
        for (Script s : all) {
            if (s.id == id) {
                s.name = name;
                break;
            }
        }
        saveAll(c, all);
    }

    /** Find one config by id, or null. */
    public static Script find(Context c, long id) {
        for (Script s : load(c)) {
            if (s.id == id) {
                return s;
            }
        }
        return null;
    }

    /** Load the persisted floating controller settings. */
    public static Settings loadSettings(Context c) {
        Settings s = new Settings();
        try {
            String raw = prefs(c).getString(KEY_SETTINGS, "");
            if (raw == null || raw.length() == 0) {
                return s;
            }
            JSONObject o = new JSONObject(raw);
            s.intervalMs = o.optLong("intervalMs", 1000);
            s.unitIsMs = o.optBoolean("unitIsMs", false);
            s.singleLoopForever = o.optBoolean("singleLoopForever", true);
            s.singleLoopCount = o.optInt("singleLoopCount", 10);
            s.loopForever = o.optBoolean("loopForever", true);
            s.loopCount = o.optInt("loopCount", 10);
            s.selectedConfigId = o.optLong("selectedConfigId", 0);
            s.markerX = o.optInt("markerX", -1);
            s.markerY = o.optInt("markerY", -1);
            s.showMarker = o.optBoolean("showMarker", true);
            s.menuX = o.optInt("menuX", 0);
            s.menuY = o.optInt("menuY", -1);
            s.mode = o.optInt("mode", UxClickOverlay.MODE_SINGLE);
        } catch (Throwable ignored) {
        }
        return s;
    }

    /** Persist the floating controller settings. */
    public static void saveSettings(Context c, Settings s) {
        try {
            JSONObject o = new JSONObject();
            o.put("intervalMs", s.intervalMs);
            o.put("unitIsMs", s.unitIsMs);
            o.put("singleLoopForever", s.singleLoopForever);
            o.put("singleLoopCount", s.singleLoopCount);
            o.put("loopForever", s.loopForever);
            o.put("loopCount", s.loopCount);
            o.put("selectedConfigId", s.selectedConfigId);
            o.put("markerX", s.markerX);
            o.put("markerY", s.markerY);
            o.put("showMarker", s.showMarker);
            o.put("menuX", s.menuX);
            o.put("menuY", s.menuY);
            o.put("mode", s.mode);
            prefs(c).edit().putString(KEY_SETTINGS, o.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    public static String toJson(Script s) {
        try {
            JSONObject o = new JSONObject();
            o.put("id", s.id);
            o.put("name", s.name);
            o.put("w", s.w);
            o.put("h", s.h);
            JSONArray pts = new JSONArray();
            for (Point p : s.points) {
                JSONObject po = new JSONObject();
                po.put("x", p.x);
                po.put("y", p.y);
                po.put("d", p.d);
                if (p.type != Point.TYPE_TAP) {
                    // Only written when not a plain tap, so recordings from older builds stay
                    // byte-identical and a downgrade still reads them.
                    po.put("t", p.type);
                    po.put("ex", p.ex);
                    po.put("ey", p.ey);
                    po.put("dur", p.dur);
                }
                // Dense trajectory, only when captured. Old scripts have no such field and replay
                // as a straight line, exactly like before.
                if (p.hasTrail()) {
                    JSONArray tr = new JSONArray();
                    for (int v : p.trail) {
                        tr.put(v);
                    }
                    po.put("trail", tr);
                }
                if (p.hasMultiTrail()) {
                    JSONArray mt = new JSONArray();
                    for (int[] finger : p.multiTrail) {
                        JSONArray fa = new JSONArray();
                        for (int v : finger) {
                            fa.put(v);
                        }
                        mt.put(fa);
                    }
                    po.put("mt", mt);
                }
                pts.put(po);
            }
            o.put("points", pts);
            return o.toString();
        } catch (Throwable t) {
            return "{}";
        }
    }

    public static Script fromJson(JSONObject o) {
        if (o == null) {
            return null;
        }
        Script s = new Script();
        s.id = o.optLong("id", 0);
        s.name = o.optString("name", "");
        s.w = o.optInt("w", 0);
        s.h = o.optInt("h", 0);
        JSONArray pts = o.optJSONArray("points");
        if (pts != null) {
            for (int i = 0; i < pts.length(); i++) {
                JSONObject po = pts.optJSONObject(i);
                if (po == null) {
                    continue;
                }
                Point p = new Point(po.optInt("x", 0), po.optInt("y", 0), po.optInt("d", 300),
                        po.optInt("t", Point.TYPE_TAP), po.optInt("ex", 0), po.optInt("ey", 0),
                        po.optInt("dur", 300));
                JSONArray tr = po.optJSONArray("trail");
                if (tr != null && tr.length() >= 4) {
                    int[] arr = new int[tr.length()];
                    for (int k = 0; k < arr.length; k++) {
                        arr[k] = tr.optInt(k, 0);
                    }
                    p.trail = arr;
                }
                JSONArray mt = po.optJSONArray("mt");
                if (mt != null && mt.length() >= 2) {
                    int[][] fingers = new int[mt.length()][];
                    boolean ok = true;
                    for (int k = 0; k < mt.length(); k++) {
                        JSONArray fa = mt.optJSONArray(k);
                        if (fa == null || fa.length() < 4) {
                            ok = false;
                            break;
                        }
                        int[] arr = new int[fa.length()];
                        for (int j = 0; j < arr.length; j++) {
                            arr[j] = fa.optInt(j, 0);
                        }
                        fingers[k] = arr;
                    }
                    if (ok) {
                        p.multiTrail = fingers;
                    }
                }
                s.points.add(p);
            }
        }
        return s;
    }

    public static Script copyOf(Script src) {
        return fromJson(toJsonObject(src));
    }

    private static JSONObject toJsonObject(Script s) {
        try {
            return new JSONObject(toJson(s));
        } catch (Throwable t) {
            return new JSONObject();
        }
    }
}
