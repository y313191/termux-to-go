package com.termux.app.ux;

import android.app.Dialog;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Picks which installed apps the tunnel applies to (per-app VPN). */
public final class UxAppPicker {

    private final UxShellActivity activity;
    private final Set<String> selected;
    private final Runnable onDone;
    private Dialog dialog;
    private TextView counter;

    private UxAppPicker(UxShellActivity activity, Runnable onDone) {
        this.activity = activity;
        this.selected = new HashSet<>(UxVpnAppStore.apps(activity));
        this.onDone = onDone;
    }

    public static void open(UxShellActivity activity, Runnable onDone) {
        new UxAppPicker(activity, onDone).show();
    }

    private void show() {
        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(UxTokens.BG);
        // Same status-bar inset as the editor: without it the top bar sits under the status bar
        // and the "完成" button becomes hard to hit.
        int statusBar = 0;
        int sid = activity.getResources().getIdentifier("status_bar_height", "dimen", "android");
        if (sid > 0) {
            statusBar = activity.getResources().getDimensionPixelSize(sid);
        }
        root.setPadding(0, statusBar, 0, 0);

        LinearLayout bar = new LinearLayout(activity);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(UxTokens.SURFACE);
        bar.setPadding(dp(14), 0, dp(14), 0);

        counter = new TextView(activity);
        counter.setTextSize(UxTokens.FS_BODY);
        counter.setTextColor(UxTokens.INK);
        bar.addView(counter, new LinearLayout.LayoutParams(0, -1, 1f));

        TextView done = new TextView(activity);
        done.setText("完成");
        done.setTextSize(UxTokens.FS_BODY);
        done.setTextColor(UxTokens.INK);
        done.setGravity(Gravity.CENTER);
        done.setPadding(dp(16), 0, 0, 0);
        done.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxVpnAppStore.setApps(activity, selected);
                dialog.dismiss();
                if (onDone != null) {
                    onDone.run();
                }
            }
        });
        bar.addView(done, new LinearLayout.LayoutParams(-2, -1));
        root.addView(bar, new LinearLayout.LayoutParams(-1, dp(56)));

        ScrollView scroll = new ScrollView(activity);
        LinearLayout list = new LinearLayout(activity);
        list.setOrientation(LinearLayout.VERTICAL);
        list.setPadding(dp(12), dp(8), dp(12), dp(28));
        scroll.addView(list, new ScrollView.LayoutParams(-1, -2));
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1f));

        for (ApplicationInfo info : installed()) {
            list.addView(row(info));
        }
        updateCounter();

        dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setContentView(root);
        dialog.show();
        Window w = dialog.getWindow();
        if (w != null) {
            w.setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.MATCH_PARENT);
            w.setBackgroundDrawable(new ColorDrawable(UxTokens.BG));
        }
    }

    private View row(final ApplicationInfo info) {
        final String pkg = info.packageName;
        final CharSequence label = safeLabel(info);

        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.VERTICAL);
        row.setBackground(UxTokens.solid(activity, UxTokens.SURFACE, UxTokens.RADIUS_CTL));
        row.setPadding(dp(14), dp(12), dp(14), dp(12));
        row.setClickable(true);

        final TextView name = new TextView(activity);
        name.setText(label);
        name.setTextSize(UxTokens.FS_BODY);
        name.setTextColor(UxTokens.INK);
        row.addView(name, new LinearLayout.LayoutParams(-1, -2));

        TextView sub = new TextView(activity);
        sub.setText(pkg);
        sub.setTextSize(UxTokens.FS_SMALL);
        sub.setTextColor(UxTokens.MUTED);
        sub.setPadding(0, dp(3), 0, 0);
        row.addView(sub, new LinearLayout.LayoutParams(-1, -2));

        final boolean[] on = {selected.contains(pkg)};
        paint(row, name, on[0]);
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                on[0] = !on[0];
                if (on[0]) {
                    selected.add(pkg);
                } else {
                    selected.remove(pkg);
                }
                paint((LinearLayout) v, name, on[0]);
                updateCounter();
            }
        });

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = dp(6);
        row.setLayoutParams(lp);
        return row;
    }

    private void paint(LinearLayout row, TextView name, boolean on) {
        row.setBackground(on
                ? UxTokens.solid(activity, UxTokens.SURFACE_2, UxTokens.RADIUS_CTL)
                : UxTokens.solid(activity, UxTokens.SURFACE, UxTokens.RADIUS_CTL));
        name.setTextColor(on ? UxTokens.INK : UxTokens.INK_2);
        name.setTypeface(on ? UxTokens.titleFace() : null);
    }

    private void updateCounter() {
        if (counter != null) {
            counter.setText("已选 " + selected.size() + " 个应用");
        }
    }

    private CharSequence safeLabel(ApplicationInfo info) {
        try {
            return info.loadLabel(activity.getPackageManager());
        } catch (Throwable t) {
            return info.packageName;
        }
    }

    private List<ApplicationInfo> installed() {
        List<ApplicationInfo> out = new ArrayList<>();
        try {
            PackageManager pm = activity.getPackageManager();
            for (ApplicationInfo info : pm.getInstalledApplications(0)) {
                out.add(info);
            }
            Collections.sort(out, new Comparator<ApplicationInfo>() {
                @Override
                public int compare(ApplicationInfo a, ApplicationInfo b) {
                    return safeLabel(a).toString().compareToIgnoreCase(safeLabel(b).toString());
                }
            });
        } catch (Throwable ignored) {
        }
        return out;
    }

    private int dp(int v) {
        return Math.round(v * activity.getResources().getDisplayMetrics().density);
    }
}
