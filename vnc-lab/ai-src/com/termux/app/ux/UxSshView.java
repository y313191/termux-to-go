package com.termux.app.ux;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.net.ConnectException;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.List;

/**
 * SSH host manager living inside the "远程" tab, next to the VNC page.
 *
 * <p>Hosts are stored as JSON in the app private preferences. Connecting does not
 * require typing anything: a small launcher script is written to
 * {@code ~/.uxssh/ssh_<id>.sh} (mode 700) and executed in a fresh terminal
 * session, so passwords never end up on the terminal command line.
 */
public class UxSshView {

    private static final String PREFS = "uxssh";
    private static final String KEY_HOSTS = "hosts";
    private static final String AUTH_PWD = "pwd";
    private static final String AUTH_KEY = "key";

    private final UxShellActivity act;

    private ScrollView scroll;
    private LinearLayout content;
    private LinearLayout listBox;
    private TextView emptyHint;
    private TextView formTitle;
    private LinearLayout formCard;
    private EditText nameEt;
    private EditText hostEt;
    private EditText portEt;
    private EditText userEt;
    private EditText passEt;
    private EditText keyEt;
    private TextView chipPwd;
    private TextView chipKey;
    private TextView passLabel;
    private TextView keyLabel;
    private TextView saveBtn;
    private TextView cancelBtn;

    private final List<Host> hosts = new ArrayList<Host>();
    private String editingId;
    private String auth = AUTH_PWD;

    // theme
    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int inputBg;
    private int accent;

    public UxSshView(UxShellActivity activity) {
        this.act = activity;
        build();
    }

    public View getView() {
        return scroll;
    }

    public void onShow() {
        reload();
    }

    public void onHide() {
    }

    public boolean onBackPressed() {
        if (formCard != null && formCard.getVisibility() == View.VISIBLE) {
            closeForm();
            return true;
        }
        return false;
    }

    // ------------------------------------------------------------------ build

    private void build() {
        resolveTheme();

        scroll = new ScrollView(act);
        scroll.setBackgroundColor(pageBg);
        scroll.setFillViewport(true);
        scroll.setTag("ux_ssh_view");

        content = new LinearLayout(act);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(16), 0, dp(16), dp(30));
        scroll.addView(content, new ViewGroup.LayoutParams(-1, -2));

        // header
        LinearLayout head = new LinearLayout(act);
        head.setOrientation(LinearLayout.VERTICAL);
        head.setPadding(dp(4), dp(22), dp(4), dp(4));
        TextView title = new TextView(act);
        title.setText("SSH 终端");
        title.setTextSize(18f);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        title.setTextColor(textMain);
        title.setIncludeFontPadding(false);
        head.addView(title);
        TextView sub = new TextView(act);
        sub.setText("保存常用主机，一键登录");
        sub.setTextSize(12f);
        sub.setTextColor(textDim);
        head.addView(sub, marginLp(-1, -2, 0, 3, 0, 0));
        content.addView(head, new LinearLayout.LayoutParams(-1, -2));

        // list
        TextView savedLabel = sectionLabel("已保存的主机");
        content.addView(savedLabel, marginLp(-1, -2, 4, 16, 4, 6));

        listBox = new LinearLayout(act);
        listBox.setOrientation(LinearLayout.VERTICAL);
        content.addView(listBox, new LinearLayout.LayoutParams(-1, -2));

        emptyHint = new TextView(act);
        emptyHint.setText("还没有保存的主机，点下面的按钮添加");
        emptyHint.setTextSize(13f);
        emptyHint.setTextColor(textDim);
        emptyHint.setGravity(Gravity.CENTER);
        emptyHint.setBackground(round(cardBg, 16, 1, stroke));
        emptyHint.setPadding(dp(14), dp(20), dp(14), dp(20));
        content.addView(emptyHint, marginLp(-1, -2, 0, 8, 0, 10));

        // add button
        TextView add = new TextView(act);
        add.setText("＋  新建 SSH 主机");
        add.setTextSize(14f);
        add.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        add.setTextColor(accent);
        add.setGravity(Gravity.CENTER);
        add.setPadding(0, 0, 0, 0);
        add.setBackground(ripple(round(cardBg, 14, 1, stroke), 0x33000000));
        add.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                openForm(null);
            }
        });
        content.addView(add, marginLp(-1, dp(44), 0, 14, 0, 0));

        buildForm();

        reload();
    }

    private void buildForm() {
        formCard = new LinearLayout(act);
        formCard.setOrientation(LinearLayout.VERTICAL);
        formCard.setBackground(round(cardBg, 16, 1, stroke));
        formCard.setPadding(dp(14), dp(14), dp(14), dp(14));
        formCard.setVisibility(View.GONE);

        formTitle = new TextView(act);
        formTitle.setText("新建主机");
        formTitle.setTextSize(15f);
        formTitle.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        formTitle.setTextColor(textMain);
        formCard.addView(formTitle);

        nameEt = field("名称（可留空）", InputType.TYPE_CLASS_TEXT, false);
        formCard.addView(label("名称"), marginLp(-1, -2, 0, 12, 0, 2));
        formCard.addView(nameEt);

        hostEt = field("192.168.10.2", InputType.TYPE_CLASS_TEXT, false);
        portEt = field("22", InputType.TYPE_CLASS_NUMBER, false);
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout colHost = new LinearLayout(act);
        colHost.setOrientation(LinearLayout.VERTICAL);
        colHost.addView(label("主机 / IP"), new LinearLayout.LayoutParams(-1, -2));
        colHost.addView(hostEt, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout colPort = new LinearLayout(act);
        colPort.setOrientation(LinearLayout.VERTICAL);
        colPort.addView(label("端口"), new LinearLayout.LayoutParams(-1, -2));
        colPort.addView(portEt, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout.LayoutParams lpHost = new LinearLayout.LayoutParams(0, -2, 1f);
        lpHost.topMargin = dp(12);
        row.addView(colHost, lpHost);
        LinearLayout.LayoutParams lpPort = new LinearLayout.LayoutParams(0, -2, 1f);
        lpPort.topMargin = dp(12);
        lpPort.leftMargin = dp(12);
        row.addView(colPort, lpPort);
        formCard.addView(row, new LinearLayout.LayoutParams(-1, -2));

        userEt = field("root", InputType.TYPE_CLASS_TEXT, false);
        formCard.addView(label("用户名"), marginLp(-1, -2, 0, 12, 0, 2));
        formCard.addView(userEt);

        formCard.addView(label("认证方式"), marginLp(-1, -2, 0, 14, 0, 6));
        LinearLayout chips = new LinearLayout(act);
        chips.setOrientation(LinearLayout.HORIZONTAL);
        chips.setBackground(round(inputBg, 12, 0, 0));
        chips.setPadding(dp(4), dp(4), dp(4), dp(4));
        chipPwd = chip("密码");
        chipKey = chip("密钥");
        chipPwd.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                setAuth(AUTH_PWD);
            }
        });
        chipKey.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                setAuth(AUTH_KEY);
            }
        });
        chips.addView(chipPwd, new LinearLayout.LayoutParams(0, dp(34), 1f));
        chips.addView(chipKey, new LinearLayout.LayoutParams(0, dp(34), 1f));
        formCard.addView(chips, new LinearLayout.LayoutParams(-1, -2));

        passEt = field("password", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD, false);
        passLabel = label("密码");
        formCard.addView(passLabel, marginLp(-1, -2, 0, 12, 0, 2));
        formCard.addView(passEt);

        keyEt = field("$HOME/.ssh/id_ed25519", InputType.TYPE_CLASS_TEXT, false);
        keyLabel = label("私钥路径");
        formCard.addView(keyLabel, marginLp(-1, -2, 0, 12, 0, 2));
        formCard.addView(keyEt);

        TextView hint = new TextView(act);
        hint.setText("密码只保存在本机应用私有目录；首次连接会自动安装 sshpass 实现免输入登录。");
        hint.setTextSize(11f);
        hint.setTextColor(textDim);
        formCard.addView(hint, marginLp(-1, -2, 0, 10, 0, 0));

        LinearLayout btns = new LinearLayout(act);
        btns.setOrientation(LinearLayout.HORIZONTAL);
        cancelBtn = pill("取消", stroke, textMain, false);
        cancelBtn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                closeForm();
            }
        });
        saveBtn = pill("保存", accent, Color.WHITE, true);
        saveBtn.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                saveForm();
            }
        });
        LinearLayout.LayoutParams lpSave = new LinearLayout.LayoutParams(0, dp(44), 1f);
        lpSave.topMargin = dp(14);
        lpSave.leftMargin = dp(8);
        LinearLayout.LayoutParams lpCancel = new LinearLayout.LayoutParams(0, dp(44), 1f);
        lpCancel.topMargin = dp(14);
        btns.addView(cancelBtn, lpCancel);
        btns.addView(saveBtn, lpSave);
        formCard.addView(btns, new LinearLayout.LayoutParams(-1, -2));

        content.addView(formCard, marginLp(-1, -2, 0, 12, 0, 0));
        setAuth(AUTH_PWD);
    }

    // ------------------------------------------------------------------- form

    private void openForm(Host h) {
        editingId = h == null ? null : h.id;
        formTitle.setText(h == null ? "新建主机" : "编辑主机");
        saveBtn.setText(h == null ? "保存" : "更新");
        nameEt.setText(h == null ? "" : h.name);
        hostEt.setText(h == null ? "" : h.host);
        portEt.setText(h == null || h.port.isEmpty() ? "22" : h.port);
        userEt.setText(h == null ? "root" : h.user);
        passEt.setText(h == null ? "" : h.password);
        keyEt.setText(h == null || h.keyPath.isEmpty() ? "$HOME/.ssh/id_ed25519" : h.keyPath);
        setAuth(h == null ? AUTH_PWD : h.auth);
        formCard.setVisibility(View.VISIBLE);
        scroll.post(new Runnable() {
            public void run() {
                scroll.smoothScrollTo(0, formCard.getTop());
            }
        });
        hostEt.requestFocus();
    }

    private void closeForm() {
        formCard.setVisibility(View.GONE);
        editingId = null;
    }

    private void setAuth(String a) {
        auth = AUTH_KEY.equals(a) ? AUTH_KEY : AUTH_PWD;
        boolean key = AUTH_KEY.equals(auth);
        renderChip(chipPwd, !key);
        renderChip(chipKey, key);
        passLabel.setVisibility(key ? View.GONE : View.VISIBLE);
        passEt.setVisibility(key ? View.GONE : View.VISIBLE);
        keyLabel.setVisibility(key ? View.VISIBLE : View.GONE);
        keyEt.setVisibility(key ? View.VISIBLE : View.GONE);
    }

    private void renderChip(TextView t, boolean on) {
        if (t == null) {
            return;
        }
        t.setTextColor(on ? accent : textDim);
        t.setTypeface(Typeface.create("sans-serif", on ? Typeface.BOLD : Typeface.NORMAL));
        GradientDrawable bg;
        if (on) {
            bg = round(cardBg, 9, 1, withAlpha(stroke, 0xFF));
        } else {
            bg = new GradientDrawable();
            bg.setColor(Color.TRANSPARENT);
            bg.setCornerRadius(dp(9));
        }
        t.setBackground(new RippleDrawable(
                ColorStateList.valueOf((accent & 0x00FFFFFF) | 0x22000000), bg, null));
    }

    private void saveForm() {
        String host = hostEt.getText().toString().trim();
        if (host.isEmpty()) {
            toast("请填写主机地址或 IP");
            hostEt.requestFocus();
            return;
        }
        String user = userEt.getText().toString().trim();
        if (user.isEmpty()) {
            toast("请填写用户名");
            userEt.requestFocus();
            return;
        }
        String portText = portEt.getText().toString().trim();
        int port = parseInt(portText, 22);
        if (port <= 0 || port > 65535) {
            toast("端口无效");
            return;
        }
        Host target = null;
        for (Host x : hosts) {
            if (x.id.equals(editingId)) {
                target = x;
                break;
            }
        }
        boolean created = target == null;
        if (created) {
            target = new Host();
            target.id = String.valueOf(System.currentTimeMillis());
        }
        target.host = host;
        target.port = String.valueOf(port);
        target.user = user;
        target.auth = auth;
        target.password = passEt.getText().toString();
        target.keyPath = keyEt.getText().toString().trim();
        String name = nameEt.getText().toString().trim();
        target.name = name.isEmpty() ? user + "@" + host : name;
        if (created) {
            hosts.add(target);
        }
        persist();
        renderList();
        closeForm();
        toast(created ? "已保存 " + target.name : "已更新 " + target.name);
    }

    // ------------------------------------------------------------------- list

    private void reload() {
        hosts.clear();
        hosts.addAll(load());
        renderList();
    }

    private void renderList() {
        if (listBox == null) {
            return;
        }
        listBox.removeAllViews();
        emptyHint.setVisibility(hosts.isEmpty() ? View.VISIBLE : View.GONE);
        for (int i = 0; i < hosts.size(); i++) {
            final Host h = hosts.get(i);
            listBox.addView(hostCard(h), marginLp(-1, -2, 0, i == 0 ? 0 : 10, 0, 0));
        }
    }

    private View hostCard(final Host h) {
        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setPadding(dp(12), dp(12), dp(12), dp(12));
        card.setBackground(ripple(round(cardBg, 16, 1, stroke), 0x22000000));
        card.setClickable(true);
        card.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                connect(h);
            }
        });
        card.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View v) {
                hostMenu(h);
                return true;
            }
        });

        TextView avatar = new TextView(act);
        avatar.setText(">_");
        avatar.setTextSize(13f);
        avatar.setTypeface(Typeface.create("monospace", Typeface.BOLD));
        avatar.setTextColor(accent);
        avatar.setGravity(Gravity.CENTER);
        avatar.setBackground(round(withAlpha(accent, 0x22), 13, 0, 0));
        card.addView(avatar, new LinearLayout.LayoutParams(dp(42), dp(42)));

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        TextView name = new TextView(act);
        name.setText(h.name);
        name.setTextSize(14.5f);
        name.setTextColor(textMain);
        name.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        col.addView(name);
        TextView meta = new TextView(act);
        meta.setText(h.user + "@" + h.host + ":" + h.port
                + " · " + (AUTH_KEY.equals(h.auth) ? "密钥" : "密码"));
        meta.setTextSize(11.5f);
        meta.setTextColor(textDim);
        meta.setSingleLine(true);
        meta.setEllipsize(android.text.TextUtils.TruncateAt.END);
        col.addView(meta, marginLp(-1, -2, 0, 3, 0, 0));
        LinearLayout.LayoutParams colLp = new LinearLayout.LayoutParams(0, -2, 1f);
        colLp.leftMargin = dp(12);
        colLp.rightMargin = dp(8);
        card.addView(col, colLp);

        TextView go = pill("连接", accent, Color.WHITE, true);
        go.setPadding(dp(14), dp(8), dp(14), dp(8));
        go.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                connect(h);
            }
        });
        card.addView(go, new LinearLayout.LayoutParams(-2, -2));
        return card;
    }

    private void hostMenu(final Host h) {
        final String[] items = {"连接", "测试连接", "编辑", "删除"};
        new AlertDialog.Builder(act)
                .setTitle(h.name)
                .setItems(items, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        if (which == 0) {
                            connect(h);
                        } else if (which == 1) {
                            testConnection(h);
                        } else if (which == 2) {
                            openForm(h);
                        } else {
                            hosts.remove(h);
                            persist();
                            renderList();
                            toast("已删除 " + h.name);
                        }
                    }
                })
                .show();
    }

    // ---------------------------------------------------------------- connect

    private void connect(final Host h) {
        if (h.host == null || h.host.trim().isEmpty()) {
            toast("主机地址为空");
            return;
        }
        final int port = parseInt(h.port, 22);
        toast("正在检测 " + h.host + ":" + port + " …");
        new Thread(new Runnable() {
            public void run() {
                final String err = probe(h.host.trim(), port);
                act.runOnUiThread(new Runnable() {
                    public void run() {
                        if (err == null) {
                            launch(h);
                        } else {
                            unreachable(h, port, err);
                        }
                    }
                });
            }
        }).start();
    }

    /** Opens a terminal session that runs the generated launcher script. */
    private void launch(Host h) {
        File dir = new File(act.getTermuxHomePath(), ".uxssh");
        if (!dir.exists() && !dir.mkdirs()) {
            toast("无法创建 ~/.uxssh 目录");
            return;
        }
        File f = new File(dir, "ssh_" + h.id + ".sh");
        try {
            FileOutputStream fos = new FileOutputStream(f);
            OutputStreamWriter w = new OutputStreamWriter(fos, "UTF-8");
            w.write(scriptFor(h));
            w.flush();
            w.close();
        } catch (Throwable t) {
            toast("写入连接脚本失败：" + t.getMessage());
            return;
        }
        f.setReadable(true, true);
        f.setExecutable(true, true);
        act.runInTerminal("sh ~/.uxssh/" + f.getName(), null);
    }

    private void unreachable(final Host h, int port, String err) {
        new AlertDialog.Builder(act)
                .setTitle("连不上 " + h.host + ":" + port)
                .setMessage(err + "\n\n仍要用终端再试一次吗？")
                .setPositiveButton("仍然尝试", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        launch(h);
                    }
                })
                .setNeutralButton("改配置", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        openForm(h);
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    /** Returns null when the TCP port accepts a connection, else a readable reason. */
    private String probe(String host, int port) {
        Socket sock = new Socket();
        try {
            sock.connect(new InetSocketAddress(host, port), 3000);
            return null;
        } catch (ConnectException e) {
            return "端口 " + port + " 被拒绝（Connection refused）。\n"
                    + "主机在线，但没有服务在监听该端口 —— 目标机 sshd 没启动，或者端口填错了。\n"
                    + "可在目标机执行：sudo systemctl start ssh && sudo systemctl enable ssh";
        } catch (SocketTimeoutException e) {
            return "连接 " + host + ":" + port + " 超时。\n"
                    + "IP 不可达，或被防火墙/网段隔离拦截。";
        } catch (UnknownHostException e) {
            return "无法解析主机名 " + host + "，请检查地址拼写。";
        } catch (Throwable t) {
            String m = t.getMessage();
            return "连接失败：" + (m == null || m.isEmpty() ? t.getClass().getSimpleName() : m);
        } finally {
            try {
                sock.close();
            } catch (Throwable ignored) {
            }
        }
    }

    private void testConnection(final Host h) {
        final int port = parseInt(h.port, 22);
        toast("正在测试 " + h.host + ":" + port + " …");
        new Thread(new Runnable() {
            public void run() {
                final String err = probe(h.host.trim(), port);
                act.runOnUiThread(new Runnable() {
                    public void run() {
                        new AlertDialog.Builder(act)
                                .setTitle(h.name + " · " + h.host + ":" + port)
                                .setMessage(err == null
                                        ? "端口可达，SSH 服务在线。\n连接时会自动处理首次主机指纹。"
                                        : err)
                                .setPositiveButton("知道了", null)
                                .show();
                    }
                });
            }
        }).start();
    }

    private String scriptFor(Host h) {
        String port = String.valueOf(parseInt(h.port, 22));
        String target = h.user + "@" + h.host;
        String host = h.host;
        StringBuilder sb = new StringBuilder();
        sb.append("#!").append(shellPath()).append(" -l\n");
        sb.append("# termux-ux ssh launcher: ").append(h.name).append("\n");
        sb.append("printf '\\033[2J\\033[3J\\033[H'\n");
        sb.append("SSH_HOST=").append(inSingleQuotes(host)).append("\n");
        sb.append("SSH_PORT=").append(port).append("\n");
        sb.append("SSH_TARGET=").append(inSingleQuotes(target)).append("\n");
        sb.append("if ! command -v ssh >/dev/null 2>&1; then\n");
        sb.append("  printf '\\033[33m没有找到 ssh，正在安装 openssh…\\033[0m\\n'\n");
        sb.append("  pkg install -y openssh || { echo '安装失败，请手动执行: pkg install openssh'; exit 1; }\n");
        sb.append("fi\n");
        sb.append("SSH_OPTS=\"-p $SSH_PORT -o StrictHostKeyChecking=accept-new -o LogLevel=ERROR")
                .append(" -o ServerAliveInterval=30 -o ConnectTimeout=10\"\n");
        if (AUTH_KEY.equals(h.auth)) {
            String kp = h.keyPath == null || h.keyPath.trim().isEmpty()
                    ? "$HOME/.ssh/id_ed25519" : h.keyPath.trim();
            sb.append("ssh -i \"").append(inDoubleQuotes(kp)).append("\" $SSH_OPTS \"$SSH_TARGET\"\n");
        } else {
            String pw = h.password == null ? "" : h.password;
            sb.append("PWD_AUTH=\"-o PubkeyAuthentication=no -o PreferredAuthentications=password,keyboard-interactive\"\n");
            if (!pw.isEmpty()) {
                sb.append("if ! command -v sshpass >/dev/null 2>&1; then\n");
                sb.append("  printf '\\033[33m首次连接：正在安装 sshpass（用于自动填写密码）…\\033[0m\\n'\n");
                sb.append("  pkg install -y sshpass >/dev/null 2>&1\n");
                sb.append("fi\n");
                sb.append("if command -v sshpass >/dev/null 2>&1; then\n");
                sb.append("  sshpass -p ").append(inSingleQuotes(pw))
                        .append(" ssh $PWD_AUTH $SSH_OPTS \"$SSH_TARGET\"\n");
                sb.append("else\n");
                sb.append("  printf '\\033[33msshpass 没装上，改为手动输入密码\\033[0m\\n'\n");
                sb.append("  ssh $PWD_AUTH $SSH_OPTS \"$SSH_TARGET\"\n");
                sb.append("fi\n");
            } else {
                sb.append("printf '\\033[33m未保存密码，请手动输入\\033[0m\\n'\n");
                sb.append("ssh $PWD_AUTH $SSH_OPTS \"$SSH_TARGET\"\n");
            }
        }
        sb.append("UX_RC=$?\n");
        sb.append("if [ $UX_RC -ne 0 ]; then\n");
        sb.append("  printf '\\n\\033[31m连接失败（退出码 %s）\\033[0m\\n' \"$UX_RC\"\n");
        sb.append("  printf '  Connection refused  → 目标机 sshd 未启动，或端口不对\\n'\n");
        sb.append("  printf '  timed out          → IP 不通 / 被防火墙拦截\\n'\n");
        sb.append("  printf '  Permission denied  → 用户名或密码/密钥错误\\n'\n");
        sb.append("  printf '\\033[90m按回车关闭窗口…\\033[0m'\n");
        sb.append("  read -r _\n");
        sb.append("fi\n");
        sb.append("exit $UX_RC\n");
        return sb.toString();
    }

    private String shellPath() {
        return act.getTermuxHomePath().replaceAll("/home$", "/usr/bin/sh");
    }

    private String inSingleQuotes(String s) {
        return "'" + s.replace("'", "'\\''") + "'";
    }

    private String inDoubleQuotes(String s) {
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }

    // ---------------------------------------------------------------- storage

    private List<Host> load() {
        List<Host> out = new ArrayList<Host>();
        SharedPreferences sp = act.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        String raw = sp.getString(KEY_HOSTS, "");
        if (raw == null || raw.trim().isEmpty()) {
            return out;
        }
        try {
            JSONArray arr = new JSONArray(raw);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) {
                    continue;
                }
                Host h = new Host();
                h.id = o.optString("id", String.valueOf(System.currentTimeMillis()));
                h.name = o.optString("name", "");
                h.host = o.optString("host", "");
                h.port = o.optString("port", "22");
                h.user = o.optString("user", "root");
                h.auth = o.optString("auth", AUTH_PWD);
                h.password = o.optString("password", "");
                h.keyPath = o.optString("keyPath", "$HOME/.ssh/id_ed25519");
                if (h.name.isEmpty()) {
                    h.name = h.user + "@" + h.host;
                }
                out.add(h);
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private void persist() {
        JSONArray arr = new JSONArray();
        try {
            for (Host h : hosts) {
                JSONObject o = new JSONObject();
                o.put("id", h.id);
                o.put("name", h.name);
                o.put("host", h.host);
                o.put("port", h.port);
                o.put("user", h.user);
                o.put("auth", h.auth);
                o.put("password", h.password);
                o.put("keyPath", h.keyPath);
                arr.put(o);
            }
        } catch (Throwable ignored) {
        }
        act.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString(KEY_HOSTS, arr.toString()).apply();
    }

    static final class Host {
        String id = "";
        String name = "";
        String host = "";
        String port = "22";
        String user = "root";
        String auth = AUTH_PWD;
        String password = "";
        String keyPath = "$HOME/.ssh/id_ed25519";
    }

    // ------------------------------------------------------------------ theme

    private void resolveTheme() {
        boolean dark = (act.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        pageBg = themeColor("uxBg", dark ? 0xFF0E1013 : 0xFFF5F6F8);
        cardBg = themeColor("uxSurface", dark ? 0xFF171A1F : 0xFFFFFFFF);
        stroke = themeColor("uxDivider", dark ? 0xFF262B33 : 0xFFE6E8EC);
        textMain = themeColor("uxText", dark ? 0xFFF2F4F7 : 0xFF111418);
        textDim = themeColor("uxTextSecondary", dark ? 0xFF98A2B3 : 0xFF6B7280);
        inputBg = themeColor("uxInputBg", dark ? 0xFF1E232A : 0xFFF1F3F6);
        accent = themeColor("colorPrimary", 0xFF3B82F6);
    }

    private int themeColor(String attrName, int fallback) {
        try {
            int id = act.getResources().getIdentifier(attrName, "attr", act.getPackageName());
            if (id == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (act.getTheme().resolveAttribute(id, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return act.getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    // ------------------------------------------------------------- ui helpers

    private EditText field(String hint, int inputType, boolean multi) {
        EditText e = new EditText(act);
        e.setHint(hint);
        e.setHintTextColor(withAlpha(textDim, 0xCC));
        e.setTextColor(textMain);
        e.setTextSize(14f);
        e.setSingleLine(!multi);
        e.setInputType(inputType);
        e.setBackground(round(inputBg, 12, 0, 0));
        e.setPadding(dp(12), dp(11), dp(12), dp(11));
        e.setIncludeFontPadding(false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(2);
        e.setLayoutParams(lp);
        return e;
    }

    private TextView label(String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(11f);
        t.setTextColor(withAlpha(textDim, 0xF0));
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        return t;
    }

    private TextView sectionLabel(String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(11.5f);
        t.setTextColor(withAlpha(textDim, 0xF0));
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        t.setLetterSpacing(0.06f);
        return t;
    }

    private TextView chip(String text) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(13f);
        t.setGravity(Gravity.CENTER);
        t.setSingleLine(true);
        t.setIncludeFontPadding(false);
        return t;
    }

    private TextView pill(String text, int bgColor, int fgColor, boolean filled) {
        TextView t = new TextView(act);
        t.setText(text);
        t.setTextSize(13.5f);
        t.setGravity(Gravity.CENTER);
        t.setSingleLine(true);
        t.setIncludeFontPadding(false);
        t.setTextColor(fgColor);
        t.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        if (filled) {
            t.setBackground(ripple(round(bgColor, 12, 0, 0), 0x33FFFFFF));
        } else {
            t.setBackground(ripple(round(cardBg, 12, 1, bgColor), 0x22000000));
        }
        return t;
    }

    private LinearLayout.LayoutParams marginLp(int w, int h, int l, int t, int r, int b) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(w, h);
        p.setMargins(dp(l), dp(t), dp(r), dp(b));
        return p;
    }

    private GradientDrawable round(int color, int radius, int strokeWidth, int strokeColor) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(radius));
        if (strokeWidth > 0) {
            g.setStroke(dp(strokeWidth), strokeColor);
        }
        return g;
    }

    private RippleDrawable ripple(GradientDrawable bg, int alphaMaskedColor) {
        return new RippleDrawable(
                ColorStateList.valueOf((accent & 0x00FFFFFF) | alphaMaskedColor), bg, null);
    }

    private int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    private int dp(float v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }

    private int parseInt(String s, int fallback) {
        try {
            return Integer.parseInt(s.trim());
        } catch (Throwable t) {
            return fallback;
        }
    }

    private void toast(String msg) {
        try {
            act.toast(msg);
        } catch (Throwable ignored) {
        }
    }
}
