package com.termux.app.ux;

import android.content.Context;
import android.util.Log;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * A tiny in-process HTTP proxy that gives the bundled GeckoView browser its OWN DNS path.
 *
 * <p>Why this exists: neither Android's system {@code /etc/hosts} (unwritable without root) nor
 * Termux's private {@code files/usr/etc/hosts} (only consulted by proot programs) is ever read by
 * GeckoView — its native resolver goes straight to Android's netd/getaddrinfo. Setting Gecko's
 * {@code network.dns.localDomains} pref does NOT redirect domains (verified on device: it is only
 * an mDNS "these are local" marker, not a domain→IP table). The only reliable way to redirect a
 * hostname for the in-app browser is to make the browser speak HTTP proxy protocol to us, and do
 * the domain→IP decision here.
 *
 * <p>How it works:
 * <ul>
 *   <li>binds a loopback-only {@link ServerSocket} on a fixed port; GeckoView is pointed at it via
 *       {@code network.proxy.http/ssl=127.0.0.1} prefs at engine creation;</li>
 *   <li>plain HTTP arrives as an absolute-form request ({@code GET http://host/path HTTP/1.1});</li>
 *   <li>HTTPS arrives as {@code CONNECT host:443} — we open a TCP tunnel to the resolved IP and
 *       then blindly relay bytes. TLS/SNI/certificate validation still target the ORIGINAL
 *       hostname inside the tunnel, so we never decrypt anything and HTTPS stays intact;</li>
 *   <li>for each request the hostname is looked up in the parsed hosts table (Termux private hosts
 *       → also the app-persisted entries); a hit replaces the connect target with that IP, a miss
 *       falls back to the original hostname (normal system DNS).</li>
 * </ul>
 *
 * <p>The mapping table is reloaded in-place whenever the hosts panel writes a new file, so no
 * engine restart is needed. All sockets are loopback-only on the listener side; outbound connects
 * go straight out (not through this proxy) to avoid recursion.
 */
public final class UxLocalProxy {

    private static final String TAG = "UxLocalProxy";

    /** Fixed loopback port. 18080 is high, unprivileged and unlikely to collide on a phone. */
    public static final int PORT = 18080;

    private static final UxLocalProxy INSTANCE = new UxLocalProxy();

    /** domain (lower-case, no trailing dot) → ip. Replaced atomically on reload. */
    private volatile Map<String, String> hosts = new LinkedHashMap<String, String>();

    private ServerSocket server;
    private ExecutorService pool;
    private volatile boolean started;

    private UxLocalProxy() {
    }

    public static UxLocalProxy get() {
        return INSTANCE;
    }

    /** Start the listener (idempotent). Returns true if it is accepting connections. */
    public synchronized boolean start(final Context ctx) {
        reload(ctx);
        if (started) {
            return true;
        }
        try {
            // Loopback only: never exposed to the LAN.
            server = new ServerSocket();
            server.setReuseAddress(true);
            server.bind(new InetSocketAddress(InetAddress.getByName("127.0.0.1"), PORT), 64);
            pool = Executors.newCachedThreadPool();
            started = true;
            Thread accept = new Thread(new Runnable() {
                @Override
                public void run() {
                    acceptLoop();
                }
            }, "ux-proxy-accept");
            accept.setDaemon(true);
            accept.start();
            Log.i(TAG, "listening on 127.0.0.1:" + PORT + " with " + hosts.size() + " host entries");
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "start failed", t);
            started = false;
            return false;
        }
    }

    /**
     * Re-read the Termux private hosts file and rebuild the mapping table. Safe to call before
     * {@link #start(Context)} and any time afterwards; the swap is atomic so in-flight requests
     * keep a consistent snapshot.
     */
    public void reload(Context ctx) {
        LinkedHashMap<String, String> table = new LinkedHashMap<String, String>();
        // 1) persisted entries from the hosts panel (authoritative for what the user just edited)
        try {
            Map<String, ?> raw = ctx.getSharedPreferences("ux_hosts", Context.MODE_PRIVATE).getAll();
            Object e = raw.get("entries");
            if (e instanceof String) {
                for (String line : ((String) e).split("\n")) {
                    String[] p = line.split("\t");
                    if (p.length == 2 && !p[0].isEmpty() && !p[1].isEmpty()) {
                        table.put(norm(p[0]), p[1].trim());
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        // 2) the actual Termux private hosts file — honours lines the user added by hand too.
        //    Later occurrences win over the managed block, matching hosts-file semantics.
        try {
            File f = new File(ctx.getFilesDir(), "usr/etc/hosts");
            if (f.exists()) {
                BufferedReader r = new BufferedReader(
                        new InputStreamReader(new FileInputStream(f), "UTF-8"));
                String line;
                while ((line = r.readLine()) != null) {
                    putHostsLine(table, line);
                }
                r.close();
            }
        } catch (Throwable t) {
            Log.w(TAG, "reload hosts file failed", t);
        }
        hosts = table;
        Log.i(TAG, "hosts reloaded: " + table.size() + " entries");
    }

    private static String norm(String domain) {
        if (domain == null) {
            return "";
        }
        String d = domain.trim().toLowerCase(Locale.US);
        while (d.endsWith(".")) {
            d = d.substring(0, d.length() - 1);
        }
        return d;
    }

    /** Parse one standard hosts line: {@code IP domain [domain ...]}; ignore comments/markers. */
    private static void putHostsLine(Map<String, String> table, String line) {
        if (line == null) {
            return;
        }
        line = line.trim();
        if (line.isEmpty() || line.startsWith("#")) {
            return;
        }
        int comment = line.indexOf('#');
        if (comment >= 0) {
            line = line.substring(0, comment).trim();
        }
        String[] p = line.split("\\s+");
        if (p.length < 2) {
            return;
        }
        String ip = p[0];
        if (!looksLikeIp(ip)) {
            return;
        }
        for (int i = 1; i < p.length; i++) {
            String d = norm(p[i]);
            if (!d.isEmpty()) {
                table.put(d, ip);
            }
        }
    }

    private static boolean looksLikeIp(String s) {
        if (s == null || s.isEmpty()) {
            return false;
        }
        // IPv6 contains ':'; IPv4 only digits/dots. Enough to reject "domain first" lines.
        if (s.indexOf(':') >= 0) {
            return true;
        }
        boolean digit = false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= '0' && c <= '9') {
                digit = true;
            } else if (c != '.' && c != ':') {
                return false;
            }
        }
        return digit;
    }

    /** Resolve a hostname through the current table (null = no mapping, use system DNS). */
    private String mapped(String host) {
        if (host == null) {
            return null;
        }
        return hosts.get(norm(host));
    }

    private void acceptLoop() {
        while (started && server != null) {
            try {
                final Socket client = server.accept();
                pool.execute(new Runnable() {
                    @Override
                    public void run() {
                        handle(client);
                    }
                });
            } catch (Throwable t) {
                if (started) {
                    Log.w(TAG, "accept failed", t);
                }
            }
        }
    }

    private void handle(Socket client) {
        Socket target = null;
        try {
            client.setSoTimeout(20000);
            InputStream in = client.getInputStream();
            OutputStream out = client.getOutputStream();

            String requestLine = readLine(in);
            if (requestLine == null || requestLine.isEmpty()) {
                return;
            }
            String[] head = requestLine.split(" ");
            if (head.length < 2) {
                return;
            }
            String method = head[0];
            String uri = head[1];

            // Consume the remaining request headers, buffering them verbatim so plain HTTP can
            // re-emit them unchanged (Host/Cookie/UA all matter for virtual-host correctness).
            StringBuilder headerBuf = new StringBuilder(512);
            String line;
            while ((line = readLine(in)) != null && !line.isEmpty()) {
                headerBuf.append(line).append("\r\n");
            }

            if ("CONNECT".equalsIgnoreCase(method)) {
                // HTTPS: CONNECT host:port. Resolve, connect a raw TCP tunnel, then relay bytes.
                int colon = uri.lastIndexOf(':');
                String host = colon > 0 ? uri.substring(0, colon) : uri;
                int port = 443;
                if (colon > 0) {
                    try {
                        port = Integer.parseInt(uri.substring(colon + 1).trim());
                    } catch (Throwable ignored) {
                    }
                }
                String ip = mapped(host);
                String dest = ip != null ? ip : host;
                Log.i(TAG, "CONNECT " + host + ":" + port + " -> " + dest
                        + (ip != null ? " [hosts]" : " [dns]"));
                target = new Socket();
                target.connect(new InetSocketAddress(dest, port), 15000);
                out.write("HTTP/1.1 200 Connection Established\r\n\r\n".getBytes("US-ASCII"));
                out.flush();
            } else {
                // Plain HTTP: absolute-form request target, e.g. http://example.com/path.
                String host = hostFromUri(uri);
                String ip = host != null ? mapped(host) : null;
                String dest = ip != null ? ip : host;
                if (dest == null) {
                    writeError(out, 400, "Bad Request");
                    return;
                }
                int port = portFromUri(uri);
                Log.i(TAG, method + " " + uri + " -> " + dest + ":" + port
                        + (ip != null ? " [hosts]" : " [dns]"));
                target = new Socket();
                target.connect(new InetSocketAddress(dest, port), 15000);
                // Forward the ORIGINAL absolute-form request line + headers untouched. Most origin
                // servers accept absolute-form (RFC 7230 allows it); keep Host intact for vhosts.
                OutputStream tout = target.getOutputStream();
                tout.write((requestLine + "\r\n").getBytes("ISO-8859-1"));
                tout.write(headerBuf.toString().getBytes("ISO-8859-1"));
                tout.write("\r\n".getBytes("ISO-8859-1"));
                tout.flush();
            }

            client.setSoTimeout(0);
            if (target != null) {
                target.setSoTimeout(0);
                relay(client, target);
            }
        } catch (Throwable t) {
            Log.w(TAG, "handle error", t);
            try {
                client.close();
            } catch (Throwable ignored) {
            }
        } finally {
            closeQuietly(target);
        }
    }

    /** Absolute-form URI → hostname. */
    private static String hostFromUri(String uri) {
        try {
            String rest = uri;
            int scheme = rest.indexOf("://");
            if (scheme >= 0) {
                rest = rest.substring(scheme + 3);
            }
            int slash = rest.indexOf('/');
            if (slash > 0) {
                rest = rest.substring(0, slash);
            }
            int at = rest.lastIndexOf('@');
            if (at >= 0) {
                rest = rest.substring(at + 1);
            }
            int colon = rest.lastIndexOf(':');
            // Only strip :port when what follows is numeric (avoid chopping IPv6).
            if (colon > 0 && colon + 1 < rest.length()) {
                boolean numeric = true;
                for (int i = colon + 1; i < rest.length(); i++) {
                    if (rest.charAt(i) < '0' || rest.charAt(i) > '9') {
                        numeric = false;
                        break;
                    }
                }
                if (numeric) {
                    rest = rest.substring(0, colon);
                }
            }
            return rest.isEmpty() ? null : rest;
        } catch (Throwable t) {
            return null;
        }
    }

    private static int portFromUri(String uri) {
        try {
            int scheme = uri.indexOf("://");
            boolean https = scheme >= 0 && uri.regionMatches(true, 0, "https", 0, 5);
            String rest = scheme >= 0 ? uri.substring(scheme + 3) : uri;
            int slash = rest.indexOf('/');
            if (slash > 0) {
                rest = rest.substring(0, slash);
            }
            int colon = rest.lastIndexOf(':');
            if (colon > 0 && colon + 1 < rest.length()) {
                return Integer.parseInt(rest.substring(colon + 1));
            }
            return https ? 443 : 80;
        } catch (Throwable t) {
            return 80;
        }
    }

    private static void writeError(OutputStream out, int code, String msg) throws IOException {
        String body = msg;
        String resp = "HTTP/1.1 " + code + " " + msg + "\r\n"
                + "Content-Type: text/plain; charset=utf-8\r\n"
                + "Content-Length: " + body.getBytes("UTF-8").length + "\r\n"
                + "Connection: close\r\n\r\n" + body;
        out.write(resp.getBytes("UTF-8"));
        out.flush();
    }

    /**
     * Full-duplex byte relay between two sockets. Runs two pumps and BLOCKS until at least one
     * direction ends (that pump closes both sockets, which unblocks the other), so the caller's
     * finally-block cannot close an in-flight connection prematurely.
     */
    private void relay(final Socket a, final Socket b) {
        Thread t1 = pump(a, b);
        Thread t2 = pump(b, a);
        try {
            t1.join();
        } catch (InterruptedException ignored) {
        }
        try {
            t2.join();
        } catch (InterruptedException ignored) {
        }
        closeQuietly(a);
        closeQuietly(b);
    }

    private Thread pump(final Socket from, final Socket to) {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    InputStream in = from.getInputStream();
                    OutputStream out = to.getOutputStream();
                    byte[] buf = new byte[16384];
                    int n;
                    while ((n = in.read(buf)) != -1) {
                        out.write(buf, 0, n);
                        out.flush();
                    }
                } catch (Throwable ignored) {
                } finally {
                    closeQuietly(from);
                    closeQuietly(to);
                }
            }
        }, "ux-proxy-pump");
        t.setDaemon(true);
        t.start();
        return t;
    }

    /** Read one CRLF-terminated header line without over-reading into the body. */
    private static String readLine(InputStream in) throws IOException {
        StringBuilder sb = new StringBuilder(128);
        int b;
        while ((b = in.read()) != -1) {
            if (b == '\n') {
                break;
            }
            if (b != '\r') {
                sb.append((char) b);
            }
        }
        if (b == -1 && sb.length() == 0) {
            return null;
        }
        return sb.toString();
    }

    private static void closeQuietly(Socket s) {
        if (s != null) {
            try {
                s.close();
            } catch (Throwable ignored) {
            }
        }
    }
}
