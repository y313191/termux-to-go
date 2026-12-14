package com.termux.app.ux;

import android.content.Context;
import android.content.SharedPreferences;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.util.LinkedList;

/**
 * Zero-config public tunnel: wraps the bundled "bore" client and points it at
 * the public bore.pub relay. No account, no token, no registration - the server
 * hands out a random public TCP port and everything sent there is forwarded to
 * the local HTTP server.
 *
 * bore.pub publishes both A and AAAA records; Android has no IPv6 on most
 * carrier/Wi-Fi networks and the client would burn its timeout on AAAA, so the
 * IPv4 address is resolved here and passed to the binary directly.
 */
public final class BoreTunnel {

    public static final String RELAY = "bore.pub";
    public static final int RELAY_PORT = 7835;

    private static final String PREFS = "bore";
    private static final int LOG_MAX = 80;
    private static final LinkedList<String> LOG = new LinkedList<String>();

    private static volatile Context app;
    private static volatile Process proc;
    private static volatile boolean wanted;
    private static volatile int publicPort;
    private static volatile String status = "未运行";
    private static volatile String detail = "";
    /** Relay IP resolved for the current attempt, shown in the failure hint. */
    private static volatile String relayIp = "";
    /** True once an attempt failed; stays set until a tunnel actually comes up. */
    private static volatile boolean failed;
    private static volatile int failCount;

    private BoreTunnel() {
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

    public static int localPort() {
        return p(app).getInt("local", 8090);
    }

    /** Last public port we managed to grab; reused so the URL stays stable. */
    public static int wantedPort() {
        return p(app).getInt("port", 0);
    }

    /** 0 means "let the relay pick a random port". */
    public static void setWantedPort(Context c, int port) {
        p(c).edit().putInt("port", port > 0 ? port : 0).apply();
    }

    private static void saveWantedPort(int port) {
        try {
            p(app).edit().putInt("port", port).apply();
        } catch (Throwable ignored) {
        }
    }

    public static void setLocalPort(Context c, int port) {
        p(c).edit().putInt("local", port).apply();
    }

    public static boolean autoStart() {
        return p(app).getBoolean("autostart", false);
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
        return publicPort > 0;
    }

    public static int getPublicPort() {
        return publicPort;
    }

    public static String statusText() {
        return status;
    }

    /** True when the last attempt failed and the tunnel is not up. */
    public static boolean isFailed() {
        return failed && publicPort <= 0;
    }

    public static int failCount() {
        return failCount;
    }

    public static String detailText() {
        return detail;
    }

    public static String publicUrl() {
        return "http://" + RELAY + ":" + publicPort;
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

    // ---------------------------------------------------------------- binary

    private static File binFile(Context c) {
        return new File(c.getFilesDir(), "bore");
    }

    private static synchronized File ensureBinary(Context c) {
        File f = binFile(c);
        try {
            if (f.exists() && f.length() > 500000L) {
                f.setExecutable(true, true);
                return f;
            }
            InputStream in = c.getAssets().open("bore");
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
            status = "解包 bore 失败";
            detail = String.valueOf(e);
            return null;
        }
    }

    /** bore.pub answers on IPv4; picking it explicitly avoids the dead AAAA path. */
    private static String relayIpv4() {
        try {
            InetAddress[] all = InetAddress.getAllByName(RELAY);
            for (InetAddress a : all) {
                if (a instanceof Inet4Address) {
                    return a.getHostAddress();
                }
            }
            if (all.length > 0) {
                return all[0].getHostAddress();
            }
        } catch (Throwable ignored) {
        }
        return "";
    }

    // ---------------------------------------------------------------- process

    /** User-initiated start: record the intent, then launch the client. */
    public static synchronized boolean start(Context c) {
        wanted = true;
        return startInternal(c);
    }

    /**
     * Launch without touching {@link #wanted}, so a retry that races with
     * {@link #stop()} cannot revive a tunnel the user just switched off.
     */
    private static synchronized boolean startInternal(Context c) {
        init(c);
        if (proc != null) {
            return true;
        }
        File bin = ensureBinary(c);
        if (bin == null) {
            wanted = false;
            return false;
        }
        String ip = relayIpv4();
        if (ip.isEmpty()) {
            status = "解析 bore.pub 失败";
            failed = true;
            failCount++;
            detail = "域名 bore.pub 解析不到 IPv4，可能是 DNS 或网络问题";
            wanted = false;
            return false;
        }
        relayIp = ip;
        try {
            java.util.List<String> cmd = new java.util.ArrayList<String>();
            cmd.add(bin.getAbsolutePath());
            cmd.add("local");
            cmd.add(String.valueOf(localPort()));
            cmd.add("--to");
            cmd.add(ip);
            int keep = wantedPort();
            if (keep > 0) {
                cmd.add("-p");
                cmd.add(String.valueOf(keep));
            }
            ProcessBuilder pb = new ProcessBuilder(cmd);
            pb.redirectErrorStream(true);
            pb.directory(c.getFilesDir());
            pb.environment().put("HOME", c.getFilesDir().getAbsolutePath());
            Process np = pb.start();
            proc = np;
            publicPort = 0;
            status = failed ? "连接失败，重试中…" : "连接中…";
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
        publicPort = 0;
        failed = false;
        failCount = 0;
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
                        if (line.contains("listening at ")) {
                            int i = line.lastIndexOf(':');
                            if (i > 0) {
                                try {
                                    publicPort = Integer.parseInt(line.substring(i + 1).trim());
                                    status = "已连接";
                                    detail = "";
                                    failed = false;
                                    failCount = 0;
                                    saveWantedPort(publicPort);
                                } catch (Throwable ignored) {
                                }
                            }
                        } else if (line.contains("port already in use")) {
                            // The remembered port was taken meanwhile: drop it and
                            // let the watcher retry with a random one.
                            saveWantedPort(0);
                            detail = "端口被别人占了，换随机端口";
                            final Process cur = p;
                            Thread killer = new Thread(new Runnable() {
                                public void run() {
                                    try {
                                        cur.destroy();
                                    } catch (Throwable ignored) {
                                    }
                                }
                            }, "bore-port");
                            killer.start();
                            return;
                        } else if (line.contains("connected to server")) {
                            status = "已连接中继，申请端口…";
                        } else if (line.contains("Error") || line.contains("error")) {
                            handleFailure(line);
                        }
                    }
                } catch (Throwable ignored) {
                }
            }
        }, "bore-out");
        t.setDaemon(true);
        t.start();
    }

    private static void watch(final Process p, final Context c) {
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    p.waitFor();
                } catch (Throwable ignored) {
                }
                synchronized (BoreTunnel.class) {
                    if (proc == p) {
                        proc = null;
                    }
                }
                publicPort = 0;
                if (!wanted) {
                    return;
                }
                status = failed ? "连接失败，自动重试中…" : "已断开，重连中…";
                try {
                    Thread.sleep(3000);
                } catch (InterruptedException e) {
                    return;
                }
                if (wanted) {
                    synchronized (BoreTunnel.class) {
                        if (wanted && proc == null) {
                            startInternal(c);
                        }
                    }
                }
            }
        }, "bore-watch");
        t.setDaemon(true);
        t.start();
    }

    /**
     * A failed attempt is far more common than a real success here: the public
     * relay has no SLA, so the status line must say plainly that the node is
     * unreachable instead of leaving a raw "Error: ..." line behind.
     */
    private static void handleFailure(String line) {
        String hint = failHint(line);
        if (!detail.equals(hint)) {
            failCount++;
        }
        failed = true;
        status = "连接失败";
        detail = hint;
    }

    private static String failHint(String line) {
        String s = line.trim();
        boolean netError = s.contains("could not connect")
                || s.contains("Connection refused")
                || s.contains("connection refused")
                || s.contains("timed out")
                || s.contains("unreachable")
                || s.contains("os error 110")   // ETIMEDOUT
                || s.contains("os error 111")   // ECONNREFUSED
                || s.contains("os error 101");  // ENETUNREACH
        if (netError) {
            String host = relayIp.isEmpty() ? RELAY : relayIp;
            return "连不上 bore.pub（" + host + ":" + RELAY_PORT + "），免费节点可能已失效";
        }
        return brief(s);
    }

    private static String brief(String line) {
        String s = line.replace("\n", " ").trim();
        int i = s.indexOf("Caused by:");
        if (i >= 0) {
            s = s.substring(i + 10).trim();
        }
        if (s.length() > 90) {
            s = s.substring(0, 90) + "…";
        }
        return s;
    }
}
