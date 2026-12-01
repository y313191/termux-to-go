package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/**
 * Storage for the "smart" recorder: a task is a list of steps that locate their target by
 * widget instead of by pixel.
 *
 * <p>Why this exists next to {@link UxClickStore}: the classic clicker records raw coordinates
 * and replays raw coordinates, so it breaks as soon as the target app loads slower than the
 * recording, moves a button, or shows a popup over the spot that was recorded. A smart task
 * records the clicked widget (resource id, text, content description, class, window) and, at
 * playback time, waits for that widget to appear and clicks it through the accessibility API.
 *
 * <p>The two stores are deliberately separate: the data shapes have nothing in common, and
 * keeping them apart means an old clicker recording can never be misread as a smart task.
 */
public class UxSmartStore {

    /** Tap a widget (or fall back to its recorded coordinates). */
    public static final int TYPE_CLICK = 0;
    /** Swipe from (x, y) to (x2, y2) in {@link Step#dur} ms. */
    public static final int TYPE_SWIPE = 1;
    /** Do nothing for {@link Step#delay} ms. */
    public static final int TYPE_WAIT = 2;
    /** Press the system back button. */
    public static final int TYPE_BACK = 3;

    private static final String PREFS = "uxsmart";
    private static final String KEY_TASKS = "tasks";
    private static final String KEY_SETTINGS = "settings";

    /**
     * One recorded action.
     *
     * <p>{@code viewId} / {@code text} / {@code desc} / {@code cls} are the widget fingerprint
     * taken at record time; any of them may be empty, that is why matching falls back from the
     * most specific one to the next. {@code win} pins the step to a window (package + window
     * class): clicking the "签到" entry on the home page and the "签到" button on the next page
     * produce the same text, so the window is what tells them apart.
     */
    public static class Step {
        public int type = TYPE_CLICK;
        public String pkg = "";
        public String win = "";
        public String viewId = "";
        public String text = "";
        public String desc = "";
        public String cls = "";
        /** Target centre in screen pixels; also the fallback tap point. */
        public int x;
        public int y;
        /** Swipe end point and duration. */
        public int x2;
        public int y2;
        public int dur = 300;
        /** Wait before running this step, measured from the previous one. */
        public int delay = 400;
        /** How long to wait for the widget / window; 0 = use the task default. */
        public int timeout;

        public Step() {
        }

        public Step(int type) {
            this.type = type;
        }

        /** Human readable one-liner for the UI: "点击 签到", "滑动 ↓ 300ms", "等待 2s". */
        public String describe() {
            if (type == TYPE_SWIPE) {
                String dir = Math.abs(y2 - y) >= Math.abs(x2 - x)
                        ? (y2 < y ? "↑" : "↓") : (x2 < x ? "←" : "→");
                return "滑动 " + dir + " " + dur + "ms";
            }
            if (type == TYPE_WAIT) {
                return "等待 " + (delay >= 1000 ? (delay / 1000f) + "s" : delay + "ms");
            }
            if (type == TYPE_BACK) {
                return "返回";
            }
            String name = firstNonEmpty(text, desc, shortId(viewId), cls, "坐标");
            return "点击 " + name;
        }

        /** Compact selector summary, shown in the step list. */
        public String selector() {
            if (type == TYPE_SWIPE) {
                return "(" + x + "," + y + ") → (" + x2 + "," + y2 + ")";
            }
            if (type == TYPE_WAIT || type == TYPE_BACK) {
                return "";
            }
            StringBuilder sb = new StringBuilder();
            if (viewId != null && viewId.length() > 0) {
                sb.append(viewId);
            }
            if (text != null && text.length() > 0) {
                if (sb.length() > 0) {
                    sb.append(" · ");
                }
                sb.append('"').append(text).append('"');
            }
            if (sb.length() == 0 && desc != null && desc.length() > 0) {
                sb.append(desc);
            }
            if (sb.length() == 0) {
                sb.append('(').append(x).append(',').append(y).append(')');
            }
            return sb.toString();
        }

        private static String shortId(String id) {
            if (id == null || id.length() == 0) {
                return "";
            }
            int slash = id.indexOf('/');
            return slash >= 0 && slash + 1 < id.length() ? id.substring(slash + 1) : id;
        }
    }

    public static class Task {
        public long id;
        public String name = "";
        /** Package the task was recorded in; used to order the windows we look into. */
        public String pkg = "";
        public final List<Step> steps = new ArrayList<Step>();
        /** When the widget cannot be found, tap the recorded point instead of aborting. */
        public boolean fallbackCoord = true;
        /** Default wait for a widget or a window change, in ms. */
        public int timeout = 6000;

        public int clicks() {
            int n = 0;
            for (Step s : steps) {
                if (s.type == TYPE_CLICK) {
                    n++;
                }
            }
            return n;
        }

        public int swipes() {
            int n = 0;
            for (Step s : steps) {
                if (s.type == TYPE_SWIPE) {
                    n++;
                }
            }
            return n;
        }

        public String summary() {
            StringBuilder sb = new StringBuilder();
            sb.append(steps.size()).append(" 步");
            if (swipes() > 0) {
                sb.append(" · ").append(swipes()).append(" 滑动");
            }
            if (pkg != null && pkg.length() > 0) {
                sb.append(" · ").append(pkg);
            }
            return sb.toString();
        }
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static List<Task> load(Context c) {
        List<Task> out = new ArrayList<Task>();
        try {
            String raw = prefs(c).getString(KEY_TASKS, "[]");
            JSONArray arr = new JSONArray(raw);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) {
                    continue;
                }
                Task t = fromJson(o);
                if (t != null && !t.steps.isEmpty()) {
                    out.add(t);
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    public static void saveAll(Context c, List<Task> list) {
        try {
            JSONArray arr = new JSONArray();
            for (Task t : list) {
                arr.put(toJson(t));
            }
            prefs(c).edit().putString(KEY_TASKS, arr.toString()).commit();
        } catch (Throwable ignored) {
        }
    }

    public static void add(Context c, Task t) {
        List<Task> all = load(c);
        all.add(0, t);
        saveAll(c, all);
    }

    public static void update(Context c, Task t) {
        List<Task> all = load(c);
        for (int i = 0; i < all.size(); i++) {
            if (all.get(i).id == t.id) {
                all.set(i, t);
                saveAll(c, all);
                return;
            }
        }
        all.add(0, t);
        saveAll(c, all);
    }

    public static void remove(Context c, long id) {
        List<Task> all = load(c);
        for (int i = 0; i < all.size(); i++) {
            if (all.get(i).id == id) {
                all.remove(i);
                break;
            }
        }
        saveAll(c, all);
    }

    public static Task find(Context c, long id) {
        for (Task t : load(c)) {
            if (t.id == id) {
                return t;
            }
        }
        return null;
    }

    public static Task copyOf(Task src) {
        return fromJson(toJson(src));
    }

    // ------------------------------------------------------------------ json

    public static JSONObject toJson(Task t) {
        JSONObject o = new JSONObject();
        try {
            o.put("id", t.id);
            o.put("name", t.name);
            o.put("pkg", t.pkg);
            o.put("fallback", t.fallbackCoord);
            o.put("timeout", t.timeout);
            JSONArray arr = new JSONArray();
            for (Step s : t.steps) {
                JSONObject so = new JSONObject();
                so.put("type", s.type);
                so.put("pkg", s.pkg);
                so.put("win", s.win);
                so.put("viewId", s.viewId);
                so.put("text", s.text);
                so.put("desc", s.desc);
                so.put("cls", s.cls);
                so.put("x", s.x);
                so.put("y", s.y);
                so.put("x2", s.x2);
                so.put("y2", s.y2);
                so.put("dur", s.dur);
                so.put("delay", s.delay);
                so.put("timeout", s.timeout);
                arr.put(so);
            }
            o.put("steps", arr);
        } catch (Throwable ignored) {
        }
        return o;
    }

    public static Task fromJson(JSONObject o) {
        if (o == null) {
            return null;
        }
        try {
            Task t = new Task();
            t.id = o.optLong("id", 0);
            t.name = o.optString("name", "");
            t.pkg = o.optString("pkg", "");
            t.fallbackCoord = o.optBoolean("fallback", true);
            t.timeout = o.optInt("timeout", 6000);
            JSONArray arr = o.optJSONArray("steps");
            if (arr != null) {
                for (int i = 0; i < arr.length(); i++) {
                    JSONObject so = arr.optJSONObject(i);
                    if (so == null) {
                        continue;
                    }
                    Step s = new Step();
                    s.type = so.optInt("type", TYPE_CLICK);
                    s.pkg = so.optString("pkg", "");
                    s.win = so.optString("win", "");
                    s.viewId = so.optString("viewId", "");
                    s.text = so.optString("text", "");
                    s.desc = so.optString("desc", "");
                    s.cls = so.optString("cls", "");
                    s.x = so.optInt("x", 0);
                    s.y = so.optInt("y", 0);
                    s.x2 = so.optInt("x2", 0);
                    s.y2 = so.optInt("y2", 0);
                    s.dur = so.optInt("dur", 300);
                    s.delay = so.optInt("delay", 400);
                    s.timeout = so.optInt("timeout", 0);
                    t.steps.add(s);
                }
            }
            return t;
        } catch (Throwable ignored) {
            return null;
        }
    }

    static String firstNonEmpty(String... vals) {
        for (String v : vals) {
            if (v != null && v.trim().length() > 0) {
                return v.trim();
            }
        }
        return "";
    }
}
