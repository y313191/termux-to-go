package com.termux.app.ux;

import android.animation.ValueAnimator;
import android.app.ActivityManager;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.StatFs;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.FileReader;
import java.util.Locale;

/**
 * Home page dashboard: three rings for storage, memory and CPU usage.
 * Lives inside the "ux_home_dashboard" container of ux_page_home.xml and
 * refreshes itself while visible.
 */
public final class HomeDashboardView extends LinearLayout {

    private static final long REFRESH_MS = 1000L;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable tick = new Runnable() {
        public void run() {
            if (!running) {
                return;
            }
            try {
                if (isShown()) {
                    sample();
                }
            } catch (Throwable t) {
                log("sample error: " + t);
            }
            // Always reschedule: the loop must never die on an exception.
            handler.postDelayed(this, REFRESH_MS);
        }
    };

    private boolean running;
    private long prevTotal = -1;
    private long prevIdle = -1;
    private float smoothedCpu = -1f;
    private double[] prevTisSum;
    private double[] prevTisWeighted;
    private int tickCount;
    private int logBudget = 60;

    /** Append a diagnostic line to files/dash.log (bounded size). */
    private void log(String msg) {
        try {
            if (logBudget <= 0) {
                return;
            }
            logBudget--;
            java.io.File f = new java.io.File(getContext().getFilesDir(), "dash.log");
            if (f.length() > 96 * 1024) {
                //noinspection ResultOfMethodCallIgnored
                f.delete();
            }
            java.io.FileWriter w = new java.io.FileWriter(f, true);
            try {
                w.write(new java.text.SimpleDateFormat("HH:mm:ss", Locale.US)
                        .format(new java.util.Date()) + " " + msg + "\n");
            } finally {
                w.close();
            }
        } catch (Throwable ignored) {
        }
    }

    private Ring storageRing;
    private Ring memRing;
    private Ring cpuRing;
    private TextView storageLabel;
    private TextView memLabel;
    private TextView cpuLabel;

    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;

    /** Attach the dashboard into the placeholder container, once. */
    public static void install(View pageRoot) {
        try {
            Context ctx = pageRoot.getContext();
            int id = ctx.getResources().getIdentifier("ux_home_dashboard", "id", ctx.getPackageName());
            if (id == 0) {
                return;
            }
            View host = pageRoot.findViewById(id);
            if (!(host instanceof ViewGroup)) {
                return;
            }
            ViewGroup g = (ViewGroup) host;
            if (g.getChildCount() > 0) {
                return;
            }
            HomeDashboardView v = new HomeDashboardView(ctx);
            g.addView(v, new LinearLayout.LayoutParams(-1, -2));
            // Start right away: shell page containers may stay GONE/VISIBLE in
            // ways that never deliver a visibility callback to us.
            v.log("install ok, start loop");
            v.start();
            v.playEnter();
        } catch (Throwable ignored) {
        }
    }

    /** Gentle card entrance so the dashboard does not pop in abruptly. */
    private void playEnter() {
        try {
            setAlpha(0f);
            setScaleX(0.97f);
            setScaleY(0.97f);
            setTranslationY(dp(10));
            animate()
                    .alpha(1f)
                    .scaleX(1f)
                    .scaleY(1f)
                    .translationY(0f)
                    .setStartDelay(80L)
                    .setDuration(420)
                    .setInterpolator(new DecelerateInterpolator(1.4f))
                    .start();
        } catch (Throwable ignored) {
        }
    }

    public HomeDashboardView(Context ctx) {
        super(ctx);
        setOrientation(VERTICAL);
        resolveTheme();
        buildUi();
    }

    private boolean systemDark() {
        return (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
    }

    private int themeColor(String attrName, int fallback) {
        try {
            String pkg = getContext().getPackageName();
            int attrId = getResources().getIdentifier(attrName, "attr", pkg);
            if (attrId == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (getContext().getTheme().resolveAttribute(attrId, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private void resolveTheme() {
        boolean dark = systemDark();
        cardBg = themeColor("uxSurface", dark ? 0xFF1C1E22 : 0xFFFFFFFF);
        stroke = themeColor("uxDivider", dark ? 0xFF2A2D33 : 0xFFE9EBEF);
        textMain = themeColor("uxText", dark ? 0xFFE6E8EA : 0xFF16181D);
        textDim = themeColor("uxTextSecondary", dark ? 0xFF9AA0AA : 0xFF7C8698);
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }

    private void buildUi() {
        removeAllViews();
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(cardBg);
        bg.setCornerRadius(dp(16));
        bg.setStroke(dp(1), stroke);
        setBackground(bg);
        setPadding(dp(8), dp(16), dp(8), dp(14));

        LinearLayout row = new LinearLayout(getContext());
        row.setOrientation(HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);

        int trackColor = (textDim & 0x00FFFFFF) | 0x33000000;

        storageRing = new Ring(getContext());
        storageRing.setColors(0xFF3D7EFF, trackColor, textMain);
        memRing = new Ring(getContext());
        memRing.setColors(0xFFFF9F43, trackColor, textMain);
        cpuRing = new Ring(getContext());
        cpuRing.setColors(0xFF26C6A6, trackColor, textMain);

        storageLabel = column(row, storageRing, "存储 --");
        memLabel = column(row, memRing, "内存 --");
        cpuLabel = column(row, cpuRing, "CPU --");

        addView(row, new LinearLayout.LayoutParams(-1, -2));
    }

    private TextView column(LinearLayout row, Ring ring, String label) {
        LinearLayout col = new LinearLayout(getContext());
        col.setOrientation(VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        col.addView(ring, new LinearLayout.LayoutParams(dp(84), dp(84)));
        TextView t = new TextView(getContext());
        t.setText(label);
        t.setTextSize(12);
        t.setTextColor(textDim);
        t.setGravity(Gravity.CENTER);
        t.setSingleLine(true);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(8);
        col.addView(t, lp);
        row.addView(col, new LinearLayout.LayoutParams(0, -2, 1f));
        return t;
    }

    // ---------------- sampling ----------------

    private void sample() {
        tickCount++;
        boolean verbose = tickCount <= 6;
        if (verbose) {
            log("tick#" + tickCount + " shown=" + isShown());
        }
        sampleStorage();
        sampleMemory();
        sampleCpu(verbose);
    }

    private void sampleStorage() {
        try {
            StatFs sf = new StatFs(Environment.getDataDirectory().getPath());
            long total = sf.getBlockCountLong() * sf.getBlockSizeLong();
            long free = sf.getAvailableBlocksLong() * sf.getBlockSizeLong();
            long used = total - free;
            if (total <= 0) {
                return;
            }
            float f = used * 1f / total;
            storageRing.setFraction(f);
            storageLabel.setText("存储 " + gb(used) + "/" + gb(total));
        } catch (Throwable ignored) {
        }
    }

    private void sampleMemory() {
        try {
            ActivityManager am = (ActivityManager) getContext().getSystemService(Context.ACTIVITY_SERVICE);
            if (am == null) {
                return;
            }
            ActivityManager.MemoryInfo mi = new ActivityManager.MemoryInfo();
            am.getMemoryInfo(mi);
            long total = mi.totalMem;
            long used = total - mi.availMem;
            if (total <= 0) {
                return;
            }
            memRing.setFraction(used * 1f / total);
            memLabel.setText("内存 " + gb(used) + "/" + gb(total));
        } catch (Throwable ignored) {
        }
    }

    private void sampleCpu(boolean verbose) {
        int cores = Runtime.getRuntime().availableProcessors();
        Float statUsage = readProcStatUsage(verbose);
        float usage;
        if (statUsage != null) {
            usage = statUsage;
        } else {
            float tis = readTimeInStateUsage(verbose);
            if (tis < 0f) {
                tis = readFreqUsage(verbose);
            }
            if (tis < 0f) {
                cpuLabel.setText("CPU " + cores + " 核");
                return;
            }
            usage = tis;
        }
        if (smoothedCpu < 0f) {
            smoothedCpu = usage;
        } else {
            smoothedCpu = smoothedCpu * 0.5f + usage * 0.5f;
        }
        cpuRing.setFraction(smoothedCpu, true);
        cpuLabel.setText("CPU " + cores + " 核");
    }

    /**
     * Average core clock between two samples, derived from the kernel residency
     * histogram (cpufreq/stats/time_in_state). Far steadier than the instant
     * scaling_cur_freq value. Returns -1 when no baseline exists yet.
     */
    private float readTimeInStateUsage(boolean verbose) {
        int n = Runtime.getRuntime().availableProcessors();
        if (prevTisSum == null || prevTisSum.length < n) {
            prevTisSum = new double[n];
            prevTisWeighted = new double[n];
        }
        double acc = 0;
        int counted = 0;
        for (int i = 0; i < n; i++) {
            String base = "/sys/devices/system/cpu/cpu" + i + "/cpufreq/";
            long max = readLong(base + "cpuinfo_max_freq");
            long min = readLong(base + "cpuinfo_min_freq");
            if (max <= 0 || max <= min) {
                continue;
            }
            long sumTicks = 0;
            double weighted = 0;
            BufferedReader r = null;
            try {
                r = new BufferedReader(new FileReader(base + "stats/time_in_state"));
                String line;
                while ((line = r.readLine()) != null) {
                    line = line.trim();
                    if (line.length() == 0) {
                        continue;
                    }
                    int sp = line.indexOf(' ');
                    if (sp <= 0) {
                        continue;
                    }
                    try {
                        long f = Long.parseLong(line.substring(0, sp).trim());
                        long t = Long.parseLong(line.substring(sp + 1).trim());
                        sumTicks += t;
                        weighted += (double) f * t;
                    } catch (NumberFormatException ignored) {
                    }
                }
            } catch (Throwable ignored) {
            } finally {
                if (r != null) {
                    try {
                        r.close();
                    } catch (Throwable ignored) {
                    }
                }
            }
            if (sumTicks <= 0) {
                continue;
            }
            double dSum = sumTicks - prevTisSum[i];
            double dW = weighted - prevTisWeighted[i];
            prevTisSum[i] = sumTicks;
            prevTisWeighted[i] = weighted;
            if (dSum <= 0 || dW <= 0) {
                continue;
            }
            double avgFreq = dW / dSum;
            float ratio = (float) ((avgFreq - min) / (double) (max - min));
            if (ratio < 0f) {
                ratio = 0f;
            }
            if (ratio > 1f) {
                ratio = 1f;
            }
            acc += ratio;
            counted++;
        }
        if (counted == 0) {
            return -1f;
        }
        float usage = (float) (acc / counted);
        if (verbose) {
            log("cpu(tis) cores=" + counted + " usage="
                    + String.format(Locale.US, "%.3f", usage));
        }
        return usage;
    }

    /**
     * System wide CPU usage from /proc/stat. Returns null when the kernel does
     * not allow app access (Android 14+ blocks it) or when no baseline exists.
     */
    private Float readProcStatUsage(boolean verbose) {
        BufferedReader r = null;
        try {
            r = new BufferedReader(new FileReader("/proc/stat"));
            String line = r.readLine();
            if (line == null || !line.startsWith("cpu")) {
                return null;
            }
            String[] parts = line.trim().split("\\s+");
            long total = 0;
            long idle = 0;
            for (int i = 1; i < parts.length; i++) {
                try {
                    long v = Long.parseLong(parts[i]);
                    total += v;
                    if (i == 4 || i == 5) {
                        idle += v;
                    }
                } catch (NumberFormatException ignored) {
                }
            }
            if (total <= 0) {
                return null;
            }
            if (prevTotal <= 0) {
                prevTotal = total;
                prevIdle = idle;
                return null;
            }
            long dTotal = total - prevTotal;
            long dIdle = idle - prevIdle;
            prevTotal = total;
            prevIdle = idle;
            if (dTotal <= 0) {
                return null;
            }
            float usage = 1f - (dIdle * 1f / dTotal);
            if (usage < 0f) {
                usage = 0f;
            }
            if (usage > 1f) {
                usage = 1f;
            }
            if (verbose) {
                log("cpu(stat) dTotal=" + dTotal + " dIdle=" + dIdle
                        + " usage=" + String.format(Locale.US, "%.3f", usage));
            }
            return usage;
        } catch (Throwable t) {
            if (verbose) {
                log("cpu(stat) unavailable: " + t);
            }
            return null;
        } finally {
            if (r != null) {
                try {
                    r.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    /**
     * Fallback: estimate load from each core's live clock against its rated
     * min/max. Works on Android 14+ where /proc/stat is unreadable.
     */
    private float readFreqUsage(boolean verbose) {
        int n = Runtime.getRuntime().availableProcessors();
        float sum = 0f;
        int counted = 0;
        for (int i = 0; i < n; i++) {
            String base = "/sys/devices/system/cpu/cpu" + i + "/cpufreq/";
            long cur = readLong(base + "scaling_cur_freq");
            long max = readLong(base + "cpuinfo_max_freq");
            long min = readLong(base + "cpuinfo_min_freq");
            if (cur <= 0 || max <= 0 || max <= min) {
                continue;
            }
            if (min < 0) {
                min = 0;
            }
            float ratio = (cur - min) * 1f / (max - min);
            if (ratio < 0f) {
                ratio = 0f;
            }
            if (ratio > 1f) {
                ratio = 1f;
            }
            sum += ratio;
            counted++;
        }
        if (counted == 0) {
            if (verbose) {
                log("cpu(freq) no readable core");
            }
            return -1f;
        }
        float usage = sum / counted;
        if (verbose) {
            log("cpu(freq) cores=" + counted + " usage="
                    + String.format(Locale.US, "%.3f", usage));
        }
        return usage;
    }

    private long readLong(String path) {
        BufferedReader r = null;
        try {
            r = new BufferedReader(new FileReader(path));
            String s = r.readLine();
            if (s == null) {
                return -1;
            }
            return Long.parseLong(s.trim());
        } catch (Throwable ignored) {
            return -1;
        } finally {
            if (r != null) {
                try {
                    r.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private String gb(long bytes) {
        double v = bytes / 1024.0 / 1024.0 / 1024.0;
        if (v >= 100) {
            return String.format(Locale.US, "%.0f", v);
        }
        if (v >= 10) {
            return String.format(Locale.US, "%.0f", v);
        }
        return String.format(Locale.US, "%.1f", v);
    }

    // ---------------- lifecycle ----------------

    private void start() {
        if (running) {
            return;
        }
        running = true;
        handler.removeCallbacks(tick);
        handler.post(tick);
    }

    private void stop() {
        running = false;
        handler.removeCallbacks(tick);
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        start();
    }

    @Override
    protected void onDetachedFromWindow() {
        stop();
        if (storageRing != null) {
            storageRing.cancelAnim();
        }
        if (memRing != null) {
            memRing.cancelAnim();
        }
        if (cpuRing != null) {
            cpuRing.cancelAnim();
        }
        super.onDetachedFromWindow();
    }

    @Override
    protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        if (visibility == VISIBLE) {
            start();
        }
    }

    @Override
    protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        if (visibility == VISIBLE) {
            start();
        }
    }

    /** Donut gauge with the percentage in the middle. */
    private static final class Ring extends View {

        private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint progPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF oval = new RectF();

        private float fraction;
        private float target;
        private ValueAnimator animator;
        private int color = 0xFF3D7EFF;
        private int trackColor = 0x33000000;
        private int textColor = 0xFFFFFFFF;

        Ring(Context ctx) {
            super(ctx);
            trackPaint.setStyle(Paint.Style.STROKE);
            trackPaint.setStrokeCap(Paint.Cap.BUTT);
            progPaint.setStyle(Paint.Style.STROKE);
            progPaint.setStrokeCap(Paint.Cap.ROUND);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        }

        void setColors(int c, int track, int text) {
            color = c;
            trackColor = track;
            textColor = text;
            trackPaint.setColor(trackColor);
            progPaint.setColor(color);
            textPaint.setColor(textColor);
            invalidate();
        }

        void setFraction(float f) {
            setFraction(f, false);
        }

        /**
         * Eases the arc (and the number in the middle) from the current value to
         * the new one instead of jumping, so the dashboard never looks frozen.
         */
        void setFraction(float f, boolean force) {
            if (f < 0f) {
                f = 0f;
            }
            if (f > 1f) {
                f = 1f;
            }
            if (Math.abs(f - target) < (force ? 0.0008f : 0.002f)) {
                return;
            }
            target = f;
            if (animator != null) {
                animator.cancel();
            }
            animator = ValueAnimator.ofFloat(fraction, f);
            animator.setDuration(620);
            animator.setInterpolator(new DecelerateInterpolator(1.6f));
            animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                public void onAnimationUpdate(ValueAnimator a) {
                    Object v = a.getAnimatedValue();
                    if (v instanceof Float) {
                        fraction = (Float) v;
                        invalidate();
                    }
                }
            });
            animator.start();
        }

        void cancelAnim() {
            if (animator != null) {
                animator.cancel();
                animator = null;
            }
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int w = MeasureSpec.getSize(widthMeasureSpec);
            int h = MeasureSpec.getSize(heightMeasureSpec);
            int size = Math.min(w, h);
            if (size <= 0) {
                size = (int) (84 * getResources().getDisplayMetrics().density);
            }
            setMeasuredDimension(size, size);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int size = Math.min(getWidth(), getHeight());
            if (size <= 0) {
                return;
            }
            float stroke = size * 0.105f;
            if (stroke < 1f) {
                stroke = 1f;
            }
            trackPaint.setStrokeWidth(stroke);
            progPaint.setStrokeWidth(stroke);
            float pad = stroke / 2f + size * 0.03f;
            oval.set(pad, pad, size - pad, size - pad);

            canvas.drawArc(oval, 0f, 360f, false, trackPaint);
            if (fraction > 0.005f) {
                canvas.drawArc(oval, -90f, 360f * fraction, false, progPaint);
            }

            textPaint.setTextSize(size * 0.24f);
            String t;
            if (fraction >= 0.0045f && fraction < 0.01f) {
                t = "<1%";
            } else {
                t = Math.round(fraction * 100) + "%";
            }
            textPaint.setTextSize(t.length() >= 4 ? size * 0.2f : size * 0.24f);
            float baseline = size / 2f - (textPaint.descent() + textPaint.ascent()) / 2f;
            canvas.drawText(t, size / 2f, baseline, textPaint);
        }
    }
}
