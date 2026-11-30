package com.termux.app.ux;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.ServerSocket;
import java.net.Socket;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.Enumeration;
import java.util.List;
import java.util.Locale;

/**
 * Minimal embedded FTP server (RFC 959 subset). Anonymous login, read-write,
 * PASV + PORT data modes, UTF-8 paths. Root is shared internal storage.
 */
public final class FtpServer extends Thread {

    private static final Object LOCK = new Object();
    private static FtpServer sInstance;
    private static int sPort = -1;
    /** When reachable only through a tunnel, PASV must advertise the tunnel host. */
    private static volatile String sPasvHost;

    /** Host advertised in PASV replies; null means "use the LAN address". */
    public static void setPasvHost(String host) {
        sPasvHost = host;
    }

    private final File root;
    private final int port;
    private volatile boolean running = true;
    private final ServerSocket serverSocket;

    private FtpServer(File root, int port, ServerSocket ss) {
        super("ftp-server");
        this.root = root;
        this.port = port;
        this.serverSocket = ss;
    }

    public static synchronized boolean isRunning() {
        return sInstance != null && sInstance.running && sInstance.serverSocket != null
                && !sInstance.serverSocket.isClosed();
    }

    public static synchronized int getPort() {
        return isRunning() ? sPort : -1;
    }

    public static File getRoot() {
        return HttpFileServer.getRoot();
    }

    /** Start; returns listening port or -1 on failure. */
    public static int startServer() {
        synchronized (LOCK) {
            if (isRunning()) {
                return sPort;
            }
            File root = ServerRoot.resolveFor(ServerRoot.SVC_FTP);
            if (root == null || !root.canRead()) {
                return -1;
            }
            for (int p = 2121; p <= 2130; p++) {
                try {
                    ServerSocket ss = new ServerSocket(p, 32, InetAddress.getByName("0.0.0.0"));
                    FtpServer f = new FtpServer(root, p, ss);
                    sInstance = f;
                    sPort = p;
                    f.start();
                    return p;
                } catch (IOException e) {
                    // busy, next
                }
            }
            return -1;
        }
    }

    public static void stopServer() {
        synchronized (LOCK) {
            if (sInstance != null) {
                sInstance.running = false;
                try {
                    sInstance.serverSocket.close();
                } catch (IOException ignored) {
                }
                sInstance = null;
                sPort = -1;
            }
        }
    }

    @Override
    public void run() {
        while (running) {
            try {
                Socket s = serverSocket.accept();
                s.setSoTimeout(120000);
                Thread t = new Thread(new Client(s, root), "ftp-conn");
                t.setDaemon(true);
                t.start();
            } catch (IOException e) {
                if (!running) {
                    break;
                }
            }
        }
    }

    private static class Client extends Thread {
        private final Socket ctrl;
        private final File root;
        private File cwd;
        private boolean binary = true;
        private ServerSocket pasv;
        private String portHost = null;
        private int portPort = -1;

        Client(Socket s, File root) {
            super("ftp-client");
            this.ctrl = s;
            this.root = root;
            this.cwd = root;
        }

        @Override
        public void run() {
            OutputStream out = null;
            BufferedReader in = null;
            try {
                out = ctrl.getOutputStream();
                in = new BufferedReader(new InputStreamReader(ctrl.getInputStream(), "UTF-8"));
                send(out, "220 Termux file service FTP ready");
                String line;
                while ((line = in.readLine()) != null) {
                    String cmd = line;
                    String arg = "";
                    int sp = line.indexOf(' ');
                    if (sp > 0) {
                        cmd = line.substring(0, sp).toUpperCase(Locale.US);
                        arg = line.substring(sp + 1).trim();
                    } else {
                        cmd = line.trim().toUpperCase(Locale.US);
                    }
                    String resp = dispatch(out, cmd, arg);
                    if (resp == null) {
                        break; // QUIT
                    }
                    send(out, resp);
                }
            } catch (Throwable ignored) {
            } finally {
                try {
                    ctrl.close();
                } catch (IOException ignored) {
                }
            }
        }

        private void send(OutputStream out, String s) throws IOException {
            out.write((s + "\r\n").getBytes("UTF-8"));
            out.flush();
        }

        /** Returns response line, or null to close. */
        private String dispatch(OutputStream out, String cmd, String arg) throws IOException {
            if ("USER".equals(cmd)) {
                return "331 any name ok, send PASS";
            }
            if ("PASS".equals(cmd)) {
                return "230 login ok (anonymous)";
            }
            if ("QUIT".equals(cmd)) {
                return null;
            }
            if ("NOOP".equals(cmd)) {
                return "200 ok";
            }
            if ("SYST".equals(cmd)) {
                return "215 UNIX Type: L8";
            }
            if ("FEAT".equals(cmd)) {
                // multi-line
                send(out, "211-Features:");
                send(out, " UTF8");
                send(out, " SIZE");
                send(out, " MDTM");
                return "211 end";
            }
            if ("OPTS".equals(cmd)) {
                return "200 ok";
            }
            if ("TYPE".equals(cmd)) {
                if (arg != null && arg.toUpperCase(Locale.US).startsWith("A")) {
                    binary = false;
                } else {
                    binary = true;
                }
                return "200 type set";
            }
            if ("PWD".equals(cmd) || "XPWD".equals(cmd)) {
                return "257 \"" + rel(cwd) + "\" is current directory";
            }
            if ("CWD".equals(cmd)) {
                File t = resolve(arg);
                if (t.isDirectory()) {
                    cwd = t;
                    return "250 directory changed";
                }
                return "550 no such directory";
            }
            if ("CDUP".equals(cmd)) {
                File p = cwd.getParentFile();
                cwd = (p == null || !p.getPath().startsWith(root.getPath())) ? root : p;
                return "250 directory changed";
            }
            if ("PASV".equals(cmd)) {
                closePasv();
                pasv = new ServerSocket(0);
                pasv.setSoTimeout(30000);
                byte[] ip = localIpBytes();
                int pp = pasv.getLocalPort();
                return "227 Entering Passive Mode (" + (ip[0] & 0xff) + "," + (ip[1] & 0xff) + ","
                        + (ip[2] & 0xff) + "," + (ip[3] & 0xff) + "," + (pp >> 8) + "," + (pp & 0xff) + ")";
            }
            if ("PORT".equals(cmd)) {
                String[] seg = arg.split(",");
                if (seg.length == 6) {
                    try {
                        portHost = (Integer.parseInt(seg[0].trim()) & 0xff) + "."
                                + (Integer.parseInt(seg[1].trim()) & 0xff) + "."
                                + (Integer.parseInt(seg[2].trim()) & 0xff) + "."
                                + (Integer.parseInt(seg[3].trim()) & 0xff);
                        portPort = (Integer.parseInt(seg[4].trim()) & 0xff) << 8
                                | (Integer.parseInt(seg[5].trim()) & 0xff);
                        closePasv();
                        return "200 port ok";
                    } catch (NumberFormatException ignored) {
                    }
                }
                return "501 bad port";
            }
            if ("LIST".equals(cmd) || "NLST".equals(cmd)) {
                File dir = cwd;
                if (arg != null && arg.length() > 0 && !arg.startsWith("-")) {
                    File t = resolve(arg);
                    if (t.isDirectory()) {
                        dir = t;
                    } else if (t.isFile() && "NLST".equals(cmd)) {
                        Socket d = dataConn();
                        if (d == null) {
                            return "425 no data connection";
                        }
                        try {
                            OutputStream dout = d.getOutputStream();
                            dout.write((t.getName() + "\r\n").getBytes("UTF-8"));
                            dout.flush();
                        } finally {
                            try {
                                d.close();
                            } catch (IOException ignored) {
                            }
                        }
                        return "226 transfer ok";
                    }
                }
                Socket d = dataConn();
                if (d == null) {
                    return "425 no data connection";
                }
                try {
                    OutputStream dout = d.getOutputStream();
                    File[] files = dir.listFiles();
                    if (files != null) {
                        List<File> dirs = new ArrayList<File>();
                        List<File> fs = new ArrayList<File>();
                        for (File x : files) {
                            if (x.isDirectory()) {
                                dirs.add(x);
                            } else {
                                fs.add(x);
                            }
                        }
                        Collections.sort(dirs);
                        Collections.sort(fs);
                        SimpleDateFormat df = new SimpleDateFormat("MMM dd HH:mm", Locale.ENGLISH);
                        if ("LIST".equals(cmd)) {
                            for (File x : dirs) {
                                dout.write(("drwxrwxr-x 1 owner group               "
                                        + String.format("%12d", x.length()) + " "
                                        + df.format(new Date(x.lastModified())) + " "
                                        + x.getName() + "\r\n").getBytes("UTF-8"));
                            }
                            for (File x : fs) {
                                dout.write(("-rw-rw-r-- 1 owner group               "
                                        + String.format("%12d", x.length()) + " "
                                        + df.format(new Date(x.lastModified())) + " "
                                        + x.getName() + "\r\n").getBytes("UTF-8"));
                            }
                        } else {
                            for (File x : dirs) {
                                dout.write((x.getName() + "\r\n").getBytes("UTF-8"));
                            }
                            for (File x : fs) {
                                dout.write((x.getName() + "\r\n").getBytes("UTF-8"));
                            }
                        }
                    }
                    dout.flush();
                } finally {
                    try {
                        d.close();
                    } catch (IOException ignored) {
                    }
                }
                return "226 transfer complete";
            }
            if ("RETR".equals(cmd)) {
                File f = resolve(arg);
                if (!f.isFile() || !f.canRead()) {
                    return "550 no such file";
                }
                Socket d = dataConn();
                if (d == null) {
                    return "425 no data connection";
                }
                try {
                    send(out, "150 opening data connection");
                    OutputStream dout = d.getOutputStream();
                    byte[] buf = new byte[65536];
                    InputStream fin = new java.io.FileInputStream(f);
                    try {
                        int n;
                        while ((n = fin.read(buf)) > 0) {
                            dout.write(buf, 0, n);
                        }
                        dout.flush();
                    } finally {
                        try {
                            fin.close();
                        } catch (IOException ignored) {
                        }
                    }
                } finally {
                    try {
                        d.close();
                    } catch (IOException ignored) {
                    }
                }
                return "226 transfer complete";
            }
            if ("STOR".equals(cmd) || "APPE".equals(cmd)) {
                File f = resolve(arg);
                File parent = f.getParentFile();
                if (parent == null || (!parent.isDirectory() && !parent.mkdirs())) {
                    return "550 cannot create path";
                }
                Socket d = dataConn();
                if (d == null) {
                    return "425 no data connection";
                }
                try {
                    send(out, "150 ready to receive");
                    InputStream din = d.getInputStream();
                    FileOutputStream fout = new FileOutputStream(f, "APPE".equals(cmd));
                    try {
                        byte[] buf = new byte[65536];
                        int n;
                        while ((n = din.read(buf)) > 0) {
                            fout.write(buf, 0, n);
                        }
                    } finally {
                        try {
                            fout.close();
                        } catch (IOException ignored) {
                        }
                    }
                } finally {
                    try {
                        d.close();
                    } catch (IOException ignored) {
                    }
                }
                return "226 transfer complete";
            }
            if ("DELE".equals(cmd)) {
                File f = resolve(arg);
                return (f.isFile() && f.delete()) ? "250 deleted" : "550 cannot delete";
            }
            if ("MKD".equals(cmd) || "XMKD".equals(cmd)) {
                File f = resolve(arg);
                return f.mkdirs() ? "257 created" : "550 cannot create";
            }
            if ("RMD".equals(cmd) || "XRMD".equals(cmd)) {
                File f = resolve(arg);
                File[] inside = f.listFiles();
                if (inside != null && inside.length > 0) {
                    return "550 directory not empty";
                }
                return f.delete() ? "250 removed" : "550 cannot remove";
            }
            if ("SIZE".equals(cmd)) {
                File f = resolve(arg);
                return f.isFile() ? "213 " + f.length() : "550 no such file";
            }
            if ("MDTM".equals(cmd)) {
                File f = resolve(arg);
                if (f.isFile()) {
                    SimpleDateFormat gmt = new SimpleDateFormat("yyyyMMddHHmmss", Locale.US);
                    gmt.setTimeZone(java.util.TimeZone.getTimeZone("GMT"));
                    return "213 " + gmt.format(new Date(f.lastModified()));
                }
                return "550 no such file";
            }
            if ("REST".equals(cmd)) {
                return "350 restart ok (ignored, stream from start)";
            }
            if ("ABOR".equals(cmd)) {
                return "226 abort ok";
            }
            return "502 command not implemented: " + cmd;
        }

        private File resolve(String arg) {
            File f;
            if (arg == null || arg.length() == 0) {
                return cwd;
            }
            if (arg.startsWith("/")) {
                f = new File(root, arg);
            } else {
                f = new File(cwd, arg);
            }
            try {
                f = f.getCanonicalFile();
            } catch (IOException ignored) {
            }
            String rp = root.getPath();
            if (!f.getPath().equals(rp) && !f.getPath().startsWith(rp + File.separator)) {
                return root;
            }
            return f;
        }

        private String rel(File f) {
            String p = f.getPath();
            String rp = root.getPath();
            if (p.equals(rp)) {
                return "/";
            }
            return p.substring(rp.length());
        }

        private Socket dataConn() {
            try {
                if (pasv != null) {
                    Socket s = pasv.accept();
                    closePasv();
                    return s;
                }
                if (portHost != null && portPort > 0) {
                    return new Socket(portHost, portPort);
                }
            } catch (IOException ignored) {
            }
            return null;
        }

        private void closePasv() {
            if (pasv != null) {
                try {
                    pasv.close();
                } catch (IOException ignored) {
                }
                pasv = null;
            }
        }

        private byte[] localIpBytes() {
            String forced = sPasvHost;
            if (forced != null && !forced.isEmpty()) {
                try {
                    byte[] raw = InetAddress.getByName(forced).getAddress();
                    if (raw != null && raw.length == 4) {
                        return raw;
                    }
                } catch (Throwable ignored) {
                }
            }
            try {
                String ip = HttpFileServer.localIp();
                String[] seg = ip.split("\\.");
                if (seg.length == 4) {
                    return new byte[]{(byte) Integer.parseInt(seg[0]),
                            (byte) Integer.parseInt(seg[1]),
                            (byte) Integer.parseInt(seg[2]),
                            (byte) Integer.parseInt(seg[3])};
                }
            } catch (Throwable ignored) {
            }
            return new byte[]{10, 0, 0, 2};
        }
    }
}
