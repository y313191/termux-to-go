package com.termux.app.ux;

import android.content.Context;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.List;

/**
 * Embedded HTTP file server: a small JSON API plus a modern single page file
 * browser served from assets/webui/index.html. Pure java.net, no external
 * dependencies. Anonymous access on the LAN.
 */
public final class HttpFileServer extends Thread {

    private static final Object LOCK = new Object();
    /** Largest file the web editor will load (and accept back) as text. */
    private static final int TEXT_EDIT_LIMIT = 4 * 1024 * 1024;
    private static HttpFileServer sInstance;
    private static int sPort = -1;
    /** Cached bytes of assets/webui/index.html. */
    private static volatile byte[] sIndexHtml;

    private final File root;
    private final int port;
    private volatile boolean running = true;
    private final ServerSocket serverSocket;

    private HttpFileServer(File root, int port, ServerSocket ss) {
        super("http-file-server");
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
        if (sInstance != null) {
            return sInstance.root;
        }
        return ServerRoot.resolveFor(ServerRoot.SVC_WEB);
    }

    /** Start the server; returns listening URL or null on failure. */
    public static String startServer() {
        synchronized (LOCK) {
            if (isRunning()) {
                return "http://" + localIp() + ":" + sPort;
            }
            File root = ServerRoot.resolveFor(ServerRoot.SVC_WEB);
            if (root == null || !root.canRead()) {
                return null;
            }
            for (int p = 8090; p <= 8099; p++) {
                try {
                    ServerSocket ss = new ServerSocket(p, 64, InetAddress.getByName("0.0.0.0"));
                    HttpFileServer h = new HttpFileServer(root, p, ss);
                    sInstance = h;
                    sPort = p;
                    h.start();
                    return "http://" + localIp() + ":" + p;
                } catch (IOException e) {
                    // port busy, try next
                }
            }
            return null;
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
                s.setSoTimeout(15000);
                Thread t = new Thread(new Handler(s), "http-conn");
                t.setDaemon(true);
                t.start();
            } catch (IOException e) {
                if (!running) {
                    break;
                }
            }
        }
    }

    private class Handler implements Runnable {
        private final Socket sock;

        Handler(Socket s) {
            this.sock = s;
        }

        @Override
        public void run() {
            try {
                handle();
            } catch (Throwable ignored) {
            } finally {
                try {
                    sock.close();
                } catch (IOException ignored) {
                }
            }
        }

        private void handle() throws IOException {
            InputStream in = sock.getInputStream();
            OutputStream out = sock.getOutputStream();
            String reqLine = readLine(in);
            if (reqLine == null || reqLine.length() == 0) {
                return;
            }
            String[] parts = reqLine.split(" ");
            if (parts.length < 2) {
                return;
            }
            String method = parts[0];
            String rawPath = parts[1];
            long rangeStart = -1;
            long rangeEnd = -1;
            boolean isRange = false;
            long contentLength = -1;
            String contentType = null;
            boolean jsonUpload = false;
            // read headers
            String line;
            while ((line = readLine(in)) != null && line.length() > 0) {
                String lower = line.toLowerCase();
                if (lower.startsWith("x-ux-upload:")) {
                    jsonUpload = true;
                } else if (lower.startsWith("range:")) {
                    String spec = line.substring(6).trim(); // bytes=START-END
                    int eq = spec.indexOf('=');
                    if (eq >= 0) {
                        String[] seg = spec.substring(eq + 1).split("-");
                        try {
                            rangeStart = Long.parseLong(seg[0].trim());
                            if (seg.length > 1 && seg[1].trim().length() > 0) {
                                rangeEnd = Long.parseLong(seg[1].trim());
                            }
                            isRange = true;
                        } catch (NumberFormatException ignored) {
                        }
                    }
                } else if (lower.startsWith("content-length:")) {
                    try {
                        contentLength = Long.parseLong(line.substring(15).trim());
                    } catch (NumberFormatException ignored) {
                    }
                } else if (lower.startsWith("content-type:")) {
                    contentType = line.substring(13).trim();
                }
            }
            if (!"GET".equals(method) && !"HEAD".equals(method) && !"POST".equals(method)) {
                writeStatus(out, 405, "Method Not Allowed");
                endHeaders(out);
                return;
            }
            String path = rawPath;
            int q = path.indexOf('?');
            if (q >= 0) {
                path = path.substring(0, q);
            }
            try {
                path = URLDecoder.decode(path, "UTF-8");
            } catch (Exception ignored) {
            }
            if (path.startsWith("/")) {
                path = path.substring(1);
            }
            // Reserved namespace for the web UI's own JSON endpoints.
            if (path.startsWith("__ux/")) {
                handleApi(in, out, method, path, rawPath, contentLength, contentType);
                return;
            }
            File f;
            try {
                f = new File(root, path).getCanonicalFile();
            } catch (IOException e) {
                writeStatus(out, 400, "Bad Request");
                endHeaders(out);
                return;
            }
            String rootPath;
            try {
                rootPath = root.getCanonicalPath();
            } catch (IOException e) {
                rootPath = root.getAbsolutePath();
            }
            if (!f.getPath().equals(rootPath) && !f.getPath().startsWith(rootPath + File.separator)) {
                writeStatus(out, 403, "Forbidden");
                endHeaders(out);
                return;
            }
            if (f.isDirectory()) {
                if ("POST".equals(method)) {
                    doUpload(in, out, contentType, contentLength, f, "/" + path, jsonUpload);
                    return;
                }
                byte[] body = indexHtml();
                if (body == null) {
                    writeStatus(out, 500, "Web UI Missing");
                    endHeaders(out);
                    return;
                }
                writeStatus(out, 200, "OK");
                out.write(("Content-Type: text/html; charset=utf-8\r\n").getBytes());
                out.write(("Content-Length: " + body.length + "\r\n").getBytes());
                out.write("Cache-Control: no-cache\r\n".getBytes());
                out.write("Connection: close\r\n\r\n".getBytes());
                if ("GET".equals(method)) {
                    out.write(body);
                }
                return;
            }
            if ("POST".equals(method)) {
                writeStatus(out, 405, "Method Not Allowed");
                endHeaders(out);
                return;
            }
            if (!f.isFile() || !f.canRead()) {
                writeStatus(out, 404, "Not Found");
                endHeaders(out);
                return;
            }
            long total = f.length();
            if (total == 0) {
                // An empty file used to fall through the range check below and
                // answer 416, which broke downloads of zero byte files.
                writeStatus(out, 200, "OK");
                out.write(("Content-Type: " + mime(f.getName()) + "\r\n").getBytes());
                out.write("Content-Length: 0\r\nAccept-Ranges: bytes\r\nConnection: close\r\n\r\n".getBytes());
                return;
            }
            long start = 0;
            long end = total - 1;
            boolean partial = false;
            if (isRange) {
                if (rangeStart >= 0) {
                    // clamp instead of trusting the client: "bytes=100-50" used
                    // to produce a negative Content-Length.
                    start = Math.min(rangeStart, total - 1);
                    end = total - 1;
                    if (rangeEnd >= start) {
                        end = Math.min(rangeEnd, total - 1);
                    }
                    partial = true;
                } else if (rangeEnd >= 0) {
                    // suffix range: last N bytes
                    start = Math.max(0, total - rangeEnd);
                    end = total - 1;
                    partial = true;
                }
            }
            if (start >= total || end < start) {
                writeStatus(out, 416, "Requested Range Not Satisfiable");
                endHeaders(out);
                return;
            }
            long len = end - start + 1;
            if (partial) {
                out.write("HTTP/1.1 206 Partial Content\r\n".getBytes());
                out.write(("Content-Range: bytes " + start + "-" + end + "/" + total + "\r\n").getBytes());
            } else {
                writeStatus(out, 200, "OK");
            }
            out.write(("Content-Type: " + mime(f.getName()) + "\r\n").getBytes());
            out.write(("Content-Length: " + len + "\r\n").getBytes());
            out.write("Accept-Ranges: bytes\r\n".getBytes());
            out.write("Connection: close\r\n\r\n".getBytes());
            if ("GET".equals(method)) {
                streamFile(f, out, start, len);
            }
        }

        /** JSON endpoints used by the web UI: listing, reading text and saving text. */
        private void handleApi(InputStream in, OutputStream out, String method, String path, String rawPath,
                long contentLength, String contentType) throws IOException {
            if ("POST".equals(method)) {
                if ("__ux/save".equals(path)) {
                    handleSave(in, out, rawPath, contentLength, contentType);
                    return;
                }
                writeJson(out, 405, "{\"ok\":false,\"error\":\"method not allowed\"}");
                return;
            }
            if (!"GET".equals(method) && !"HEAD".equals(method)) {
                writeJson(out, 405, "{\"ok\":false,\"error\":\"method not allowed\"}");
                return;
            }
            if ("__ux/text".equals(path)) {
                handleText(out, rawPath);
                return;
            }
            if (!"__ux/list".equals(path)) {
                writeJson(out, 404, "{\"ok\":false,\"error\":\"unknown endpoint\"}");
                return;
            }
            String dir = queryParam(rawPath, "path");
            File f = resolveInRoot(dir);
            if (f == null) {
                writeJson(out, 404, "{\"ok\":false,\"error\":\"not found\"}");
                return;
            }
            if (!f.isDirectory()) {
                writeJson(out, 404, "{\"ok\":false,\"error\":\"not a directory\"}");
                return;
            }
            if (!f.canRead()) {
                writeJson(out, 403, "{\"ok\":false,\"error\":\"permission denied\"}");
                return;
            }
            writeJson(out, 200, directoryJson(f));
        }

        /** Guarded path resolution inside the served root. */
        private File resolveInRoot(String rel) {
            try {
                String p = rel == null ? "" : rel;
                while (p.startsWith("/")) {
                    p = p.substring(1);
                }
                File f = new File(root, p).getCanonicalFile();
                String rp = root.getCanonicalPath();
                if (!f.getPath().equals(rp) && !f.getPath().startsWith(rp + File.separator)) {
                    return null;
                }
                return f;
            } catch (Throwable t) {
                return null;
            }
        }

        private String directoryJson(File dir) {
            String rel;
            try {
                String cdir = dir.getCanonicalPath();
                String croot = root.getCanonicalPath();
                rel = cdir.equals(croot) ? "/" : cdir.substring(croot.length());
                if (!rel.startsWith("/")) {
                    rel = "/" + rel;
                }
            } catch (Throwable t) {
                rel = "/";
            }
            StringBuilder sb = new StringBuilder(4096);
            sb.append("{\"ok\":true,\"path\":").append(jsonStr(rel))
                    .append(",\"root\":").append(jsonStr(rootLabel(root)));
            long free = -1;
            long total = -1;
            try {
                android.os.StatFs st = new android.os.StatFs(dir.getPath());
                free = st.getAvailableBytes();
                total = st.getTotalBytes();
            } catch (Throwable ignored) {
            }
            sb.append(",\"free\":").append(free).append(",\"total\":").append(total);
            sb.append(",\"items\":[");
            File[] files = dir.listFiles();
            int n = 0;
            if (files != null) {
                for (File x : files) {
                    boolean isDir;
                    try {
                        isDir = x.isDirectory();
                    } catch (Throwable t) {
                        continue;
                    }
                    if (n++ > 0) {
                        sb.append(',');
                    }
                    sb.append("{\"n\":").append(jsonStr(x.getName()))
                            .append(",\"d\":").append(isDir)
                            .append(",\"s\":").append(isDir ? 0 : x.length())
                            .append(",\"m\":").append(x.lastModified());
                    if (isDir) {
                        File[] inner = x.listFiles();
                        sb.append(",\"c\":").append(inner == null ? -1 : inner.length);
                    } else {
                        sb.append(",\"t\":").append(jsonStr(typeOf(x.getName())));
                    }
                    sb.append('}');
                }
            }
            sb.append("]}");
            return sb.toString();
        }

        /**
         * GET /__ux/text?path=/file[&max=bytes] — the file's contents as a string.
         *
         * <p>Lets the web UI show (and then edit) a text file instead of forcing a download: the
         * browser only renders a handful of types inline and treats everything else as an
         * attachment. The body is capped (1 MiB by default, 4 MiB max) so a huge log cannot exhaust
         * the heap, and files containing NUL bytes are reported as binary instead of being turned
         * into mojibake.
         *
         * <p>The response also carries the detected encoding ({@code enc}), whether a BOM is
         * present and whether the file uses CRLF line endings, so a client can write the exact
         * same bytes back after editing a GBK script or a Windows-style config.
         */
        private void handleText(OutputStream out, String rawPath) throws IOException {
            File f = resolveInRoot(queryParam(rawPath, "path"));
            if (f == null || !f.isFile() || !f.canRead()) {
                writeJson(out, 404, "{\"ok\":false,\"error\":\"not found\"}");
                return;
            }
            long size = f.length();
            int limit = 1024 * 1024;
            try {
                int asked = Integer.parseInt(queryParam(rawPath, "max").trim());
                if (asked > 0) {
                    limit = Math.min(Math.max(asked, 4096), TEXT_EDIT_LIMIT);
                }
            } catch (Throwable ignored) {
            }
            int want = (int) Math.min(size, (long) limit);
            byte[] buf = new byte[want];
            int read = 0;
            java.io.FileInputStream in = new java.io.FileInputStream(f);
            try {
                while (read < want) {
                    int n = in.read(buf, read, want - read);
                    if (n < 0) {
                        break;
                    }
                    read += n;
                }
            } finally {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
            int probe = Math.min(read, 8192);
            for (int i = 0; i < probe; i++) {
                if (buf[i] == 0) {
                    writeJson(out, 200, "{\"ok\":false,\"binary\":true,\"error\":\"binary file\","
                            + "\"size\":" + size + "}");
                    return;
                }
            }
            boolean utf8Bom = read >= 3 && (buf[0] & 0xFF) == 0xEF && (buf[1] & 0xFF) == 0xBB
                    && (buf[2] & 0xFF) == 0xBF;
            int off = utf8Bom ? 3 : 0;
            String enc = "utf-8";
            String text = null;
            try {
                java.nio.charset.CharsetDecoder dec = java.nio.charset.Charset.forName("UTF-8")
                        .newDecoder()
                        .onMalformedInput(java.nio.charset.CodingErrorAction.REPORT)
                        .onUnmappableCharacter(java.nio.charset.CodingErrorAction.REPORT);
                text = dec.decode(java.nio.ByteBuffer.wrap(buf, off, read - off)).toString();
            } catch (Throwable notUtf8) {
                text = null;
            }
            if (text == null) {
                // Chinese users routinely edit GBK files copied from Windows, so try GB18030
                // (a superset of GBK/GB2312) before falling back to a lossy read.
                try {
                    text = new String(buf, off, read - off, "GB18030");
                    enc = "gb18030";
                } catch (Throwable t) {
                    text = new String(buf, off, read - off, "UTF-8");
                }
            }
            boolean crlf = text.indexOf("\r\n") >= 0;
            StringBuilder sb = new StringBuilder(read + 200);
            sb.append("{\"ok\":true,\"size\":").append(size)
                    .append(",\"shown\":").append(read)
                    .append(",\"truncated\":").append(read < size)
                    .append(",\"enc\":").append(jsonStr(enc))
                    .append(",\"bom\":").append(utf8Bom)
                    .append(",\"crlf\":").append(crlf)
                    .append(",\"text\":").append(jsonStr(text))
                    .append('}');
            writeJson(out, 200, sb.toString());
        }

        /**
         * POST /__ux/save?path=/file&enc=&bom=&crlf= — overwrite a text file.
         *
         * <p>The request body is always UTF-8 (that is all a browser can produce); {@code enc} is
         * the encoding the file used before editing, so a GBK file is written back as GBK. The
         * write goes through a temp file in the same directory and is renamed over the original,
         * so an interrupted save cannot leave a half written file behind.
         */
        private void handleSave(InputStream in, OutputStream out, String rawPath, long contentLength,
                String contentType) throws IOException {
            if (contentLength < 0) {
                writeJson(out, 411, "{\"ok\":false,\"error\":\"length required\"}");
                return;
            }
            if (contentLength > (long) TEXT_EDIT_LIMIT * 4) {
                writeJson(out, 413, "{\"ok\":false,\"error\":\"file too large to edit\"}");
                return;
            }
            // Drain the body before any check that can answer with an error: leaving unread
            // bytes in the socket makes the peer see a reset instead of our JSON.
            byte[] body = readBody(in, (int) contentLength);
            if (body == null) {
                writeJson(out, 400, "{\"ok\":false,\"error\":\"truncated body\"}");
                return;
            }
            File f = resolveInRoot(queryParam(rawPath, "path"));
            if (f == null) {
                writeJson(out, 404, "{\"ok\":false,\"error\":\"not found\"}");
                return;
            }
            if (f.isDirectory()) {
                writeJson(out, 400, "{\"ok\":false,\"error\":\"is a directory\"}");
                return;
            }
            File parent = f.getParentFile();
            if (parent == null || !parent.isDirectory()) {
                writeJson(out, 404, "{\"ok\":false,\"error\":\"directory missing\"}");
                return;
            }
            if (f.exists() && (!f.isFile() || !f.canWrite())) {
                writeJson(out, 403, "{\"ok\":false,\"error\":\"permission denied\"}");
                return;
            }
            if (!parent.canWrite()) {
                writeJson(out, 403, "{\"ok\":false,\"error\":\"directory not writable\"}");
                return;
            }
            String enc = queryParam(rawPath, "enc").trim().toLowerCase();
            if (enc.length() == 0) {
                enc = "utf-8";
            }
            java.nio.charset.Charset cs;
            try {
                cs = charsetOf(enc);
            } catch (Throwable bad) {
                writeJson(out, 400, "{\"ok\":false,\"error\":\"unsupported encoding\"}");
                return;
            }
            boolean bom = "1".equals(queryParam(rawPath, "bom"));
            boolean crlf = "1".equals(queryParam(rawPath, "crlf"));
            String text = new String(body, "UTF-8");
            if (crlf) {
                text = text.replace("\r\n", "\n").replace("\n", "\r\n");
            }
            byte[] data = text.getBytes(cs);
            if (bom && "utf-8".equals(cs.name().toLowerCase())) {
                byte[] withBom = new byte[data.length + 3];
                withBom[0] = (byte) 0xEF;
                withBom[1] = (byte) 0xBB;
                withBom[2] = (byte) 0xBF;
                System.arraycopy(data, 0, withBom, 3, data.length);
                data = withBom;
            }
            boolean wasExec = f.canExecute();
            // Remember the exact permission bits: a renamed temp file comes back as 0666/0777,
            // which would break scripts and make ssh refuse to read a private key.
            String mode = f.exists() ? modeOf(f) : null;
            File tmp = new File(parent, "." + f.getName() + ".uxsavetmp");
            java.io.FileOutputStream fo = new java.io.FileOutputStream(tmp);
            try {
                fo.write(data);
                fo.flush();
                try {
                    fo.getFD().sync();
                } catch (Throwable ignored) {
                }
            } finally {
                try {
                    fo.close();
                } catch (IOException ignored) {
                }
            }
            boolean renamed = tmp.renameTo(f);
            if (!renamed) {
                // rename() can fail on odd storage backends; write in place as a fallback.
                java.io.FileOutputStream direct = new java.io.FileOutputStream(f);
                try {
                    direct.write(data);
                    direct.flush();
                } finally {
                    try {
                        direct.close();
                    } catch (IOException ignored) {
                    }
                }
                try {
                    tmp.delete();
                } catch (Throwable ignored) {
                }
            } else {
                if (mode != null) {
                    chmod(f, mode);
                } else {
                    f.setReadable(true, false);
                    f.setWritable(true, false);
                    if (wasExec) {
                        f.setExecutable(true, false);
                    }
                }
            }
            StringBuilder sb = new StringBuilder(96);
            sb.append("{\"ok\":true,\"size\":").append(f.length())
                    .append(",\"enc\":").append(jsonStr(enc))
                    .append(",\"saved\":").append(data.length)
                    .append('}');
            writeJson(out, 200, sb.toString());
        }

        /** Numeric permission bits of an existing file ("644"), or null when unknown. */
        private String modeOf(File f) {
            try {
                Process p = Runtime.getRuntime().exec(
                        new String[]{"/system/bin/stat", "-c", "%a", f.getAbsolutePath()});
                java.io.BufferedReader r = new java.io.BufferedReader(
                        new java.io.InputStreamReader(p.getInputStream()));
                String line = r.readLine();
                r.close();
                p.waitFor();
                if (line != null) {
                    String m = line.trim();
                    if (m.matches("[0-7]{3,4}")) {
                        return m;
                    }
                }
            } catch (Throwable ignored) {
            }
            return null;
        }

        private void chmod(File f, String mode) {
            try {
                Runtime.getRuntime().exec(
                        new String[]{"/system/bin/chmod", mode, f.getAbsolutePath()}).waitFor();
            } catch (Throwable ignored) {
            }
        }

        /** Read exactly {@code len} bytes from a request body, or null when the peer hung up. */
        private byte[] readBody(InputStream in, int len) throws IOException {
            byte[] buf = new byte[len];
            int read = 0;
            while (read < len) {
                int n = in.read(buf, read, len - read);
                if (n < 0) {
                    return null;
                }
                read += n;
            }
            return buf;
        }

        private void streamFile(File f, OutputStream out, long start, long len) throws IOException {
            java.io.RandomAccessFile raf = new java.io.RandomAccessFile(f, "r");
            try {
                byte[] buf = new byte[65536];
                raf.seek(start);
                long remaining = len;
                while (remaining > 0) {
                    int n = raf.read(buf, 0, (int) Math.min(buf.length, remaining));
                    if (n < 0) {
                        break;
                    }
                    out.write(buf, 0, n);
                    remaining -= n;
                }
                out.flush();
            } finally {
                try {
                    raf.close();
                } catch (IOException ignored) {
                }
            }
        }

        /** Streamed multipart/form-data upload: saves every file part into dir. */
        private void doUpload(InputStream in, OutputStream out, String contentType, long contentLength,
                File dir, String displayPath, boolean jsonUpload) throws IOException {
            try {
                String boundary = null;
                if (contentType != null) {
                    String lower = contentType.toLowerCase();
                    if (lower.contains("multipart/form-data")) {
                        int bi = lower.indexOf("boundary=");
                        if (bi >= 0) {
                            boundary = contentType.substring(bi + 9).trim();
                            if (boundary.startsWith("\"") && boundary.endsWith("\"") && boundary.length() >= 2) {
                                boundary = boundary.substring(1, boundary.length() - 1);
                            }
                        }
                    }
                }
                if (boundary == null || boundary.length() == 0 || contentLength <= 0) {
                    writeStatus(out, 400, "Bad Request");
                    endHeaders(out);
                    return;
                }
                java.io.BufferedInputStream bin = new java.io.BufferedInputStream(in, 65536);
                byte[] first = ("--" + boundary).getBytes("ISO-8859-1");
                byte[] delim = ("\r\n--" + boundary).getBytes("ISO-8859-1");
                if (!scanFor(bin, first)) {
                    writeStatus(out, 400, "Bad Request");
                    endHeaders(out);
                    return;
                }
                readLine(bin); // consume rest of the first boundary line
                int saved = 0;
                StringBuilder names = new StringBuilder();
                while (true) {
                    // part headers
                    String filename = null;
                    String h;
                    boolean any = false;
                    while ((h = readLine(bin)) != null && h.length() > 0) {
                        any = true;
                        if (h.toLowerCase().startsWith("content-disposition:")) {
                            filename = parseFilename(h);
                        }
                    }
                    if (!any) {
                        break; // malformed / truncated
                    }
                    if (filename == null || filename.trim().length() == 0) {
                        // non-file field: discard content until next boundary
                        copyUntilBoundary(bin, null, delim);
                    } else {
                        File dest = uniqueTarget(dir, sanitizeName(filename));
                        java.io.BufferedOutputStream fout = new java.io.BufferedOutputStream(
                                new java.io.FileOutputStream(dest), 65536);
                        long size = copyUntilBoundary(bin, fout, delim);
                        dest.setLastModified(System.currentTimeMillis());
                        saved++;
                        if (names.length() > 0) {
                            names.append(',');
                        }
                        names.append(jsonStr(dest.getName()));
                        android.util.Log.i("HttpFileServer",
                                "uploaded " + dest.getName() + " " + size + " bytes -> " + dir);
                    }
                    String tail = readLine(bin);
                    if (tail == null || tail.startsWith("--")) {
                        break; // final boundary or EOF
                    }
                }
                if (saved == 0) {
                    writeStatus(out, 400, "Bad Request");
                    endHeaders(out);
                    return;
                }
                if (jsonUpload) {
                    writeJson(out, 200, "{\"ok\":true,\"saved\":[" + names + "]}");
                    return;
                }
                // redirect back to the listing (path segments must be encoded,
                // otherwise names with spaces or CJK break the header)
                String loc = encodePath(displayPath.endsWith("/") ? displayPath : displayPath + "/");
                writeStatus(out, 302, "Found");
                out.write(("Location: " + loc + "\r\n").getBytes());
                out.write("Content-Length: 0\r\nConnection: close\r\n\r\n".getBytes());
            } catch (Throwable t) {
                try {
                    writeStatus(out, 500, "Upload Failed");
                    endHeaders(out);
                } catch (IOException ignored) {
                }
            }
        }

        /**
         * Filename of a Content-Disposition header. Handles the plain UTF-8
         * "filename=" form (browsers send raw UTF-8 bytes, read back as
         * ISO-8859-1) and the RFC 5987 "filename*=UTF-8''..." form.
         */
        private String parseFilename(String header) {
            String result = null;
            int star = header.indexOf("filename*=");
            if (star >= 0) {
                int start = star + 10;
                int end = header.indexOf(';', start);
                String raw = (end > start ? header.substring(start, end) : header.substring(start)).trim();
                if (raw.startsWith("\"") && raw.endsWith("\"") && raw.length() >= 2) {
                    raw = raw.substring(1, raw.length() - 1);
                }
                int q1 = raw.indexOf("''");
                if (q1 > 0) {
                    raw = raw.substring(q1 + 2);
                }
                result = percentDecode(raw);
            }
            if (result == null) {
                int fi = header.indexOf("filename=\"");
                if (fi >= 0) {
                    int fe = header.indexOf('"', fi + 10);
                    if (fe > fi + 9) {
                        result = percentDecodeSafe(header.substring(fi + 10, fe));
                    }
                }
            }
            return result;
        }

        /** Scan the stream until the byte pattern occurs; consumes the pattern. */
        private boolean scanFor(java.io.InputStream in, byte[] pat) throws IOException {
            int pl = pat.length;
            byte[] tail = new byte[pl];
            int tl = 0;
            int c;
            while ((c = in.read()) >= 0) {
                if (tl == pl) {
                    System.arraycopy(tail, 1, tail, 0, pl - 1);
                    tail[pl - 1] = (byte) c;
                } else {
                    tail[tl++] = (byte) c;
                }
                if (tl == pl && java.util.Arrays.equals(tail, pat)) {
                    return true;
                }
            }
            return false;
        }

        /** Copy part content until the boundary delimiter; returns bytes written. */
        private long copyUntilBoundary(java.io.InputStream in, OutputStream dest, byte[] delim)
                throws IOException {
            int dl = delim.length;
            byte[] tail = new byte[dl];
            int tl = 0;
            long count = 0;
            int c;
            while ((c = in.read()) >= 0) {
                if (tl == dl) {
                    if (dest != null) {
                        dest.write(tail[0]);
                    }
                    System.arraycopy(tail, 1, tail, 0, dl - 1);
                    tail[dl - 1] = (byte) c;
                } else {
                    tail[tl++] = (byte) c;
                }
                if (tl == dl && java.util.Arrays.equals(tail, delim)) {
                    break;
                }
                count++;
            }
            if (dest != null) {
                dest.flush();
                dest.close();
            }
            return count;
        }
    }

    private static String readLine(InputStream in) throws IOException {
        StringBuilder sb = new StringBuilder(128);
        int c;
        while ((c = in.read()) >= 0) {
            if (c == '\n') {
                break;
            }
            if (c != '\r') {
                sb.append((char) c);
            }
            if (sb.length() > 8192) {
                break;
            }
        }
        return sb.toString();
    }

    private static void writeStatus(OutputStream out, int code, String msg) throws IOException {
        out.write(("HTTP/1.1 " + code + " " + msg + "\r\n").getBytes());
    }

    private static void endHeaders(OutputStream out) throws IOException {
        out.write("Content-Length: 0\r\nConnection: close\r\n\r\n".getBytes());
    }

    /** Bytes of the single page UI shipped inside the APK. */
    private static byte[] indexHtml() {
        byte[] cached = sIndexHtml;
        if (cached != null) {
            return cached;
        }
        Context ctx = ServerRoot.context();
        if (ctx == null) {
            return null;
        }
        InputStream in = null;
        try {
            in = ctx.getAssets().open("webui/index.html");
            java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream(65536);
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) {
                bo.write(buf, 0, n);
            }
            byte[] out = bo.toByteArray();
            sIndexHtml = out;
            return out;
        } catch (Throwable t) {
            android.util.Log.e("HttpFileServer", "web UI asset missing: " + t);
            return null;
        } finally {
            try {
                if (in != null) {
                    in.close();
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private static void writeJson(OutputStream out, int code, String json) throws IOException {
        byte[] body = json.getBytes("UTF-8");
        writeStatus(out, code, code == 200 ? "OK" : "Error");
        out.write("Content-Type: application/json; charset=utf-8\r\n".getBytes());
        out.write(("Content-Length: " + body.length + "\r\n").getBytes());
        out.write("Cache-Control: no-store\r\n".getBytes());
        out.write("Connection: close\r\n\r\n".getBytes());
        out.write(body);
    }

    private static String jsonStr(String s) {
        if (s == null) {
            return "null";
        }
        StringBuilder b = new StringBuilder(s.length() + 2);
        b.append('"');
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '"') {
                b.append("\\\"");
            } else if (c == '\\') {
                b.append("\\\\");
            } else if (c == '\n') {
                b.append("\\n");
            } else if (c == '\r') {
                b.append("\\r");
            } else if (c == '\t') {
                b.append("\\t");
            } else if (c < 0x20) {
                b.append(String.format("\\u%04x", (int) c));
            } else {
                b.append(c);
            }
        }
        b.append('"');
        return b.toString();
    }

    /** Value of one query parameter inside a raw (still encoded) request target. */
    private static String queryParam(String rawPath, String key) {
        int q = rawPath.indexOf('?');
        if (q < 0) {
            return "";
        }
        String query = rawPath.substring(q + 1);
        for (String pair : query.split("&")) {
            int eq = pair.indexOf('=');
            String k = eq >= 0 ? pair.substring(0, eq) : pair;
            if (!key.equals(k)) {
                continue;
            }
            String v = eq >= 0 ? pair.substring(eq + 1) : "";
            try {
                return URLDecoder.decode(v, "UTF-8");
            } catch (Throwable t) {
                return v;
            }
        }
        return "";
    }

    /** Percent decoded UTF-8 that keeps literal plus signs. */
    private static String percentDecode(String s) {
        try {
            return URLDecoder.decode(s.replace("+", "%2B"), "UTF-8");
        } catch (Throwable t) {
            return s;
        }
    }

    /** A string holding raw UTF-8 bytes read as ISO-8859-1, decoded properly. */
    private static String percentDecodeSafe(String s) {
        try {
            return new String(s.getBytes("ISO-8859-1"), "UTF-8");
        } catch (Throwable t) {
            return s;
        }
    }

    /** Encode every segment of a decoded path so it is a legal URL. */
    private static String encodePath(String path) {
        StringBuilder out = new StringBuilder(path.length() + 16);
        for (String seg : path.split("/")) {
            if (seg.length() == 0) {
                continue;
            }
            out.append('/');
            try {
                out.append(URLEncoder.encode(seg, "UTF-8").replace("+", "%20"));
            } catch (Throwable t) {
                out.append(seg);
            }
        }
        if (path.endsWith("/") || out.length() == 0) {
            out.append('/');
        }
        return out.toString();
    }

    /** Type key by file name, drives icon color/glyph. */
    private static String typeOf(String name) {
        String n = name.toLowerCase();
        if (n.endsWith(".mp4") || n.endsWith(".mkv") || n.endsWith(".avi") || n.endsWith(".mov")
                || n.endsWith(".3gp") || n.endsWith(".webm") || n.endsWith(".flv") || n.endsWith(".ts")) {
            return "video";
        }
        if (n.endsWith(".mp3") || n.endsWith(".flac") || n.endsWith(".wav") || n.endsWith(".aac")
                || n.endsWith(".ogg") || n.endsWith(".m4a") || n.endsWith(".wma")) {
            return "audio";
        }
        if (n.endsWith(".jpg") || n.endsWith(".jpeg") || n.endsWith(".png") || n.endsWith(".gif")
                || n.endsWith(".webp") || n.endsWith(".bmp") || n.endsWith(".svg") || n.endsWith(".heic")) {
            return "image";
        }
        if (n.endsWith(".apk")) {
            return "apk";
        }
        if (n.endsWith(".zip") || n.endsWith(".rar") || n.endsWith(".7z") || n.endsWith(".tar")
                || n.endsWith(".gz") || n.endsWith(".bz2")) {
            return "zip";
        }
        if (n.endsWith(".pdf") || n.endsWith(".doc") || n.endsWith(".docx") || n.endsWith(".xls")
                || n.endsWith(".xlsx") || n.endsWith(".ppt") || n.endsWith(".pptx")
                || n.endsWith(".epub")) {
            return "doc";
        }
        if (isTextName(n)) {
            return "text";
        }
        return "file";
    }

    /** Extensions (and bare names) the web UI can open in its text editor. */
    private static boolean isTextName(String n) {
        // Named files such as Makefile/.bashrc have no extension at all.
        if (n.indexOf('.') < 0) {
            return n.equals("makefile") || n.equals("dockerfile") || n.equals("readme")
                    || n.equals("license") || n.equals("changelog") || n.equals("authors")
                    || n.equals("notice") || n.equals("hosts") || n.equals("fstab")
                    || n.equals("passwd") || n.equals("profile") || n.equals("bashrc")
                    || n.equals("zshrc") || n.equals("vimrc") || n.equals("gitignore")
                    || n.equals("gitattributes") || n.equals("editorconfig");
        }
        String dot = n.substring(n.lastIndexOf('.'));
        return TEXT_EXTENSIONS.contains(" " + dot.substring(1) + " ");
    }

    /** Space delimited allow list of text extensions (kept in sync with the web UI). */
    private static final String TEXT_EXTENSIONS = " txt md markdown mdx log sh bash zsh fish ksh ash"
            + " conf cfg ini properties env json jsonc json5 xml yml yaml toml py pyw pyi js mjs cjs ts"
            + " tsx jsx java kt kts gradle groovy c h cc cpp cxx hpp hh cs go rs rb rake php pl pm lua"
            + " sql css scss sass less html htm xhtml vue svelte svg csv tsv tex bib diff patch service"
            + " socket timer desktop rc rules swift dart asm s vim el awk sed tcl m mm proto graphql"
            + " gql lock lst pug haml erb ejs twig rst adoc org nfo dts dtsi mk cmake am in po pot"
            + " tf tfvars hcl dockerfile gitignore gitattributes gitconfig editorconfig npmrc yarnrc"
            + " babelrc eslintrc prettierrc htaccess plist xsd dtd wsdl jsp asp aspx cshtml razor"
            + " bat cmd ps1 psm1 reg vbs ahk applescript scpt nuspec props targets sln vcxproj csproj"
            + " smali classpath project iml mod sum work";

    /** Strip path separators and control chars from an uploaded filename. */
    private static String sanitizeName(String name) {
        String n = name.replace('\\', '/');
        int slash = n.lastIndexOf('/');
        if (slash >= 0) {
            n = n.substring(slash + 1);
        }
        StringBuilder sb = new StringBuilder(n.length());
        for (int i = 0; i < n.length(); i++) {
            char ch = n.charAt(i);
            if (ch >= 32 && ch != 127) {
                sb.append(ch);
            }
        }
        String out = sb.toString().trim();
        return out.length() == 0 ? "upload.bin" : out;
    }

    /** Resolve a non-existing target file; appends " (n)" before extension on clash. */
    private static File uniqueTarget(File dir, String name) {
        File f = new File(dir, name);
        if (!f.exists()) {
            return f;
        }
        int dot = name.lastIndexOf('.');
        String base = dot > 0 ? name.substring(0, dot) : name;
        String ext = dot > 0 ? name.substring(dot) : "";
        for (int i = 1; i < 1000; i++) {
            File cand = new File(dir, base + " (" + i + ")" + ext);
            if (!cand.exists()) {
                return cand;
            }
        }
        return new File(dir, "upload-" + System.currentTimeMillis() + ext);
    }

    /** Label of the root actually served, not the global selection. */
    private static String rootLabel(File root) {
        File home = ServerRoot.termuxHome();
        if (home != null) {
            try {
                if (root.getCanonicalPath().equals(home.getCanonicalPath())) {
                    return "Termux 主目录";
                }
            } catch (Throwable ignored) {
            }
        }
        return "内部存储";
    }

    private static String human(long n) {
        if (n < 1024) {
            return n + " B";
        }
        if (n < 1048576) {
            return String.format("%.1f KB", n / 1024.0);
        }
        if (n < 1073741824L) {
            return String.format("%.1f MB", n / 1048576.0);
        }
        return String.format("%.2f GB", n / 1073741824.0);
    }

    /** Map the encoding name reported by /__ux/text back to a real charset. */
    private static java.nio.charset.Charset charsetOf(String enc) {
        String e = enc.toLowerCase().trim();
        if (e.equals("utf8") || e.equals("utf-8") || e.equals("utf_8")) {
            return java.nio.charset.Charset.forName("UTF-8");
        }
        if (e.equals("gbk") || e.equals("gb2312") || e.equals("gb18030") || e.equals("cp936")) {
            return java.nio.charset.Charset.forName("GB18030");
        }
        if (e.equals("big5") || e.equals("big5-hkscs")) {
            return java.nio.charset.Charset.forName("Big5");
        }
        if (e.equals("utf-16") || e.equals("utf-16le")) {
            return java.nio.charset.Charset.forName("UTF-16LE");
        }
        return java.nio.charset.Charset.forName(enc);
    }

    private static String mime(String name) {
        String n = name.toLowerCase();
        if (n.endsWith(".html") || n.endsWith(".htm")) {
            return "text/html; charset=utf-8";
        }
        if (n.endsWith(".txt") || n.endsWith(".log") || n.endsWith(".sh") || n.endsWith(".conf")) {
            return "text/plain; charset=utf-8";
        }
        if (n.endsWith(".css")) {
            return "text/css";
        }
        if (n.endsWith(".js")) {
            return "application/javascript";
        }
        if (n.endsWith(".json")) {
            return "application/json";
        }
        if (n.endsWith(".jpg") || n.endsWith(".jpeg")) {
            return "image/jpeg";
        }
        if (n.endsWith(".png")) {
            return "image/png";
        }
        if (n.endsWith(".gif")) {
            return "image/gif";
        }
        if (n.endsWith(".svg")) {
            return "image/svg+xml";
        }
        if (n.endsWith(".webp")) {
            return "image/webp";
        }
        if (n.endsWith(".bmp")) {
            return "image/bmp";
        }
        if (n.endsWith(".mp4") || n.endsWith(".m4v")) {
            return "video/mp4";
        }
        if (n.endsWith(".webm")) {
            return "video/webm";
        }
        if (n.endsWith(".mkv")) {
            return "video/x-matroska";
        }
        if (n.endsWith(".mov")) {
            return "video/quicktime";
        }
        if (n.endsWith(".mp3")) {
            return "audio/mpeg";
        }
        if (n.endsWith(".m4a")) {
            return "audio/mp4";
        }
        if (n.endsWith(".ogg") || n.endsWith(".opus")) {
            return "audio/ogg";
        }
        if (n.endsWith(".flac")) {
            return "audio/flac";
        }
        if (n.endsWith(".wav")) {
            return "audio/wav";
        }
        if (n.endsWith(".pdf")) {
            return "application/pdf";
        }
        if (n.endsWith(".zip")) {
            return "application/zip";
        }
        if (n.endsWith(".apk")) {
            return "application/vnd.android.package-archive";
        }
        return "application/octet-stream";
    }

    /** First non-loopback, non-cellular IPv4 address, or 127.0.0.1. */
    public static String localIp() {
        try {
            Enumeration<NetworkInterface> nis = NetworkInterface.getNetworkInterfaces();
            while (nis != null && nis.hasMoreElements()) {
                NetworkInterface ni = nis.nextElement();
                if (!ni.isUp() || ni.isLoopback()) {
                    continue;
                }
                String name = ni.getName() == null ? "" : ni.getName();
                if (name.startsWith("rmnet") || name.startsWith("ccmni")) {
                    continue; // cellular
                }
                Enumeration<InetAddress> addrs = ni.getInetAddresses();
                while (addrs.hasMoreElements()) {
                    InetAddress a = addrs.nextElement();
                    if (!a.isLoopbackAddress() && a instanceof java.net.Inet4Address) {
                        return a.getHostAddress();
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return "127.0.0.1";
    }
}
