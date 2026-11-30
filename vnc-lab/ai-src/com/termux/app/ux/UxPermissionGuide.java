package com.termux.app.ux;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.NotificationManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/**
 * First-run permission onboarding.
 *
 * A full screen overlay drawn above the shell: five permission rows (files,
 * notifications, battery optimisation, overlay, accessibility) with a progress
 * bar, where each row jumps to the matching system screen. States are polled,
 * so coming back from Settings flips the row to "已开启" without any callback
 * plumbing. The accessibility row powers the later-added auto clicker.
 *
 * Shown once: the "done" flag lives in the ux_guide preferences, which means
 * clearing app data shows it again.
 */
public final class UxPermissionGuide {

    private static final String PREFS = "ux_guide";
    private static final String KEY_DONE = "done";
    private static final String TAG = "ux_guide";
    private static final int REQ_NOTIF = 0x9a01;
    private static final int REQ_STORAGE = 0x9a02;

    private static final int T_FILES = 0;
    private static final int T_NOTIF = 1;
    private static final int T_BATTERY = 2;
    private static final int T_OVERLAY = 3;
    private static final int T_ACCESS = 4;

    private UxPermissionGuide() {
    }

    /** Entry point: show the overlay only on a fresh install / cleared data. */
    public static void maybeShow(final Activity act) {
        if (act == null) {
            return;
        }
        try {
            SharedPreferences sp = act.getSharedPreferences(PREFS, 0);
            if (sp.getBoolean(KEY_DONE, false)) {
                return;
            }
            act.getWindow().getDecorView().post(new Runnable() {
                public void run() {
                    show(act);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static void show(Activity act) {
        try {
            ViewGroup root = (ViewGroup) act.getWindow().getDecorView();
            if (root.findViewWithTag(TAG) != null) {
                return;
            }
            Guide guide = new Guide(act);
            root.addView(guide, new ViewGroup.LayoutParams(-1, -1));
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------ permissions

    private static boolean storageOk(Context c) {
        try {
            if (c.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)
                    == PackageManager.PERMISSION_GRANTED) {
                return true;
            }
        } catch (Throwable ignored) {
        }
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                return Environment.isExternalStorageManager();
            } catch (Throwable ignored) {
            }
        }
        return false;
    }

    private static boolean notifOk(Context c) {
        try {
            if (Build.VERSION.SDK_INT >= 33
                    && c.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    != PackageManager.PERMISSION_GRANTED) {
                return false;
            }
            NotificationManager nm =
                    (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            return nm == null || nm.areNotificationsEnabled();
        } catch (Throwable t) {
            return true;
        }
    }

    private static boolean batteryOk(Context c) {
        try {
            PowerManager pm = (PowerManager) c.getSystemService(Context.POWER_SERVICE);
            return pm != null
                    && pm.isIgnoringBatteryOptimizations(c.getPackageName());
        } catch (Throwable t) {
            return true;
        }
    }

    private static boolean overlayOk(Context c) {
        if (Build.VERSION.SDK_INT < 23) {
            return true;
        }
        try {
            return Settings.canDrawOverlays(c);
        } catch (Throwable t) {
            return true;
        }
    }

    /** Auto clicker's accessibility service, added after the original guide. */
    private static boolean accessOk(Context c) {
        try {
            return UxClickService.isEnabled(c);
        } catch (Throwable t) {
            return false;
        }
    }

    // --------------------------------------------------------------- overlay

    static final class Guide extends FrameLayout {

        private final Activity act;
        private final boolean dark;
        private final int cBg;
        private final int cCard;
        private final int cStroke;
        private final int cText;
        private final int cDim;
        private final int cAccent;
        private final int cOk;

        private final Row[] rows = new Row[5];
        private final View[] bars = new View[2];
        private TextView progressText;
        private LinearLayout progressOuter;
        private boolean finished;

        private final Handler main = new Handler(Looper.getMainLooper());
        private final Runnable ticker = new Runnable() {
            public void run() {
                refresh();
                if (!finished && isAttachedToWindow()) {
                    main.postDelayed(this, 700);
                }
            }
        };

        Guide(Activity a) {
            super(a);
            act = a;
            setTag(TAG);
            setClickable(true);
            setFocusable(true);

            dark = (getResources().getConfiguration().uiMode
                    & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
            cBg = dark ? 0xFF0E1013 : 0xFFF5F6F9;
            cCard = dark ? 0xFF1A1D22 : 0xFFFFFFFF;
            cStroke = dark ? 0xFF2A2F36 : 0xFFE6E9EF;
            cText = dark ? 0xFFECEEF2 : 0xFF11141A;
            cDim = dark ? 0xFF98A0AC : 0xFF6C7480;
            cAccent = themeColor("uxAccent", 0xFF3D7EFF);
            cOk = dark ? 0xFF35D07F : 0xFF16A34A;

            build();
        }

        private int themeColor(String attr, int fallback) {
            try {
                int id = act.getResources().getIdentifier(attr, "attr", act.getPackageName());
                if (id == 0) {
                    return fallback;
                }
                TypedValue tv = new TypedValue();
                if (act.getTheme().resolveAttribute(id, tv, true)
                        && tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
            } catch (Throwable ignored) {
            }
            return fallback;
        }

        private int dp(float v) {
            return Math.round(v * getResources().getDisplayMetrics().density);
        }

        private int statusBar() {
            int id = getResources().getIdentifier("status_bar_height", "dimen", "android");
            return id > 0 ? getResources().getDimensionPixelSize(id) : dp(24);
        }

        private int navBar() {
            int id = getResources().getIdentifier("navigation_bar_height", "dimen", "android");
            return id > 0 ? getResources().getDimensionPixelSize(id) : dp(48);
        }

        // ------------------------------------------------------------- layout

        private void build() {
            setBackgroundColor(cBg);

            LinearLayout shell = new LinearLayout(act);
            shell.setOrientation(LinearLayout.VERTICAL);
            addView(shell, new FrameLayout.LayoutParams(-1, -1));

            ScrollView sv = new ScrollView(act);
            sv.setVerticalScrollBarEnabled(false);
            sv.setFillViewport(true);

            LinearLayout col = new LinearLayout(act);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setPadding(dp(22), statusBar() + dp(6), dp(22), dp(10));
            sv.addView(col, new FrameLayout.LayoutParams(-1, -2));
            shell.addView(sv, new LinearLayout.LayoutParams(-1, 0, 1f));

            // springs keep the block optically centred on tall screens and
            // collapse to nothing on short ones
            col.addView(new View(act), new LinearLayout.LayoutParams(-1, 0, 1f));

            // hero
            FrameLayout hero = new FrameLayout(act);
            LinearLayout.LayoutParams heroLp =
                    new LinearLayout.LayoutParams(dp(62), dp(62));
            heroLp.gravity = Gravity.START;
            col.addView(hero, heroLp);

            View halo = new View(act);
            GradientDrawable haloBg = new GradientDrawable(
                    GradientDrawable.Orientation.TL_BR,
                    new int[]{withAlpha(cAccent, dark ? 0x38 : 0x26), withAlpha(cAccent, 0x08)});
            haloBg.setShape(GradientDrawable.OVAL);
            halo.setBackground(haloBg);
            hero.addView(halo, new FrameLayout.LayoutParams(-1, -1));

            IconView glyph = new IconView(act, 5, cAccent);
            FrameLayout.LayoutParams glyphLp = new FrameLayout.LayoutParams(dp(30), dp(30));
            glyphLp.gravity = Gravity.CENTER;
            hero.addView(glyph, glyphLp);

            TextView title = new TextView(act);
            title.setText("先开启几个权限");
            title.setTextColor(cText);
            title.setTextSize(25);
            title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
            title.setLetterSpacing(-0.01f);
            col.addView(title, topLp(20));

            TextView sub = new TextView(act);
            sub.setText("文件服务、终端会话、后台任务与自动点击需要下面这些授权。\n随时可以在系统设置里改回来。");
            sub.setTextColor(cDim);
            sub.setTextSize(13.5f);
            sub.setLineSpacing(dp(4), 1f);
            col.addView(sub, topLp(9));

            // progress
            LinearLayout progRow = new LinearLayout(act);
            progRow.setOrientation(LinearLayout.HORIZONTAL);
            progRow.setGravity(Gravity.CENTER_VERTICAL);
            col.addView(progRow, topLp(20));

            progressOuter = new LinearLayout(act);
            progressOuter.setOrientation(LinearLayout.HORIZONTAL);
            progressOuter.setBackground(round(cStroke, 4));
            LinearLayout.LayoutParams trackLp = new LinearLayout.LayoutParams(0, dp(6), 1f);
            progRow.addView(progressOuter, trackLp);

            bars[0] = new View(act);
            bars[0].setBackground(round(cAccent, 4));
            bars[1] = new View(act);
            progressOuter.addView(bars[0], new LinearLayout.LayoutParams(0, -1, 0f));
            progressOuter.addView(bars[1], new LinearLayout.LayoutParams(0, -1, 4f));

            progressText = new TextView(act);
            progressText.setTextColor(cDim);
            progressText.setTextSize(12);
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(-2, -2);
            plp.setMargins(dp(12), 0, 0, 0);
            progRow.addView(progressText, plp);

            // card with the five rows
            LinearLayout card = new LinearLayout(act);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setBackground(round(cCard, 22, cStroke));
            col.addView(card, topLp(18));

            rows[T_FILES] = addRow(card, T_FILES, "文件与存储",
                    "读取相册、文档与 Download 里的文件", true);
            rows[T_NOTIF] = addRow(card, T_NOTIF, "通知",
                    "前台服务与终端会话的常驻通知", true);
            rows[T_BATTERY] = addRow(card, T_BATTERY, "后台运行",
                    "关掉电池优化，服务不被系统休眠打断", true);
            rows[T_OVERLAY] = addRow(card, T_OVERLAY, "悬浮窗",
                    "在其他应用上层显示浮层与远程画面", false);
            rows[T_ACCESS] = addRow(card, T_ACCESS, "自动点击",
                    "开启无障碍服务，用于模拟点击与悬浮控制", false);

            TextView hint = new TextView(act);
            hint.setText("授权后回到这里会自动打勾");
            hint.setTextSize(11.5f);
            hint.setGravity(Gravity.CENTER);
            hint.setTextColor(withAlpha(cDim, 0xCC));
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(-1, -2);
            hintLp.topMargin = dp(14);
            col.addView(hint, hintLp);

            col.addView(new View(act), new LinearLayout.LayoutParams(-1, 0, 1.05f));

            // ---- fixed bottom action bar ----
            View fade = new View(act);
            GradientDrawable fadeBg = new GradientDrawable(
                    GradientDrawable.Orientation.BOTTOM_TOP,
                    new int[]{cBg, withAlpha(cBg, 0)});
            fade.setBackground(fadeBg);
            shell.addView(fade, new LinearLayout.LayoutParams(-1, dp(18)));

            LinearLayout bottom = new LinearLayout(act);
            bottom.setOrientation(LinearLayout.VERTICAL);
            bottom.setBackgroundColor(cBg);
            bottom.setPadding(dp(22), dp(10), dp(22), navBar() + dp(10));
            shell.addView(bottom, new LinearLayout.LayoutParams(-1, -2));

            // primary action
            TextView go = new TextView(act);
            go.setText("开始使用");
            go.setTextSize(15.5f);
            go.setGravity(Gravity.CENTER);
            go.setTextColor(Color.WHITE);
            go.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
            GradientDrawable goBg = new GradientDrawable(
                    GradientDrawable.Orientation.LEFT_RIGHT,
                    new int[]{cAccent, blend(cAccent, Color.WHITE, 0.22f)});
            goBg.setCornerRadius(dp(16));
            go.setBackground(goBg);
            go.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    onDone();
                }
            });
            bottom.addView(go, new LinearLayout.LayoutParams(-1, dp(52)));

            TextView later = new TextView(act);
            later.setText("稍后再说");
            later.setTextSize(13);
            later.setGravity(Gravity.CENTER);
            later.setTextColor(cDim);
            later.setPadding(0, dp(12), 0, dp(10));
            later.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    onSkip();
                }
            });
            bottom.addView(later, new LinearLayout.LayoutParams(-1, -2));

            TextView tip = new TextView(act);
            tip.setText("这些权限只用于本机功能，不会上传任何数据");
            tip.setTextSize(11.5f);
            tip.setGravity(Gravity.CENTER);
            tip.setTextColor(withAlpha(cDim, 0xB0));
            bottom.addView(tip, new LinearLayout.LayoutParams(-1, -2));

            setAlpha(0f);
            setTranslationY(dp(14));
            animate().alpha(1f).translationY(0f).setDuration(280).start();
        }

        private LinearLayout.LayoutParams topLp(int top) {
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
            p.topMargin = dp(top);
            return p;
        }

        private Row addRow(LinearLayout card, final int type, String title, String desc,
                boolean essential) {
            final Row row = new Row();

            if (card.getChildCount() > 0) {
                View line = new View(act);
                line.setBackgroundColor(withAlpha(cStroke, 0xCC));
                LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(-1, Math.max(1, dp(0.7f)));
                llp.leftMargin = dp(16);
                llp.rightMargin = dp(16);
                card.addView(line, llp);
            }

            LinearLayout box = new LinearLayout(act);
            box.setOrientation(LinearLayout.HORIZONTAL);
            box.setGravity(Gravity.CENTER_VERTICAL);
            box.setPadding(dp(16), dp(17), dp(16), dp(17));
            box.setClickable(true);
            box.setBackground(pressable());
            card.addView(box, new LinearLayout.LayoutParams(-1, -2));
            row.box = box;

            IconView icon = new IconView(act, type, cAccent);
            LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(dp(40), dp(40));
            box.addView(icon, ilp);

            LinearLayout text = new LinearLayout(act);
            text.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, -2, 1f);
            tlp.setMargins(dp(13), 0, dp(10), 0);
            box.addView(text, tlp);

            TextView t = new TextView(act);
            t.setText(essential ? title : title + " · 可选");
            t.setTextColor(cText);
            t.setTextSize(14.5f);
            t.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
            text.addView(t);

            TextView d = new TextView(act);
            d.setText(desc);
            d.setTextColor(cDim);
            d.setTextSize(11.5f);
            d.setLineSpacing(dp(2), 1f);
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(-1, -2);
            dlp.topMargin = dp(3);
            text.addView(d, dlp);

            TextView state = new TextView(act);
            state.setTextSize(11.5f);
            state.setGravity(Gravity.CENTER);
            state.setPadding(dp(11), dp(5), dp(11), dp(5));
            box.addView(state, new LinearLayout.LayoutParams(-2, -2));
            row.state = state;
            row.type = type;
            row.essential = essential;

            box.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (isOk(type)) {
                        toast(titleOf(type) + " 已开启");
                        return;
                    }
                    open(type);
                }
            });
            return row;
        }

        private String titleOf(int type) {
            switch (type) {
                case T_FILES:
                    return "文件与存储";
                case T_NOTIF:
                    return "通知";
                case T_BATTERY:
                    return "后台运行";
                case T_OVERLAY:
                    return "悬浮窗";
                default:
                    return "自动点击";
            }
        }

        // ------------------------------------------------------------ visuals

        private GradientDrawable round(int color, int radiusDp) {
            GradientDrawable g = new GradientDrawable();
            g.setColor(color);
            g.setCornerRadius(dp(radiusDp));
            return g;
        }

        private GradientDrawable round(int color, int radiusDp, int strokeColor) {
            GradientDrawable g = round(color, radiusDp);
            g.setStroke(Math.max(1, dp(0.8f)), strokeColor);
            return g;
        }

        private static int withAlpha(int color, int alpha) {
            return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
        }

        private static int blend(int from, int to, float ratio) {
            int r = (int) (Color.red(from) + (Color.red(to) - Color.red(from)) * ratio);
            int g = (int) (Color.green(from) + (Color.green(to) - Color.green(from)) * ratio);
            int b = (int) (Color.blue(from) + (Color.blue(to) - Color.blue(from)) * ratio);
            return Color.rgb(r, g, b);
        }

        private android.graphics.drawable.StateListDrawable pressable() {
            android.graphics.drawable.StateListDrawable s =
                    new android.graphics.drawable.StateListDrawable();
            GradientDrawable pressed = new GradientDrawable();
            pressed.setColor(withAlpha(cAccent, dark ? 0x14 : 0x0C));
            s.addState(new int[]{android.R.attr.state_pressed}, pressed);
            s.addState(new int[]{}, new GradientDrawable());
            return s;
        }

        // ------------------------------------------------------------- state

        private boolean isOk(int type) {
            switch (type) {
                case T_FILES:
                    return storageOk(act);
                case T_NOTIF:
                    return notifOk(act);
                case T_BATTERY:
                    return batteryOk(act);
                case T_OVERLAY:
                    return overlayOk(act);
                default:
                    return accessOk(act);
            }
        }

        private int doneCount() {
            int n = 0;
            for (int i = 0; i < rows.length; i++) {
                if (rows[i] != null && isOk(rows[i].type)) {
                    n++;
                }
            }
            return n;
        }

        private void refresh() {
            int done = 0;
            for (int i = 0; i < rows.length; i++) {
                Row r = rows[i];
                if (r == null) {
                    continue;
                }
                boolean ok = isOk(r.type);
                if (ok) {
                    done++;
                }
                r.ok = ok;
                applyState(r.state, ok, r.essential);
            }
            if (progressText != null) {
                progressText.setText(done + " / " + rows.length);
            }
            if (progressOuter != null && bars[0] != null) {
                LinearLayout.LayoutParams a =
                        (LinearLayout.LayoutParams) bars[0].getLayoutParams();
                LinearLayout.LayoutParams b =
                        (LinearLayout.LayoutParams) bars[1].getLayoutParams();
                int w1 = done;
                int w2 = rows.length - done;
                if (w1 == 0) {
                    w1 = 1;
                    w2 = 0;
                    bars[0].setVisibility(INVISIBLE);
                } else {
                    bars[0].setVisibility(VISIBLE);
                }
                if (w2 == 0) {
                    w2 = 0;
                }
                a.weight = w1;
                b.weight = Math.max(0, w2);
                bars[0].setLayoutParams(a);
                bars[1].setLayoutParams(b);
            }
        }

        private void applyState(TextView v, boolean ok, boolean essential) {
            if (v == null) {
                return;
            }
            GradientDrawable g = new GradientDrawable();
            g.setCornerRadius(dp(9));
            if (ok) {
                v.setText("已开启");
                v.setTextColor(cOk);
                g.setColor(withAlpha(cOk, dark ? 0x22 : 0x16));
            } else {
                v.setText("去开启");
                v.setTextColor(cAccent);
                g.setColor(withAlpha(cAccent, dark ? 0x1E : 0x12));
                g.setStroke(Math.max(1, dp(0.8f)), withAlpha(cAccent, 0x50));
            }
            v.setBackground(g);
        }

        // ------------------------------------------------------------ actions

        private void open(int type) {
            try {
                switch (type) {
                    case T_FILES:
                        openStorage();
                        break;
                    case T_NOTIF:
                        openNotif();
                        break;
                    case T_BATTERY:
                        openBattery();
                        break;
                    case T_OVERLAY:
                        openOverlay();
                        break;
                    default:
                        UxClickService.openSettings(act);
                        break;
                }
            } catch (Throwable t) {
                toast("打不开系统设置，请手动到设置里开启");
            }
        }

        private void openStorage() {
            int target = act.getApplicationInfo().targetSdkVersion;
            if (Build.VERSION.SDK_INT >= 30 && target >= 30) {
                Intent i = new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                        Uri.parse("package:" + act.getPackageName()));
                try {
                    act.startActivity(i);
                    return;
                } catch (Throwable ignored) {
                }
                act.startActivity(new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION));
                return;
            }
            if (Build.VERSION.SDK_INT >= 23) {
                act.requestPermissions(new String[]{
                        Manifest.permission.WRITE_EXTERNAL_STORAGE,
                        Manifest.permission.READ_EXTERNAL_STORAGE}, REQ_STORAGE);
            } else {
                act.startActivity(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                        Uri.parse("package:" + act.getPackageName())));
            }
        }

        private void openNotif() {
            if (Build.VERSION.SDK_INT >= 33
                    && act.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    != PackageManager.PERMISSION_GRANTED) {
                act.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"},
                        REQ_NOTIF);
                return;
            }
            Intent i = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                    .putExtra(Settings.EXTRA_APP_PACKAGE, act.getPackageName());
            if (Build.VERSION.SDK_INT >= 26) {
                act.startActivity(i);
            } else {
                act.startActivity(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                        Uri.parse("package:" + act.getPackageName())));
            }
        }

        private void openBattery() {
            if (Build.VERSION.SDK_INT < 23) {
                return;
            }
            Intent i = new Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
                    Uri.parse("package:" + act.getPackageName()));
            try {
                act.startActivity(i);
            } catch (Throwable t) {
                act.startActivity(new Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS));
            }
        }

        private void openOverlay() {
            if (Build.VERSION.SDK_INT < 23) {
                return;
            }
            try {
                act.startActivity(new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                        Uri.parse("package:" + act.getPackageName())));
            } catch (Throwable t) {
                act.startActivity(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                        Uri.parse("package:" + act.getPackageName())));
            }
        }

        private void onDone() {
            int done = doneCount();
            if (done >= rows.length) {
                finishGuide();
                return;
            }
            new AlertDialog.Builder(act)
                    .setTitle("还有 " + (rows.length - done) + " 项未开启")
                    .setMessage("跳过的话，文件服务可能读不到手机里的文件，"
                            + "后台任务可能被系统清理，自动点击器也无法使用。")
                    .setPositiveButton("仍然开始", new DialogInterface.OnClickListener() {
                        public void onClick(DialogInterface d, int w) {
                            finishGuide();
                        }
                    })
                    .setNegativeButton("继续设置", null)
                    .show();
        }

        private void onSkip() {
            finishGuide();
        }

        private void finishGuide() {
            finished = true;
            try {
                act.getSharedPreferences(PREFS, 0).edit().putBoolean(KEY_DONE, true).apply();
            } catch (Throwable ignored) {
            }
            main.removeCallbacks(ticker);
            animate().alpha(0f).setDuration(180).withEndAction(new Runnable() {
                public void run() {
                    ViewGroup parent = (ViewGroup) getParent();
                    if (parent != null) {
                        parent.removeView(Guide.this);
                    }
                }
            }).start();
        }

        private void toast(String s) {
            Toast.makeText(act, s, Toast.LENGTH_SHORT).show();
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            refresh();
            main.postDelayed(ticker, 400);
        }

        @Override
        protected void onDetachedFromWindow() {
            main.removeCallbacks(ticker);
            super.onDetachedFromWindow();
        }
    }

    /** One row of the permission card. */
    static final class Row {
        LinearLayout box;
        TextView state;
        int type;
        boolean essential;
        boolean ok;
    }

    /**
     * Small line-art icon drawn on top of a tinted rounded square.
     * 0 folder, 1 bell, 2 battery, 3 stacked windows, 4 shield.
     */
    static final class IconView extends View {

        private final int type;
        private final int color;
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private final Path path = new Path();

        IconView(Context c, int type, int color) {
            super(c);
            this.type = type;
            this.color = color;
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setColor(color);
            fill.setStyle(Paint.Style.FILL);
            fill.setColor(color);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            float pad = w * 0.20f;

            // tinted rounded square backdrop
            Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
            bg.setColor((color & 0x00FFFFFF) | 0x1F000000);
            r.set(0, 0, w, h);
            canvas.drawRoundRect(r, w * 0.30f, w * 0.30f, bg);

            float s = (w - pad * 2) / 24f;
            canvas.save();
            canvas.translate(pad, pad);
            canvas.scale(s, s);
            stroke.setStrokeWidth(1.9f);
            stroke.setStrokeCap(Paint.Cap.ROUND);
            stroke.setStrokeJoin(Paint.Join.ROUND);

            path.reset();
            switch (type) {
                case 0: // folder
                    path.moveTo(3.5f, 8.5f);
                    path.lineTo(3.5f, 6.6f);
                    path.cubicTo(3.5f, 5.8f, 4.1f, 5.2f, 4.9f, 5.2f);
                    path.lineTo(8.6f, 5.2f);
                    path.lineTo(10.6f, 7.6f);
                    path.lineTo(19.1f, 7.6f);
                    path.cubicTo(19.9f, 7.6f, 20.5f, 8.2f, 20.5f, 9f);
                    path.lineTo(20.5f, 17.4f);
                    path.cubicTo(20.5f, 18.2f, 19.9f, 18.8f, 19.1f, 18.8f);
                    path.lineTo(4.9f, 18.8f);
                    path.cubicTo(4.1f, 18.8f, 3.5f, 18.2f, 3.5f, 17.4f);
                    path.close();
                    canvas.drawPath(path, stroke);
                    canvas.drawLine(3.5f, 10.6f, 20.5f, 10.6f, stroke);
                    break;
                case 1: // bell
                    path.moveTo(6.4f, 16.4f);
                    path.lineTo(6.4f, 11.2f);
                    path.cubicTo(6.4f, 8.1f, 8.9f, 5.6f, 12f, 5.6f);
                    path.cubicTo(15.1f, 5.6f, 17.6f, 8.1f, 17.6f, 11.2f);
                    path.lineTo(17.6f, 16.4f);
                    path.lineTo(19.3f, 18.2f);
                    path.lineTo(4.7f, 18.2f);
                    path.close();
                    canvas.drawPath(path, stroke);
                    canvas.drawCircle(12f, 20.2f, 1.5f, fill);
                    break;
                case 2: // battery
                    r.set(3.2f, 7.4f, 18.6f, 17.4f);
                    canvas.drawRoundRect(r, 2.6f, 2.6f, stroke);
                    r.set(19.4f, 10.4f, 21.2f, 14.4f);
                    canvas.drawRoundRect(r, 1.2f, 1.2f, fill);
                    r.set(6f, 10.2f, 15.6f, 14.6f);
                    canvas.drawRoundRect(r, 1.4f, 1.4f, fill);
                    break;
                case 3: // stacked windows
                    r.set(3.4f, 5.4f, 15.4f, 15.4f);
                    canvas.drawRoundRect(r, 2.4f, 2.4f, stroke);
                    r.set(8.6f, 9.6f, 20.6f, 19.6f);
                    canvas.drawRoundRect(r, 2.4f, 2.4f, stroke);
                    break;
                case 4: // tap target (auto clicker)
                    canvas.drawCircle(10f, 10f, 6.2f, stroke);
                    canvas.drawCircle(10f, 10f, 2.1f, fill);
                    path.moveTo(14.6f, 14.6f);
                    path.lineTo(20.2f, 20.2f);
                    canvas.drawPath(path, stroke);
                    break;
                default: // shield + check (hero)
                    path.moveTo(12f, 3.6f);
                    path.lineTo(19.4f, 6.4f);
                    path.lineTo(19.4f, 11.6f);
                    path.cubicTo(19.4f, 16.2f, 16.2f, 19.4f, 12f, 20.6f);
                    path.cubicTo(7.8f, 19.4f, 4.6f, 16.2f, 4.6f, 11.6f);
                    path.lineTo(4.6f, 6.4f);
                    path.close();
                    canvas.drawPath(path, stroke);
                    path.reset();
                    path.moveTo(8.8f, 12.2f);
                    path.lineTo(11.2f, 14.6f);
                    path.lineTo(15.4f, 10f);
                    canvas.drawPath(path, stroke);
                    break;
            }
            canvas.restore();
        }
    }
}
