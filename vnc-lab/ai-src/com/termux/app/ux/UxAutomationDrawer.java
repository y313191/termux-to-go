package com.termux.app.ux;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;

/**
 * Replacement for Termux's session drawer: the app already switches sessions from the bottom tab
 * bar, so this panel hosts the automation entry points instead.
 *
 * <p>Contents: one tile that opens {@link UxLinuxActivity} and a live list of installed rootfs
 * containers — tapping a container jumps straight into it, long pressing offers rebuild / delete.
 * The list is rebuilt from {@code ~/.suroot} every time the drawer is inflated and whenever the
 * user taps 刷新, so a container installed from the GUI shows up immediately.
 */
public class UxAutomationDrawer extends ScrollView {

    private static final String SUROOT = ".suroot";

    private int textMain;
    private int textDim;
    private int accent;
    private int surface;
    private int stroke;

    private LinearLayout content;
    private LinearLayout listBox;
    private TextView countLabel;

    public UxAutomationDrawer(Context context) {
        super(context);
        init();
    }

    public UxAutomationDrawer(Context context, AttributeSet attrs) {
        super(context, attrs);
        init();
    }

    public UxAutomationDrawer(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        init();
    }

    // ------------------------------------------------------------------ build

    private void init() {
        resolveTheme();
        setVerticalScrollBarEnabled(false);
        setFillViewport(false);

        content = new LinearLayout(getContext());
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(12), dp(4), dp(12), dp(16));
        addView(content, new ViewGroup.LayoutParams(-1, -2));

        // ---- title row
        LinearLayout head = new LinearLayout(getContext());
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        content.addView(head);

        TextView title = new TextView(getContext());
        title.setText("自动化");
        title.setTextSize(15f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        title.setTextColor(textMain);
        head.addView(title, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView refresh = new TextView(getContext());
        refresh.setText("刷新");
        refresh.setTextSize(11.5f);
        refresh.setTextColor(accent);
        refresh.setPadding(dp(8), dp(6), 0, dp(6));
        refresh.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                reload();
            }
        });
        head.addView(refresh);

        TextView hint = new TextView(getContext());
        hint.setText("会话可在底部标签栏切换");
        hint.setTextSize(10.5f);
        hint.setTextColor(withAlpha(textDim, 0xB0));
        hint.setPadding(0, dp(3), 0, dp(10));
        content.addView(hint);

        // ---- main tile: Linux container
        content.addView(tile(">_", "Linux 容器", "Debian / Alpine · proot 免 root",
                new OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        openLinux();
                    }
                }));

        // ---- installed list
        countLabel = new TextView(getContext());
        countLabel.setText("已安装");
        countLabel.setTextSize(11f);
        countLabel.setTextColor(withAlpha(textDim, 0xC0));
        countLabel.setPadding(dp(4), dp(16), dp(4), dp(6));
        content.addView(countLabel);

        listBox = new LinearLayout(getContext());
        listBox.setOrientation(LinearLayout.VERTICAL);
        content.addView(listBox, new LinearLayout.LayoutParams(-1, -2));

        reload();
    }

    private View tile(String glyph, String title, String subtitle, OnClickListener click) {
        LinearLayout box = new LinearLayout(getContext());
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setBackground(round(withAlpha(accent, 0x14), 14, 0));
        box.setPadding(dp(10), dp(10), dp(10), dp(10));
        box.setOnClickListener(click);

        TextView icon = new TextView(getContext());
        icon.setText(glyph);
        icon.setTextSize(13f);
        icon.setTypeface(Typeface.MONOSPACE);
        icon.setTextColor(accent);
        icon.setGravity(Gravity.CENTER);
        icon.setBackground(round(withAlpha(accent, 0x1F), 10, 0));
        box.addView(icon, new LinearLayout.LayoutParams(dp(30), dp(30)));

        LinearLayout mid = new LinearLayout(getContext());
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        midLp.leftMargin = dp(10);
        box.addView(mid, midLp);

        TextView t = new TextView(getContext());
        t.setText(title);
        t.setTextSize(13.5f);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setTextColor(textMain);
        mid.addView(t);

        TextView s = new TextView(getContext());
        s.setText(subtitle);
        s.setTextSize(10.5f);
        s.setTextColor(withAlpha(textDim, 0xCC));
        s.setPadding(0, dp(2), 0, 0);
        mid.addView(s);

        return box;
    }

    // ------------------------------------------------------------------ data

    private void reload() {
        if (listBox == null) {
            return;
        }
        listBox.removeAllViews();
        countLabel.setText("已安装");
        final Context ctx = getContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final List<String[]> found = scan();
                post(new Runnable() {
                    @Override
                    public void run() {
                        fill(found, ctx);
                    }
                });
            }
        }, "ux-drawer-scan").start();
    }

    /** Returns {distro, suite, arch, size}. */
    private List<String[]> scan() {
        List<String[]> out = new ArrayList<String[]>();
        File base = new File(homePath(), SUROOT);
        File[] kids = base.listFiles();
        android.util.Log.i("UxDrawer", "scan base=" + base + " exists=" + base.exists()
                + " kids=" + (kids == null ? -1 : kids.length));
        if (kids == null) {
            return out;
        }
        for (File d : kids) {
            if (!d.isDirectory()) {
                continue;
            }
            String name = d.getName();
            if (name.startsWith(".")) {
                continue;
            }
            int first = name.indexOf('-');
            int last = name.lastIndexOf('-');
            if (first <= 0 || last <= first) {
                continue;
            }
            if (!UxLinuxActivity.hasRootfs(d)) {
                continue;
            }
            String distro = name.substring(0, first);
            String suite = name.substring(first + 1, last);
            String arch = name.substring(last + 1);
            // A rootfs without start-<distro>.sh means the install was interrupted; the page can
            // finish it without downloading again, so flag it instead of offering "enter".
            String ready = new File(d, "start-" + distro + ".sh").isFile() ? "1" : "0";
            out.add(new String[]{distro, suite, arch, duSize(d), ready});
        }
        return out;
    }

    private void fill(List<String[]> items, final Context ctx) {
        if (items.isEmpty()) {
            TextView empty = new TextView(ctx);
            empty.setText("还没有容器，点上面装一个");
            empty.setTextSize(11f);
            empty.setTextColor(withAlpha(textDim, 0xA0));
            empty.setLineSpacing(0, 1.2f);
            empty.setPadding(dp(4), dp(2), dp(4), dp(8));
            listBox.addView(empty);
            return;
        }
        countLabel.setText("已安装 · " + items.size());
        for (final String[] it : items) {
            listBox.addView(containerRow(it, ctx));
        }
    }

    private View containerRow(final String[] it, final Context ctx) {
        final String distro = it[0];
        final String suite = it[1];
        final String arch = it[2];
        final boolean ready = it.length > 4 && "1".equals(it[4]);

        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setBackground(round(surface, 12, stroke));
        row.setPadding(dp(10), dp(9), dp(10), dp(9));
        row.setTag("ux_drawer_container_" + distro + "-" + suite + "-" + arch);

        TextView dot = new TextView(ctx);
        dot.setText("●");
        dot.setTextSize(9f);
        dot.setTextColor(ready ? 0xFF2FA84F : 0xFFB45309);
        row.addView(dot);

        LinearLayout mid = new LinearLayout(ctx);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, -2, 1f);
        midLp.leftMargin = dp(8);
        row.addView(mid, midLp);

        TextView name = new TextView(ctx);
        name.setText(prettyName(distro) + " " + suite);
        name.setTextSize(12.5f);
        name.setTextColor(textMain);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        mid.addView(name);

        TextView sub = new TextView(ctx);
        sub.setText((ready ? "" : "待修复 · ")
                + (it[3].isEmpty() ? arch : it[3] + " · " + arch));
        sub.setTextSize(10f);
        sub.setTextColor(withAlpha(textDim, 0xCC));
        mid.addView(sub);

        TextView go = new TextView(ctx);
        go.setText(ready ? "进入" : "修复");
        go.setTextSize(11f);
        go.setTextColor(accent);
        go.setPadding(dp(6), dp(2), 0, dp(2));
        row.addView(go);

        row.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                if (ready && UxLinuxActivity.enterContainer(ctx, distro, suite, arch)) {
                    return;
                }
                openLinux();
            }
        });
        row.setOnLongClickListener(new OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                showRowMenu(ctx, distro, suite, arch);
                return true;
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = dp(6);
        row.setLayoutParams(lp);
        return row;
    }

    private void showRowMenu(final Context ctx, final String distro, final String suite,
                             final String arch) {
        new AlertDialog.Builder(ctx)
                .setTitle(prettyName(distro) + " " + suite)
                .setItems(new String[]{"进入容器", "打开 Linux 容器页面", "删除这个容器"}, 
                        new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) {
                            UxLinuxActivity.enterContainer(ctx, distro, suite, arch);
                        } else if (which == 1) {
                            openLinux();
                        } else {
                            final File dir = new File(homePath() + "/" + SUROOT,
                                    distro + "-" + suite + "-" + arch);
                            new AlertDialog.Builder(ctx)
                                    .setTitle("删除容器？")
                                    .setMessage("会删除 " + dir.getName() + " 下的全部内容。")
                                    .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                                        @Override
                                        public void onClick(DialogInterface dd, int w) {
                                            deleteTree(dir);
                                            reload();
                                        }
                                    })
                                    .setNegativeButton("取消", null)
                                    .show();
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void openLinux() {
        Context ctx = getContext();
        Intent i = new Intent();
        i.setClassName(ctx, "com.termux.app.ux.UxLinuxActivity");
        if (!(ctx instanceof Activity)) {
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        }
        ctx.startActivity(i);
    }

    // ------------------------------------------------------------------ helpers

    private void deleteTree(File f) {
        if (f == null || !f.exists()) {
            return;
        }
        File[] kids = f.listFiles();
        if (kids != null) {
            for (File k : kids) {
                deleteTree(k);
            }
        }
        //noinspection ResultOfMethodCallIgnored
        f.delete();
    }

    private String duSize(File d) {
        try {
            ProcessBuilder pb = new ProcessBuilder(prefixPath() + "/bin/du", "-sh",
                    d.getAbsolutePath());
            // See UxLinuxActivity.duSize: warnings share the stream with the size, so only the
            // first line that starts with a digit is the value we want.
            pb.redirectErrorStream(true);
            Process p = pb.start();
            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()));
            String size = "";
            String line;
            while ((line = br.readLine()) != null) {
                String t = line.trim();
                if (t.isEmpty() || !Character.isDigit(t.charAt(0))) {
                    continue;
                }
                int tab = t.indexOf('\t');
                size = tab > 0 ? t.substring(0, tab) : t.split("\\s+")[0];
                break;
            }
            p.waitFor();
            return size;
        } catch (Throwable t) {
            return "";
        }
    }

    private static String prettyName(String distro) {
        if ("alpine".equals(distro)) {
            return "Alpine";
        }
        if ("debian".equals(distro)) {
            return "Debian";
        }
        return distro;
    }

    private String homePath() {
        return UxLinuxActivity.homePath(getContext());
    }

    private String prefixPath() {
        return UxLinuxActivity.prefixPath(getContext());
    }

    private void resolveTheme() {
        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        textMain = themeColor("termuxActivityDrawerImageTint", dark ? 0xFFF2F4F7 : 0xFF111418);
        textDim = themeColor("uxTextSecondary", dark ? 0xFF98A2B3 : 0xFF6B7280);
        accent = themeColor("colorPrimary", 0xFF3B82F6);
        surface = themeColor("uxSurface", dark ? 0xFF171A1F : 0xFFFFFFFF);
        stroke = themeColor("uxDivider", dark ? 0xFF262B33 : 0xFFE6E8EC);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int id = getResources().getIdentifier(attrName, "attr", getContext().getPackageName());
            if (id == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (getContext().getTheme().resolveAttribute(id, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return getContext().getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private GradientDrawable round(int fill, float radiusDp, int strokeColor) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(fill);
        d.setCornerRadius(dp(radiusDp));
        if (strokeColor != 0) {
            d.setStroke(Math.max(1, dp(1)), strokeColor);
        }
        return d;
    }

    private int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | (alpha << 24);
    }

    private int dp(float v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }
}
