package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.util.LinkedList;

/**
 * Wraps the bundled frpc binary (official frp android/arm64 build, shipped as
 * an asset) so the services page can expose a local port to the internet
 * through any public frps server.
 *
 * The binary is unpacked to the app private dir on first use; because the app
 * targets SDK 28 executing from there is allowed on every Android version.
 */
public final class FrpClient {

    public static final int PRESET_CUSTOM = 0;
    public static final int PRESET_AFRP = 1;
    public static final int PRESET_FREE = 2;

    public static final String[] PRESET_NAMES = {"自定义", "AFrp", "FreeFrp"};
    public static final String[] PRESET_HOST = {"", "hk3.afrp.net", "frp.freefrp.net"};
    public static final String[] PRESET_TOKEN = {"", "afrp.net", "freefrp.net"};
    public static final String[] PRESET_PORTS = {"以服务端为准", "需注册取用户名", "时常不可用"};

    private static final String PREFS = "frp";
    private static final int LOG_MAX = 80;
    private static final LinkedList<String> LOG = new LinkedList<String>();

    private static volatile Context app;
    private static volatile Process proc;
    private static volatile boolean wanted;
    private static volatile boolean connected;
    private static volatile String status = "未运行";
    private static volatile String detail = "";

    private FrpClient() {
    }

    // ---------------------------------------------------------------- config

    public static void init(Context c) {
        if (app == null && c != null) {
            app = c.getApplicationContext();
        }
    }

    private static SharedPreferences p(Context c) {
        init(c);
        return app.getSharedPreferences(PREFS, 0);
    }

    public static int preset() {
        return p(app).getInt("preset", PRESET_CUSTOM);
    }

    public static String host() {
        return p(app).getString("host", PRESET_HOST[PRESET_CUSTOM]);
    }

    public static int port() {
        return p(app).getInt("port", 7000);
    }

    public static String token() {
        return p(app).getString("token", PRESET_TOKEN[PRESET_CUSTOM]);
    }

    public static String user() {
        return p(app).getString("user", "");
    }

    public static int localPort() {
        return p(app).getInt("local", 8090);
    }

    public static int remotePort() {
        int v = p(app).getInt("remote", 0);
        if (v <= 0) {
            v = 20000 + (int) (Math.random() * 20000);
            p(app).edit().putInt("remote", v).apply();
        }
        return v;
    }

    public static boolean autoStart() {
        return p(app).getBoolean("autostart", false);
    }

    /** Persist a whole configuration; remote port 0 means "pick one". */
    public static void save(Context c, int preset, String host, int port, String token,
                            String user, int local, int remote) {
        if (remote <= 0) {
            remote = 20000 + (int) (Math.random() * 20000);
        }
        p(c).edit()
                .putInt("preset", preset)
                .putString("host", host == null ? "" : host.trim())
                .putInt("port", port)
                .putString("token", token == null ? "" : token.trim())
                .putString("user", user == null ? "" : user.trim())
                .putInt("local", local)
                .putInt("remote", remote)
                .apply();
    }

    public static void setAutoStart(Context c, boolean on) {
        p(c).edit().putBoolean("autostart", on).apply();
    }

    // ---------------------------------------------------------------- state

    public static boolean isRunning() {
        return proc != null;
    }

    /** True while the user wants the tunnel up, including between retries. */
    public static boolean isWanted() {
        return wanted;
    }

    public static boolean isConnected() {
        return connected;
    }

    public static String statusText() {
        return status;
    }

    public static String detailText() {
        return detail;
    }

    public static String logText() {
        synchronized (LOG) {
            StringBuilder sb = new StringBuilder();
            for (String l : LOG) {
                sb.append(l).append('\n');
            }
            return sb.toString();
        }
    }

    /** Public address visitors should use once the tunnel is up. */
    public static String publicUrl() {
        String scheme = localPort() == 2121 ? "ftp://" : "http://";
        return scheme + host() + ":" + remotePort();
    }

    // ---------------------------------------------------------------- binary

    private static File binFile(Context c) {
        return new File(c.getFilesDir(), "frpc");
    }

    private static synchronized File ensureBinary(Context c) {
        File f = binFile(c);
        try {
            if (f.exists() && f.length() > 1000000L) {
                f.setExecutable(true, true);
                return f;
            }
            InputStream in = c.getAssets().open("frpc");
            OutputStream out = new FileOutputStream(f);
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.close();
            in.close();
            f.setReadable(true, true);
            f.setExecutable(true, true);
            try {
                Runtime.getRuntime().exec(new String[]{"chmod", "700", f.getAbsolutePath()}).waitFor();
            } catch (Throwable ignored) {
            }
            return f;
        } catch (Throwable e) {
            status = "解包 frpc 失败";
            detail = String.valueOf(e);
            return null;
        }
    }

    // ---------------------------------------------------------------- process

    private static void writeConfig(Context c, File cfg) throws Exception {
        StringBuilder sb = new StringBuilder();
        sb.append("serverAddr = \"").append(host()).append("\"\n");
        sb.append("serverPort = ").append(port()).append('\n');
        sb.append("auth.method = \"token\"\n");
        if (!token().isEmpty()) {
            sb.append("auth.token = \"").append(token()).append("\"\n");
        }
        if (!user().isEmpty()) {
            sb.append("user = \"").append(user()).append("\"\n");
        }
        sb.append("loginFailExit = false\n");
        sb.append("log.level = \"info\"\n");
        sb.append("transport.tls.enable = false\n");
        sb.append("[[proxies]]\n");
        sb.append("name = \"tg-").append(Long.toHexString(System.nanoTime()).substring(5)).append("\"\n");
        sb.append("type = \"tcp\"\n");
        sb.append("localIP = \"127.0.0.1\"\n");
        sb.append("localPort = ").append(localPort()).append('\n');
        sb.append("remotePort = ").append(remotePort()).append('\n');
        OutputStream o = new FileOutputStream(cfg);
        o.write(sb.toString().getBytes("UTF-8"));
        o.flush();
        o.close();
    }

    public static synchronized boolean start(Context c) {
        init(c);
        wanted = true;
        if (proc != null) {
            return true;
        }
        String h = host();
        if (h.isEmpty()) {
            status = "请先填写服务器地址";
            return false;
        }
        File bin = ensureBinary(c);
        if (bin == null) {
            wanted = false;
            return false;
        }
        File cfg = new File(c.getFilesDir(), "frpc.toml");
        try {
            writeConfig(c, cfg);
        } catch (Throwable e) {
            status = "写入配置失败";
            detail = String.valueOf(e);
            wanted = false;
            return false;
        }
        try {
            ProcessBuilder pb = new ProcessBuilder(bin.getAbsolutePath(), "-c", cfg.getAbsolutePath());
            pb.redirectErrorStream(true);
            pb.directory(c.getFilesDir());
            pb.environment().put("HOME", c.getFilesDir().getAbsolutePath());
            Process np = pb.start();
            proc = np;
            connected = false;
            status = "连接中…";
            detail = "";
            if (localPort() == 2121) {
                FtpServer.setPasvHost(h);
            }
            readLoop(np);
            watch(np, c);
            return true;
        } catch (Throwable e) {
            proc = null;
            wanted = false;
            status = "启动失败";
            detail = String.valueOf(e);
            return false;
        }
    }

    public static synchronized void stop() {
        wanted = false;
        connected = false;
        Process p = proc;
        proc = null;
        if (p != null) {
            try {
                p.destroy();
            } catch (Throwable ignored) {
            }
        }
        status = "未运行";
        detail = "";
        FtpServer.setPasvHost(null);
    }

    private static void addLog(String line) {
        synchronized (LOG) {
            LOG.add(line);
            while (LOG.size() > LOG_MAX) {
                LOG.removeFirst();
            }
        }
    }

    private static void readLoop(final Process p) {
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
                    String line;
                    while ((line = r.readLine()) != null) {
                        addLog(line);
                        if (line.contains("start proxy success")) {
                            connected = true;
                            status = "已连接";
                            detail = "";
                        } else if (line.contains("login to server success")) {
                            status = "已登录，建立隧道…";
                        } else if (line.contains("login to server failed")) {
                            status = "登录被拒绝";
                            detail = brief(line);
                        } else if (line.contains("connect to server error")) {
                            status = "无法连接服务器";
                            detail = brief(line);
                        }
                    }
                } catch (Throwable ignored) {
                }
            }
        }, "frpc-out");
        t.setDaemon(true);
        t.start();
    }

    /** Restart automatically when the tunnel dies while the switch is still on. */
    private static void watch(final Process p, final Context c) {
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    p.waitFor();
                } catch (Throwable ignored) {
                }
                synchronized (FrpClient.class) {
                    if (proc == p) {
                        proc = null;
                    }
                }
                connected = false;
                if (!wanted) {
                    return;
                }
                status = "已断开，重连中…";
                try {
                    Thread.sleep(3000);
                } catch (InterruptedException e) {
                    return;
                }
                if (wanted && proc == null) {
                    start(c);
                }
            }
        }, "frpc-watch");
        t.setDaemon(true);
        t.start();
    }

    private static String brief(String line) {
        String s = line;
        int i = s.indexOf("] ");
        if (i > 0 && i + 2 < s.length()) {
            s = s.substring(i + 2);
        }
        int j = s.lastIndexOf("] ");
        if (j > 0 && j + 2 < s.length()) {
            s = s.substring(j + 2);
        }
        s = s.replace("\n", " ").trim();
        if (s.length() > 90) {
            s = s.substring(0, 90) + "…";
        }
        return s;
    }
}
