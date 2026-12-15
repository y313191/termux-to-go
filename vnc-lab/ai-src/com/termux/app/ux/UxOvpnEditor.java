package com.termux.app.ux;

import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Structured editor for a .ovpn profile.
 *
 * <p>Groups mirror the desktop/Android OpenVPN settings panes: basic, servers, IP+DNS, routing,
 * auth/encryption, advanced, allowed apps, generated config. Editing is non-destructive - see
 * {@link UxOvpnDoc}.
 */
public final class UxOvpnEditor {

    private final UxShellActivity activity;
    private final String originalName;
    private final UxOvpnDoc doc;
    private final Runnable onSaved;

    private Dialog dialog;
    private final Map<String, EditText> texts = new LinkedHashMap<>();
    private final Map<String, String> choices = new LinkedHashMap<>();

    private UxOvpnEditor(UxShellActivity activity, UxVpnProfileStore.Profile profile,
                         Runnable onSaved) {
        this.activity = activity;
        this.originalName = profile.name;
        this.doc = UxOvpnDoc.load(profile.config);
        this.onSaved = onSaved;
    }

    public static void open(UxShellActivity activity, String profileName, Runnable onSaved) {
        UxVpnProfileStore.Profile p = UxVpnProfileStore.find(activity, profileName);
        if (p == null) {
            activity.toast("配置已不存在");
            return;
        }
        new UxOvpnEditor(activity, p, onSaved).show();
    }

    // ------------------------------------------------------------------ chrome

    private void show() {
        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(UxTokens.BG);

        int statusBar = 0;
        int id = activity.getResources().getIdentifier("status_bar_height", "dimen", "android");
        if (id > 0) {
            statusBar = activity.getResources().getDimensionPixelSize(id);
        }
        root.setPadding(0, statusBar, 0, 0);

        root.addView(buildTopBar(), new LinearLayout.LayoutParams(-1, dp(56)));

        ScrollView scroll = new ScrollView(activity);
        scroll.setBackgroundColor(UxTokens.BG);
        LinearLayout body = new LinearLayout(activity);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(dp(16), dp(6), dp(16), dp(40));
        scroll.addView(body, new ScrollView.LayoutParams(-1, -2));
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1f));

        buildBasic(body);
        buildServers(body);
        buildIpDns(body);
        buildRouting(body);
        buildAuth(body);
        buildAdvanced(body);
        buildApps(body);
        buildPreview(body);

        dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setContentView(root);
        UxPageAnim.installClickFeedback(root);
        dialog.show();
        Window w = dialog.getWindow();
        if (w != null) {
            w.setLayout(WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.MATCH_PARENT);
            w.setBackgroundDrawable(new ColorDrawable(UxTokens.BG));
        }
    }

    private View buildTopBar() {
        LinearLayout bar = new LinearLayout(activity);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(UxTokens.SURFACE);
        bar.setPadding(dp(12), 0, dp(12), 0);

        TextView cancel = barAction("取消", UxTokens.MUTED);
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dialog.dismiss();
            }
        });
        bar.addView(cancel, new LinearLayout.LayoutParams(dp(56), -1));

        TextView title = new TextView(activity);
        title.setText("编辑配置");
        title.setTextSize(UxTokens.FS_H2);
        title.setTypeface(UxTokens.titleFace());
        title.setTextColor(UxTokens.INK);
        title.setGravity(Gravity.CENTER);
        bar.addView(title, new LinearLayout.LayoutParams(0, -1, 1f));

        TextView save = barAction("保存", UxTokens.INK);
        save.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                save();
            }
        });
        bar.addView(save, new LinearLayout.LayoutParams(dp(56), -1));
        return bar;
    }

    private TextView barAction(String text, int color) {
        TextView t = new TextView(activity);
        t.setText(text);
        t.setTextSize(UxTokens.FS_BODY);
        t.setTextColor(color);
        t.setGravity(Gravity.CENTER);
        t.setClickable(true);
        return t;
    }

    // ------------------------------------------------------------------ groups

    private LinearLayout group(LinearLayout body, String title, boolean expanded,
                               String subtitle) {
        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        UxTokens.applyCard(card);
        card.setPadding(dp(14), dp(6), dp(14), dp(6));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(10);
        body.addView(card, lp);

        final LinearLayout head = new LinearLayout(activity);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setPadding(0, dp(10), 0, dp(10));
        head.setClickable(true);
        card.addView(head, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout titles = new LinearLayout(activity);
        titles.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(activity);
        t.setText(title);
        t.setTextSize(UxTokens.FS_H2);
        t.setTypeface(UxTokens.titleFace());
        t.setTextColor(UxTokens.INK);
        titles.addView(t);
        if (subtitle != null && !subtitle.isEmpty()) {
            TextView s = new TextView(activity);
            s.setText(subtitle);
            s.setTextSize(UxTokens.FS_SMALL);
            s.setTextColor(UxTokens.MUTED);
            s.setPadding(0, dp(2), 0, 0);
            titles.addView(s);
        }
        head.addView(titles, new LinearLayout.LayoutParams(0, -2, 1f));

        final TextView arrow = new TextView(activity);
        arrow.setText(expanded ? "收起" : "展开");
        arrow.setTextSize(UxTokens.FS_SMALL);
        arrow.setTextColor(UxTokens.MUTED);
        head.addView(arrow);

        final LinearLayout content = new LinearLayout(activity);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(0, 0, 0, dp(10));
        content.setVisibility(expanded ? View.VISIBLE : View.GONE);
        card.addView(content, new LinearLayout.LayoutParams(-1, -2));

        head.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean nowVisible = content.getVisibility() != View.VISIBLE;
                content.setVisibility(nowVisible ? View.VISIBLE : View.GONE);
                arrow.setText(nowVisible ? "收起" : "展开");
            }
        });
        return content;
    }

    private void field(LinearLayout parent, String label, View control, String hint) {
        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(0, dp(8), 0, 0);

        TextView l = new TextView(activity);
        l.setText(label);
        l.setTextSize(UxTokens.FS_SMALL);
        l.setTextColor(UxTokens.MUTED);
        box.addView(l, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(-1, -2);
        clp.topMargin = dp(5);
        box.addView(control, clp);

        if (hint != null && !hint.isEmpty()) {
            TextView h = new TextView(activity);
            h.setText(hint);
            h.setTextSize(UxTokens.FS_SMALL);
            h.setTextColor(UxTokens.MUTED);
            h.setPadding(0, dp(4), 0, 0);
            box.addView(h, new LinearLayout.LayoutParams(-1, -2));
        }
        parent.addView(box, new LinearLayout.LayoutParams(-1, -2));
    }

    private EditText text(String key, String value, String hint) {
        return multi(key, value, hint, 1);
    }

    private EditText multi(String key, String value, String hint, int lines) {
        EditText e = new EditText(activity);
        e.setText(value == null ? "" : value);
        e.setTextSize(UxTokens.FS_BODY);
        e.setTextColor(UxTokens.INK);
        e.setHint(hint);
        e.setHintTextColor(UxTokens.MUTED);
        e.setBackground(UxTokens.solid(activity, UxTokens.SURFACE_2, UxTokens.RADIUS_CTL));
        e.setPadding(dp(12), dp(9), dp(12), dp(9));
        if (lines > 1) {
            e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
            e.setLines(lines);
            e.setGravity(Gravity.TOP | Gravity.START);
            e.setSingleLine(false);
            e.setVerticalScrollBarEnabled(true);
        } else {
            e.setSingleLine(true);
        }
        texts.put(key, e);
        return e;
    }

    /** Single-choice chips. {@code values} and {@code labels} are parallel arrays. */
    private View chips(String key, String[] values, String[] labels, String current) {
        choices.put(key, current == null ? "" : current);
        LinearLayout row = new LinearLayout(activity);
        row.setOrientation(LinearLayout.HORIZONTAL);
        fillChips(row, key, values, labels);
        return row;
    }

    private void fillChips(final LinearLayout row, final String key,
                           final String[] values, final String[] labels) {
        row.removeAllViews();
        String sel = choices.get(key);
        if (sel == null) {
            sel = "";
        }
        for (int i = 0; i < values.length; i++) {
            final String val = values[i];
            TextView chip = new TextView(activity);
            chip.setText(labels[i]);
            chip.setTextSize(UxTokens.FS_SMALL);
            chip.setGravity(Gravity.CENTER);
            boolean on = val.equals(sel);
            chip.setTextColor(on ? UxTokens.ON_INK : UxTokens.INK_2);
            chip.setBackground(on
                    ? UxTokens.solid(activity, UxTokens.INK, UxTokens.RADIUS_PILL)
                    : UxTokens.solid(activity, UxTokens.SURFACE_2, UxTokens.RADIUS_PILL));
            chip.setPadding(dp(12), 0, dp(12), 0);
            chip.setClickable(true);
            chip.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    choices.put(key, val);
                    fillChips(row, key, values, labels);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, dp(30));
            lp.rightMargin = dp(6);
            row.addView(chip, lp);
        }
    }

    // ------------------------------------------------------------------ groups

    private void buildBasic(LinearLayout body) {
        LinearLayout g = group(body, "基本", true, "名称、设备类型、OpenVPN 兼容版本");
        field(g, "配置名称", text("name", originalName, "例如 公司 VPN"), null);

        String dev = doc.has("dev") ? doc.get("dev") : "tun";
        field(g, "类型",
                chips("dev", new String[]{"tun", "tap"}, new String[]{"tun（三层路由）", "tap（二层，需 root）"},
                        dev),
                "Android 只能建立 tun；tap 需要 root 和专用驱动，选了也无法连接。");

        String compat = doc.get("compat-mode");
        field(g, "兼容模式",
                chips("compat", new String[]{"", "2.4.0", "2.5.0", "2.6.0"},
                        new String[]{"默认", "2.4", "2.5", "2.6"}, compat),
                "老服务器握手失败时可指定 2.4 行为。");
    }

    private void buildServers(LinearLayout body) {
        LinearLayout g = group(body, "服务器列表", true, "地址、协议、代理、超时与重试");

        List<String[]> remotes = doc.getAll("remote");
        StringBuilder sb = new StringBuilder();
        for (String[] a : remotes) {
            if (a.length == 0) {
                continue;
            }
            String line = a[0];
            if (a.length > 1) {
                line += " " + a[1];
            }
            if (a.length > 2) {
                line += " " + a[2];
            }
            sb.append(line.trim()).append('\n');
        }
        field(g, "服务器", multi("remotes", sb.toString().trim(), "host port", 3),
                "每行一条：地址 端口，如 vpn.example.com 1194。多条按顺序尝试。");

        String proto = doc.has("proto") ? doc.get("proto") : "udp";
        String protoVal = proto.toLowerCase(java.util.Locale.ROOT).startsWith("tcp")
                ? "tcp-client" : "udp";
        field(g, "协议", chips("proto", new String[]{"udp", "tcp-client"},
                        new String[]{"UDP", "TCP"}, protoVal),
                "全局协议。单条服务器也可在行末单独写 udp / tcp。");

        String proxyType = "none";
        if (doc.has("http-proxy")) {
            proxyType = "http";
        } else if (doc.has("socks-proxy")) {
            proxyType = "socks";
        }
        field(g, "代理", chips("proxyType", new String[]{"none", "http", "socks"},
                new String[]{"不使用", "HTTP", "SOCKS"}, proxyType), null);

        String proxyAddr = "http".equals(proxyType) ? joinArgs(doc.getArgs("http-proxy"))
                : ("socks".equals(proxyType) ? joinArgs(doc.getArgs("socks-proxy")) : "");
        field(g, "代理地址", text("proxyAddr", proxyAddr, "host port"), "仅上面选了代理时生效。");

        field(g, "连接超时（秒）", text("connTimeout", doc.get("connect-timeout"), "默认不限"),
                null);
        field(g, "服务器响应超时（秒）", text("pollTimeout", doc.get("server-poll-timeout"), "默认 120"),
                null);
        field(g, "每台重试次数", text("retryMax", doc.get("connect-retry-max"), "默认不限"), null);
        field(g, "域名解析重试", text("resolvRetry", doc.get("resolv-retry"), "如 infinite"), null);
    }

    private void buildIpDns(LinearLayout body) {
        LinearLayout g = group(body, "IP 和 DNS", false, "本地地址、DNS 与搜索域");

        String ifconfig = joinArgs(doc.getArgs("ifconfig"));
        field(g, "本地地址", text("ifconfig", ifconfig, "ip mask"),
                "一般留空由服务器推送；静态分配时填写，如 10.8.0.6 255.255.255.0。");

        field(g, "DNS 服务器", text("dnsList", join(doc.getDhcp("DNS")), "1.1.1.1, 8.8.8.8"),
                "多个用逗号分隔。留空则使用服务器推送的 DNS。");
        field(g, "搜索域", text("domainList", join(doc.getDhcp("DOMAIN")), "corp.example.com"),
                "多个用逗号分隔。");

        field(g, "忽略服务器推送的 DNS",
                chips("ignorePushedDns", new String[]{"0", "1"}, new String[]{"否", "是"},
                        hasPullFilterDns() ? "1" : "0"),
                "打开后只使用上面填写的 DNS。");
    }

    private boolean hasPullFilterDns() {
        for (String[] a : doc.getAll("pull-filter")) {
            if (joinArgs(a).contains("dhcp-option DNS")) {
                return true;
            }
        }
        return false;
    }

    private void buildRouting(LinearLayout body) {
        LinearLayout g = group(body, "路由", false, "全局代理由此控制");

        field(g, "全部流量走 VPN",
                chips("redirectGw", new String[]{"1", "0"}, new String[]{"开启", "关闭"},
                        doc.has("redirect-gateway") ? "1" : "0"),
                "开启即全局代理；关闭只走服务器推送的网段。");

        field(g, "忽略服务器推送的路由",
                chips("routeNopull", new String[]{"0", "1"}, new String[]{"否", "是"},
                        doc.has("route-nopull") ? "1" : "0"),
                "打开后仅使用下面手写的路由。");

        StringBuilder sb = new StringBuilder();
        for (String[] a : doc.getAll("route")) {
            if (a.length >= 2) {
                sb.append(a[0]).append(' ').append(a[1]);
                for (int i = 2; i < a.length; i++) {
                    sb.append(' ').append(a[i]);
                }
                sb.append('\n');
            }
        }
        field(g, "自定义路由", multi("routes", sb.toString().trim(), "网段 掩码 [网关]", 3),
                "每行一条，如 192.168.10.0 255.255.255.0。");

        field(g, "路由度量", text("routeMetric", doc.get("route-metric"), "默认 0"), null);
        field(g, "拓扑", chips("topology", new String[]{"", "subnet", "net30"},
                new String[]{"默认", "subnet", "net30"}, doc.get("topology")), null);
    }

    private void buildAuth(LinearLayout body) {
        LinearLayout g = group(body, "认证和加密", true, "证书、TLS、算法");

        field(g, "CA 证书", multi("ca", doc.getBlock("ca"), "-----BEGIN CERTIFICATE-----", 4),
                "内联 PEM 内容，粘贴即可。");
        field(g, "客户端证书", multi("cert", doc.getBlock("cert"), "-----BEGIN CERTIFICATE-----", 4),
                null);
        field(g, "客户端私钥", multi("key", doc.getBlock("key"), "-----BEGIN PRIVATE KEY-----", 4),
                "加密私钥会在连接时询问密码。");

        field(g, "账号密码认证",
                chips("authUserPass", new String[]{"0", "1"}, new String[]{"否", "是"},
                        doc.has("auth-user-pass") ? "1" : "0"),
                "打开后连接时弹窗输入用户名和密码。");
        field(g, "不缓存密码",
                chips("authNocache", new String[]{"0", "1"}, new String[]{"否", "是"},
                        doc.has("auth-nocache") ? "1" : "0"), null);

        String tlsMode = "none";
        int keyDir = -1;
        if (doc.has("tls-crypt")) {
            tlsMode = "tls-crypt";
        } else if (doc.has("tls-auth")) {
            tlsMode = "tls-auth";
        }
        String tlsBody = doc.getBlock(tlsMode);
        field(g, "TLS 认证", chips("tlsMode",
                new String[]{"none", "tls-auth", "tls-crypt"},
                new String[]{"无", "tls-auth", "tls-crypt"}, tlsMode),
                "服务器要求 tls-auth 或 tls-crypt 时必须配置，否则握手会被丢弃。");
        field(g, "TLS 密钥", multi("tlsKey", tlsBody, "-----BEGIN OpenVPN Static key V1-----", 3),
                "上面选了 tls-auth / tls-crypt 时粘贴对应的静态密钥。");
        String kd = doc.get("key-direction");
        field(g, "key-direction", chips("keyDir", new String[]{"", "0", "1"},
                new String[]{"默认", "0", "1"}, kd),
                "tls-auth 常用 1；tls-crypt 不需要。");

        field(g, "数据加密算法", text("dataCiphers", doc.get("data-ciphers"),
                "AES-256-GCM:AES-128-GCM"), "多个用冒号分隔。");
        field(g, "回退算法", text("cipherFallback", doc.get("data-ciphers-fallback"),
                "如 AES-256-CBC"), "老服务器不支持 NCP 时使用。");
        field(g, "包认证算法", text("authAlg", doc.get("auth"), "SHA256"), null);
        field(g, "最低 TLS 版本", text("tlsMin", doc.get("tls-version-min"), "如 1.2"), null);
        field(g, "校验服务器证书",
                chips("remoteCertTls", new String[]{"1", "0"}, new String[]{"开启", "关闭"},
                        doc.has("remote-cert-tls") ? "1" : "0"),
                "关闭会有中间人风险，只在自签调试时临时关。");
        field(g, "服务器证书名", text("verifyName", joinArgs(doc.getArgs("verify-x509-name")),
                "如 server"), "可选，更强的主机名校验。");
    }

    private void buildAdvanced(LinearLayout body) {
        LinearLayout g = group(body, "高级", false, "客户端行为、传输调优、负载");

        field(g, "持久化 tun",
                chips("persistTun", new String[]{"1", "0"}, new String[]{"开", "关"},
                        doc.has("persist-tun") ? "1" : "0"), null);
        field(g, "持久化 key",
                chips("persistKey", new String[]{"1", "0"}, new String[]{"开", "关"},
                        doc.has("persist-key") ? "1" : "0"), null);
        field(g, "不绑定本地端口",
                chips("nobind", new String[]{"1", "0"}, new String[]{"开", "关"},
                        doc.has("nobind") ? "1" : "0"), null);
        field(g, "浮动服务器",
                chips("floatOpt", new String[]{"0", "1"}, new String[]{"关", "开"},
                        doc.has("float") ? "1" : "0"),
                "允许服务器改变源地址后继续会话。");
        field(g, "负载均衡（多服务器随机）",
                chips("remoteRandom", new String[]{"0", "1"}, new String[]{"关", "开"},
                        doc.has("remote-random") ? "1" : "0"),
                "多台服务器时随机初始顺序，避免都压在第一台。");

        field(g, "TUN MTU", text("tunMtu", doc.get("tun-mtu"), "默认 1500"), null);
        field(g, "MSS 修正", text("mssfix", doc.get("mssfix"), "如 1450"), null);
        field(g, "分片大小", text("fragment", doc.get("fragment"), "如 1300"), null);

        String comp = doc.get("compress");
        String compLzo = doc.get("comp-lzo");
        String compVal = !comp.isEmpty() ? "lz4" : (!compLzo.isEmpty() ? "lzo" : "off");
        field(g, "压缩", chips("compress", new String[]{"off", "lz4", "lzo"},
                new String[]{"关闭", "LZ4", "LZO"}, compVal),
                "必须与服务器一致，不一致会连上但传不了数据。");

        field(g, "保活", text("keepalive", joinArgs(doc.getArgs("keepalive")), "如 10 60"), null);
        field(g, "重协商间隔（秒）", text("renegSec", doc.get("reneg-sec"), "默认 3600"), null);
        field(g, "日志级别", text("verb", doc.get("verb"), "0-11，默认 3"), null);
    }

    private void buildApps(LinearLayout body) {
        LinearLayout g = group(body, "允许的应用", false, "分流：全部应用 / 仅选中 / 排除选中");
        field(g, "分流方式", chips("appMode",
                        new String[]{"all", "allow", "exclude"},
                        new String[]{"全部应用", "仅选中", "排除选中"},
                        UxVpnAppStore.mode(activity)),
                "「仅选中」只有选中的应用走 VPN；「排除选中」让选中的应用绕过 VPN。");

        final TextView pick = barAction("选择应用（" + UxVpnAppStore.apps(activity).size() + " 个）",
                UxTokens.INK);
        pick.setBackground(UxTokens.solid(activity, UxTokens.SURFACE_2, UxTokens.RADIUS_PILL));
        pick.setPadding(dp(14), dp(9), dp(14), dp(9));
        pick.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                UxAppPicker.open(activity, new Runnable() {
                    @Override
                    public void run() {
                        pick.setText("选择应用（" + UxVpnAppStore.apps(activity).size() + " 个）");
                    }
                });
            }
        });
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(-2, -2);
        plp.topMargin = dp(10);
        g.addView(pick, plp);
    }

    private void buildPreview(LinearLayout body) {
        LinearLayout g = group(body, "生成的配置", false, "保存后的最终 .ovpn 文本");

        TextView refresh = barAction("按当前填写重新生成", UxTokens.INK);
        refresh.setBackground(UxTokens.solid(activity, UxTokens.SURFACE_2, UxTokens.RADIUS_PILL));
        refresh.setPadding(dp(14), dp(8), dp(14), dp(8));
        refresh.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                buildPreviewText();
            }
        });
        g.addView(refresh, new LinearLayout.LayoutParams(-2, -2));

        previewView = new TextView(activity);
        previewView.setTextSize(UxTokens.FS_SMALL);
        previewView.setTextColor(UxTokens.INK_2);
        previewView.setBackground(UxTokens.solid(activity, UxTokens.SURFACE_2, UxTokens.RADIUS_CTL));
        previewView.setPadding(dp(12), dp(10), dp(12), dp(10));
        previewView.setText("点上方按钮生成预览");
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(10);
        g.addView(previewView, lp);
    }

    private TextView previewView;

    private void buildPreviewText() {
        if (previewView == null) {
            return;
        }
        applyToDoc();
        String t = doc.toText();
        previewView.setText(t.isEmpty() ? "（空配置）" : t);
    }

    // ------------------------------------------------------------------ save

    private void save() {
        String name = val("name");
        if (name.isEmpty()) {
            name = originalName;
        }
        applyToDoc();
        String text = doc.toText();
        String err = UxOvpnConfig.validate(text);
        if (err != null) {
            activity.toast(err);
            return;
        }
        if (!name.equals(originalName)) {
            UxVpnProfileStore.remove(activity, originalName);
        }
        UxVpnProfileStore.save(activity, name, text);
        UxVpnProfileStore.setActive(activity, name);
        activity.toast("已保存「" + name + "」");
        dialog.dismiss();
        if (onSaved != null) {
            onSaved.run();
        }
    }

    /** Collects the current widget values and hands them to {@link #applyFields}. */
    private void applyToDoc() {
        Map<String, String> vals = new LinkedHashMap<>();
        for (Map.Entry<String, EditText> e : texts.entrySet()) {
            vals.put(e.getKey(), e.getValue().getText().toString().trim());
        }
        applyFields(doc, vals, choices);
        UxVpnAppStore.setMode(activity, choice("appMode"));
    }

    /**
     * Pure mapping from field values to document edits. Kept static and Context-free so the whole
     * save path can be unit-tested without an Activity (see tests/run.sh).
     */
    static void applyFields(UxOvpnDoc doc, Map<String, String> vals,
                            Map<String, String> chs) {
        UxOvpnMapper.applyFields(doc, vals, chs);
    }

    private String val(String key) {
        EditText e = texts.get(key);
        return e == null ? "" : e.getText().toString().trim();
    }

    private String choice(String key) {
        String v = choices.get(key);
        return v == null ? "" : v;
    }

    private static List<String> splitList(String raw) {
        List<String> out = new ArrayList<>();
        if (raw == null || raw.trim().isEmpty()) {
            return out;
        }
        for (String p : raw.split("[,，\\s]+")) {
            if (!p.trim().isEmpty()) {
                out.add(p.trim());
            }
        }
        return out;
    }

    private static String join(List<String> list) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(list.get(i));
        }
        return sb.toString();
    }

    private static String joinArgs(String[] args) {
        if (args == null || args.length == 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < args.length; i++) {
            if (i > 0) {
                sb.append(' ');
            }
            sb.append(args[i]);
        }
        return sb.toString();
    }

    private int dp(int v) {
        return Math.round(v * activity.getResources().getDisplayMetrics().density);
    }
}
