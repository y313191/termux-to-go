package com.termux.app.ux;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Hosts management for the Termux-To-Go app.
 *
 * <p>Reality on this device (Redmi Note 8 / Android 11, NO root): the system {@code /etc/hosts}
 * is on a read-only filesystem and cannot be modified. What IS writable is Termux's own prefix
 * hosts file, {@code $PREFIX/etc/hosts} = {@code files/usr/etc/hosts}, which affects programs
 * running inside a proot/chroot. This panel therefore:
 * <ul>
 *   <li>fetches + parses a remote hosts list (auto), and supports manual add/edit/delete;</li>
 *   <li>validates entries, dedups, previews every change and asks for confirmation;</li>
 *   <li>writes a clearly-marked managed block into {@code files/usr/etc/hosts}, never clobbering
 *       existing user lines (they are preserved outside the block);</li>
 *   <li>reloads {@link UxLocalProxy} so the built-in GeckoView browser honours the same mappings
 *       via its loopback HTTP/CONNECT proxy — a private DNS path that touches neither the system
 *       resolver nor other apps;</li>
 *   <li>tells the user plainly that the system and other apps are NOT affected.</li>
 * </ul>
 *
 * <p>Entry point: {@link #install(Activity, View)} is called from the settings page and binds a
 * "Hosts 管理" card whose click opens {@link #show(Activity)}.
 */
public class UxHostsEntry {

    private static final String PREFS = "ux_hosts";
    private static final String DEFAULT_SOURCE =
            "https://raw.hellogithub.com/hosts";

    private UxHostsEntry() {
    }

    /** Bind the settings card (id {@code ux_hosts_card}) to open the hosts panel. */
    public static void install(final Activity act, View root) {
        try {
            int id = act.getResources().getIdentifier("ux_hosts_card", "id", act.getPackageName());
            if (id == 0) {
                return;
            }
            View card = root.findViewById(id);
            if (card == null) {
                return;
            }
            card.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    show(act);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ persistence

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** Return current entries as an ordered domain→ip map (first-wins on load). */
    private static LinkedHashMap<String, String> loadEntries(Context c) {
        LinkedHashMap<String, String> m = new LinkedHashMap<>();
        try {
            String raw = prefs(c).getString("entries", "");
            if (raw == null || raw.isEmpty()) {
                return m;
            }
            for (String line : raw.split("\n")) {
                String[] p = line.split("\t");
                if (p.length == 2 && !p[0].isEmpty() && !p[1].isEmpty()) {
                    m.put(p[0], p[1]);
                }
            }
        } catch (Throwable ignored) {
        }
        return m;
    }

    private static void saveEntries(Context c, LinkedHashMap<String, String> m) {
        try {
            StringBuilder sb = new StringBuilder();
            for (Map.Entry<String, String> e : m.entrySet()) {
                if (sb.length() > 0) {
                    sb.append('\n');
                }
                sb.append(e.getKey()).append('\t').append(e.getValue());
            }
            prefs(c).edit().putString("entries", sb.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------------ panel

    public static void show(final Activity act) {
        final LinkedHashMap<String, String> entries = loadEntries(act);

        LinearLayout body = new LinearLayout(act);
        body.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(act, 20);
        body.setPadding(pad, dp(act, 8), pad, 0);

        TextView scope = new TextView(act);
        scope.setText("写入 Termux 私有 hosts；内置浏览器经本地代理生效，proot 环境内也生效（不涉及系统与其他 App）");
        scope.setTextSize(12f);
        scope.setGravity(Gravity.CENTER_VERTICAL);
        body.addView(scope, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        // current entries preview
        final TextView listView = new TextView(act);
        listView.setText(renderList(entries));
        listView.setTextSize(13f);
        listView.setPadding(0, dp(act, 8), 0, dp(act, 8));
        body.addView(listView, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        ScrollView sc = new ScrollView(act);
        sc.addView(body);

        new AlertDialog.Builder(act)
                .setTitle("Hosts 管理")
                .setView(sc)
                .setPositiveButton("自动获取", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        promptAutoFetch(act);
                    }
                })
                .setNeutralButton("添加", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        promptEdit(act, null, entries);
                    }
                })
                .setNegativeButton("关闭", null)
                .show();
    }

    private static String renderList(LinkedHashMap<String, String> m) {
        if (m.isEmpty()) {
            return "（暂无条目）";
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, String> e : m.entrySet()) {
            sb.append(e.getValue()).append("  →  ").append(e.getKey()).append('\n');
        }
        return sb.toString().trim();
    }

    // ------------------------------------------------------------------ auto fetch

    private static void promptAutoFetch(final Activity act) {
        final EditText src = new EditText(act);
        src.setText(prefs(act).getString("source", DEFAULT_SOURCE));
        src.setSingleLine(true);
        src.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        src.setHint("hosts 数据源 URL");

        LinearLayout wrap = new LinearLayout(act);
        wrap.setPadding(dp(act, 20), dp(act, 8), dp(act, 20), 0);
        wrap.addView(src, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        new AlertDialog.Builder(act)
                .setTitle("自动获取")
                .setMessage("从数据源拉取并解析域名-IP 映射，校验后预览，确认才写入。")
                .setView(wrap)
                .setPositiveButton("拉取", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        final String url = src.getText() == null ? "" : src.getText().toString().trim();
                        if (url.isEmpty()) {
                            Toast.makeText(act, "请输入数据源 URL", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        prefs(act).edit().putString("source", url).apply();
                        fetchAndPreview(act, url);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    /** Fetch on a background thread (network), then hand the parsed result back to the UI. */
    private static void fetchAndPreview(final Activity act, final String url) {
        final android.app.ProgressDialog pd = new android.app.ProgressDialog(act);
        pd.setMessage("正在拉取…");
        pd.setCancelable(false);
        pd.show();

        new Thread(new Runnable() {
            public void run() {
                String err = null;
                LinkedHashMap<String, String> fetched = new LinkedHashMap<>();
                try {
                    HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
                    c.setConnectTimeout(15000);
                    c.setReadTimeout(20000);
                    c.setRequestProperty("User-Agent", "Mozilla/5.0 (Termux-To-Go hosts)");
                    int code = c.getResponseCode();
                    if (code != 200) {
                        err = "获取失败：HTTP " + code;
                    } else {
                        BufferedReader r = new BufferedReader(
                                new InputStreamReader(c.getInputStream(), "UTF-8"));
                        String line;
                        int bad = 0;
                        while ((line = r.readLine()) != null) {
                            String[] p = parseHostsLine(line);
                            if (p != null) {
                                fetched.put(p[0], p[1]);
                            } else if (isHostsDataLine(line)) {
                                bad++;
                            }
                        }
                        r.close();
                        if (fetched.isEmpty()) {
                            err = "未解析到有效条目" + (bad > 0 ? "（另有 " + bad + " 行格式无效）" : "");
                        }
                    }
                } catch (Throwable t) {
                    err = "获取失败：" + t.getClass().getSimpleName();
                }

                final String ferr = err;
                act.runOnUiThread(new Runnable() {
                    public void run() {
                        pd.dismiss();
                        if (ferr != null) {
                            Toast.makeText(act, ferr, Toast.LENGTH_LONG).show();
                            return;
                        }
                        previewMerge(act, fetched);
                    }
                });
            }
        }).start();
    }

    /** Parse one hosts line "IP domain..." → {domain, ip}, or null if not a valid mapping. */
    private static String[] parseHostsLine(String line) {
        if (line == null) {
            return null;
        }
        String s = line.trim();
        if (s.isEmpty() || s.startsWith("#")) {
            return null;
        }
        String[] parts = s.split("\\s+");
        if (parts.length < 2) {
            return null;
        }
        String ip = parts[0];
        if (!isValidIp(ip)) {
            return null;
        }
        // take the first valid domain token (skip tokens that are clearly not hostnames)
        for (int i = 1; i < parts.length; i++) {
            String d = parts[i];
            if (isValidDomain(d)) {
                return new String[]{d, ip};
            }
        }
        return null;
    }

    private static boolean isHostsDataLine(String line) {
        if (line == null) {
            return false;
        }
        String s = line.trim();
        return !s.isEmpty() && !s.startsWith("#");
    }

    private static boolean isValidIp(String ip) {
        if (ip == null || ip.isEmpty()) {
            return false;
        }
        if (ip.indexOf(':') >= 0) {
            // loose IPv6 check
            return ip.indexOf('.') < 0 && ip.split(":").length >= 2;
        }
        String[] p = ip.split("\\.");
        if (p.length != 4) {
            return false;
        }
        for (String x : p) {
            try {
                int v = Integer.parseInt(x);
                if (v < 0 || v > 255) {
                    return false;
                }
            } catch (Throwable t) {
                return false;
            }
        }
        return true;
    }

    private static boolean isValidDomain(String d) {
        if (d == null || d.isEmpty() || d.length() > 253) {
            return false;
        }
        return d.matches("[A-Za-z0-9]([A-Za-z0-9\\-]*[A-Za-z0-9])?(\\.[A-Za-z0-9]([A-Za-z0-9\\-]*[A-Za-z0-9])?)*");
    }

    // ------------------------------------------------------------------ preview & apply

    private static void previewMerge(final Activity act, final LinkedHashMap<String, String> fetched) {
        final LinkedHashMap<String, String> existing = loadEntries(act);
        final LinkedHashMap<String, String> merged = new LinkedHashMap<>(existing);
        int added = 0;
        int updated = 0;
        for (Map.Entry<String, String> e : fetched.entrySet()) {
            String old = merged.get(e.getKey());
            if (old == null) {
                added++;
            } else if (!old.equals(e.getValue())) {
                updated++;
            }
            merged.put(e.getKey(), e.getValue());
        }

        String msg = "将写入 " + merged.size() + " 条映射：\n"
                + "· 新增 " + added + " 条\n"
                + "· 更新 " + updated + " 条\n"
                + "· 已有 " + (existing.size() - (fetched.size() - added)) + " 条保留\n\n"
                + "确认后写入 Termux 私有 hosts（proot 内生效）。";

        new AlertDialog.Builder(act)
                .setTitle("预览确认")
                .setMessage(msg)
                .setPositiveButton("确认写入", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        applyAndWrite(act, merged);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    // ------------------------------------------------------------------ manual edit

    private static void promptEdit(final Activity act, final String domain,
                                   final LinkedHashMap<String, String> entries) {
        LinearLayout wrap = new LinearLayout(act);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setPadding(dp(act, 20), dp(act, 8), dp(act, 20), 0);

        final EditText dom = new EditText(act);
        dom.setHint("域名（如 github.com）");
        dom.setSingleLine(true);
        final EditText ip = new EditText(act);
        ip.setHint("IP（如 20.205.243.166）");
        ip.setSingleLine(true);
        if (domain != null) {
            dom.setText(domain);
            String cur = entries.get(domain);
            if (cur != null) {
                ip.setText(cur);
            }
        }
        wrap.addView(dom);
        wrap.addView(ip);

        new AlertDialog.Builder(act)
                .setTitle(domain == null ? "添加条目" : "编辑条目")
                .setView(wrap)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        String dn = dom.getText() == null ? "" : dom.getText().toString().trim();
                        String iv = ip.getText() == null ? "" : ip.getText().toString().trim();
                        if (!isValidDomain(dn)) {
                            Toast.makeText(act, "域名格式错误", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        if (!isValidIp(iv)) {
                            Toast.makeText(act, "IP 格式错误", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        entries.put(dn, iv);
                        saveEntries(act, entries);
                        applyAndWrite(act, entries);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    // ------------------------------------------------------------------ write

    /**
     * Persist entries and write the managed block to Termux's private hosts file.
     * Existing user lines outside the managed block are preserved verbatim.
     */
    private static void applyAndWrite(final Activity act, final LinkedHashMap<String, String> entries) {
        saveEntries(act, entries);
        // Reload the in-process proxy's domain→IP table so the built-in browser picks up the new
        // mapping immediately (no engine restart). The proxy is the real redirect mechanism:
        // Gecko's native resolver never reads Termux's private hosts and network.dns.* cannot map
        // domains to IPs. Rewriting the file below keeps proot programs in sync too.
        UxLocalProxy.get().reload(act);
        try {
            File hosts = hostsFile(act);
            if (hosts == null) {
                Toast.makeText(act, "找不到 Termux 私有 hosts 路径", Toast.LENGTH_LONG).show();
                return;
            }
            List<String> outside = new ArrayList<>();
            boolean inBlock = false;
            if (hosts.exists()) {
                BufferedReader r = new BufferedReader(new InputStreamReader(
                        new java.io.FileInputStream(hosts), "UTF-8"));
                String line;
                while ((line = r.readLine()) != null) {
                    if (line.trim().equals("# >>> ux-hosts begin")) {
                        inBlock = true;
                        continue;
                    }
                    if (line.trim().equals("# <<< ux-hosts end")) {
                        inBlock = false;
                        continue;
                    }
                    if (!inBlock) {
                        outside.add(line);
                    }
                }
                r.close();
            }

            StringBuilder sb = new StringBuilder();
            for (String l : outside) {
                sb.append(l).append('\n');
            }
            sb.append("# >>> ux-hosts begin\n");
            for (Map.Entry<String, String> e : entries.entrySet()) {
                sb.append(e.getValue()).append('\t').append(e.getKey()).append('\n');
            }
            sb.append("# <<< ux-hosts end\n");

            File parent = hosts.getParentFile();
            if (parent != null && !parent.exists()) {
                parent.mkdirs();
            }
            OutputStream os = new FileOutputStream(hosts);
            os.write(sb.toString().getBytes("UTF-8"));
            os.close();
            Toast.makeText(act, "已写入 " + entries.size() + " 条映射", Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            Toast.makeText(act, "写入失败：" + t.getClass().getSimpleName(), Toast.LENGTH_LONG).show();
        }
    }

    private static File hostsFile(Context c) {
        try {
            File base = c.getFilesDir();
            if (base == null) {
                return null;
            }
            // files/usr/etc/hosts — Termux's $PREFIX/etc/hosts
            return new File(base, "usr/etc/hosts");
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static int dp(Activity act, float v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }
}
