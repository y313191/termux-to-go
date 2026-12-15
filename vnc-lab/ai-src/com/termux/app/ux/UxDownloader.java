package com.termux.app.ux;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.widget.Toast;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * Shared download engine for the in-app browser and the settings update card.
 *
 * <p>Every request is routed through {@link UxLocalProxy} on 127.0.0.1:18080 — the SAME loopback
 * proxy the GeckoView engine uses. That means downloads honour the Termux private hosts mapping
 * (domain→IP redirects) exactly like page loads do, and it gives us streaming byte-level progress
 * without relying on GeckoView's (minimal / extension-gated) download API.
 *
 * <p>For HTTPS the proxy sees a CONNECT and opens a raw TCP tunnel; TLS is terminated by the JVM
 * against the ORIGINAL hostname, so certificates stay valid — we never decrypt anything here.
 *
 * <p>Tasks live in a static list so the browser's download manager and the update card observe the
 * same objects. Progress/state changes are broadcast on the main thread to registered listeners.
 */
public final class UxDownloader {

    private static final String TAG = "UxDownloader";
    private static final int MAX_REDIRECTS = 8;

    // ------------------------------------------------------------------ state

    public static final int QUEUED = 0;
    public static final int RUNNING = 1;
    public static final int DONE = 2;
    public static final int FAILED = 3;
    public static final int CANCELLED = 4;

    /** One download. Mutable fields are volatile: written by worker thread, read on UI thread. */
    public static final class Task {
        public final String url;
        public final String name;
        public final File dest;
        public final boolean installWhenDone;
        public volatile long total = -1L;   // -1 = unknown (server sent no Content-Length)
        public volatile long received = 0L;
        /** Smoothed transfer rate in bytes/sec while RUNNING; 0 otherwise. */
        public volatile long speedBps = 0L;
        public volatile int state = QUEUED;
        public volatile String error = null;
        volatile Thread worker;

        Task(String url, String name, File dest, boolean installWhenDone) {
            this.url = url;
            this.name = name;
            this.dest = dest;
            this.installWhenDone = installWhenDone;
        }

        public int percent() {
            if (total <= 0) {
                return -1;
            }
            long p = (received * 100L) / total;
            return (int) (p < 0 ? 0 : (p > 100 ? 100 : p));
        }
    }

    public interface Listener {
        void onProgress(Task task);
        void onState(Task task);
    }

    private static final List<Task> TASKS = new CopyOnWriteArrayList<Task>();
    private static final List<Listener> LISTENERS = new CopyOnWriteArrayList<Listener>();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static int seq = 0;

    private UxDownloader() {
    }

    public static List<Task> tasks() {
        return TASKS;
    }

    public static void addListener(Listener l) {
        if (l != null && !LISTENERS.contains(l)) {
            LISTENERS.add(l);
        }
    }

    public static void removeListener(Listener l) {
        if (l != null) {
            LISTENERS.remove(l);
        }
    }

    /** Directory downloads are saved into. cache-path is covered by UxFileProvider. */
    public static File downloadDir(Context c) {
        File d = new File(c.getCacheDir(), "downloads");
        if (!d.exists()) {
            d.mkdirs();
        }
        return d;
    }

    /** Derive a safe filename from a URL (last path segment), stripping query params. */
    public static String nameFromUrl(String url) {
        try {
            String p = new URL(url).getPath();
            int slash = p.lastIndexOf('/');
            String name = slash >= 0 ? p.substring(slash + 1) : p;
            name = Uri.decode(name);
            name = name.replaceAll("[\\\\/:*?\"<>|]", "_").trim();
            if (name.isEmpty()) {
                name = "download.bin";
            }
            return name;
        } catch (Throwable t) {
            return "download.bin";
        }
    }

    /**
     * Enqueue a download through the loopback proxy. When {@code installWhenDone} is true the APK
     * install intent is fired automatically on success (used by the update card).
     */
    public static Task enqueue(final Context ctx, String url, String name, boolean installWhenDone) {
        // Ensure the proxy is up even if the browser page was never opened (settings-only flow).
        try {
            UxLocalProxy.get().start(ctx.getApplicationContext());
        } catch (Throwable ignored) {
        }
        if (name == null || name.isEmpty()) {
            name = nameFromUrl(url);
        }
        final File dest = uniqueFile(downloadDir(ctx), name);
        final Task task = new Task(url, name, dest, installWhenDone);
        TASKS.add(task);
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                UxDownloader.run(ctx, task);
            }
        }, "ux-download-" + (++seq));
        t.setDaemon(true);
        task.worker = t;
        t.start();
        return task;
    }

    /** Cancel an in-flight (or queued) task. */
    public static void cancel(Task task) {
        if (task == null) {
            return;
        }
        if (task.state == RUNNING || task.state == QUEUED) {
            task.state = CANCELLED;
            task.speedBps = 0L;
            Thread w = task.worker;
            if (w != null) {
                w.interrupt();
            }
            fireState(task);
        }
    }

    public static void clearFinished() {
        List<Task> remove = new ArrayList<Task>();
        for (Task t : TASKS) {
            if (t.state == DONE || t.state == FAILED || t.state == CANCELLED) {
                remove.add(t);
            }
        }
        for (Task t : remove) {
            TASKS.remove(t);
        }
    }

    /** Cancel (if active), delete the partial/final file and drop the task from the list. */
    public static void remove(Task task) {
        if (task == null) {
            return;
        }
        if (task.state == RUNNING || task.state == QUEUED) {
            cancel(task);
        }
        try {
            if (task.dest != null && task.dest.exists()) {
                task.dest.delete();
            }
        } catch (Throwable ignored) {
        }
        TASKS.remove(task);
    }

    /** Share a downloaded file through the system share sheet. */
    public static void shareFile(Context c, File f) {
        try {
            Uri uri = UxFileProvider.uriFor(c, f);
            Intent intent = new Intent(Intent.ACTION_SEND);
            intent.setType(mimeOf(f.getName()));
            intent.putExtra(Intent.EXTRA_STREAM, uri);
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            Intent chooser = Intent.createChooser(intent, "分享文件");
            chooser.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(chooser);
        } catch (Throwable t) {
            Toast.makeText(c, "分享失败：" + shortMsg(t), Toast.LENGTH_LONG).show();
        }
    }

    /** Best-effort MIME type from a filename extension. */
    public static String mimeOf(String name) {
        String n = name == null ? "" : name.toLowerCase(java.util.Locale.US);
        if (n.endsWith(".apk")) return "application/vnd.android.package-archive";
        if (n.endsWith(".pdf")) return "application/pdf";
        if (n.endsWith(".zip")) return "application/zip";
        if (n.endsWith(".png")) return "image/png";
        if (n.endsWith(".jpg") || n.endsWith(".jpeg")) return "image/jpeg";
        if (n.endsWith(".gif")) return "image/gif";
        if (n.endsWith(".webp")) return "image/webp";
        if (n.endsWith(".mp4")) return "video/mp4";
        if (n.endsWith(".mp3")) return "audio/mpeg";
        if (n.endsWith(".txt")) return "text/plain";
        if (n.endsWith(".json")) return "application/json";
        if (n.endsWith(".doc")) return "application/msword";
        if (n.endsWith(".docx")) return "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
        if (n.endsWith(".xls")) return "application/vnd.ms-excel";
        if (n.endsWith(".xlsx")) return "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
        if (n.endsWith(".ppt")) return "application/vnd.ms-powerpoint";
        if (n.endsWith(".pptx")) return "application/vnd.openxmlformats-officedocument.presentationml.presentation";
        if (n.endsWith(".rar")) return "application/x-rar-compressed";
        if (n.endsWith(".7z")) return "application/x-7z-compressed";
        return "*/*";
    }

    private static File uniqueFile(File dir, String name) {
        File f = new File(dir, name);
        if (!f.exists()) {
            return f;
        }
        int dot = name.lastIndexOf('.');
        String base = dot > 0 ? name.substring(0, dot) : name;
        String ext = dot > 0 ? name.substring(dot) : "";
        for (int i = 2; i < 1000; i++) {
            File alt = new File(dir, base + "(" + i + ")" + ext);
            if (!alt.exists()) {
                return alt;
            }
        }
        return new File(dir, name + "." + System.currentTimeMillis());
    }

    // ------------------------------------------------------------------ worker

    private static void run(Context ctx, Task task) {
        HttpURLConnection conn = null;
        String current = task.url;
        try {
            task.state = RUNNING;
            fireState(task);
            for (int hop = 0; hop <= MAX_REDIRECTS; hop++) {
                if (task.state == CANCELLED) {
                    return;
                }
                conn = openProxied(current);
                int code = conn.getResponseCode();
                if (code >= 300 && code < 400) {
                    String loc = conn.getHeaderField("Location");
                    conn.disconnect();
                    conn = null;
                    if (loc == null) {
                        throw new java.io.IOException("重定向缺少地址");
                    }
                    URL u = new URL(new URL(current), loc);
                    current = u.toString();
                    continue;
                }
                if (code < 200 || code >= 300) {
                    throw new java.io.IOException("HTTP " + code);
                }
                long len = conn.getContentLengthLong();
                if (len > 0) {
                    task.total = len;
                }
                streamTo(conn, task);
                break;
            }
            task.speedBps = 0L;
            if (task.state != CANCELLED) {
                if (!task.dest.exists() || task.dest.length() < 512L) {
                    throw new java.io.IOException("下载文件过小");
                }
                task.state = DONE;
                fireState(task);
                Log.i(TAG, "done " + task.name + " -> " + task.dest.getAbsolutePath()
                        + " (" + task.received + " bytes)");
                if (task.installWhenDone) {
                    installApk(ctx, task.dest);
                } else {
                    notifyDone(ctx, task);
                }
            }
        } catch (Throwable t) {
            task.speedBps = 0L;
            if (task.state != CANCELLED) {
                task.error = shortMsg(t);
                task.state = FAILED;
                fireState(task);
                Log.w(TAG, "failed " + task.url + " : " + task.error);
            }
        } finally {
            if (conn != null) {
                conn.disconnect();
            }
        }
    }

    /** Open an HttpURLConnection forced through our loopback proxy (hosts mapping applies). */
    public static HttpURLConnection openProxied(String urlStr) throws java.io.IOException {
        URL url = new URL(urlStr);
        Proxy proxy = new Proxy(Proxy.Type.HTTP,
                new InetSocketAddress("127.0.0.1", UxLocalProxy.PORT));
        HttpURLConnection conn = (HttpURLConnection) url.openConnection(proxy);
        conn.setInstanceFollowRedirects(false);  // we follow manually, always via the proxy
        conn.setConnectTimeout(15000);
        conn.setReadTimeout(30000);
        conn.setRequestProperty("User-Agent", "termux-to-go-downloader");
        return conn;
    }

    private static void streamTo(HttpURLConnection conn, Task task) throws java.io.IOException {
        InputStream in = new BufferedInputStream(conn.getInputStream());
        FileOutputStream out = new FileOutputStream(task.dest);
        try {
            byte[] buf = new byte[16384];
            int n;
            long lastFire = 0L;
            long sampleTime = System.currentTimeMillis();
            long sampleBytes = task.received;
            task.speedBps = 0L;
            while ((n = in.read(buf)) != -1) {
                if (task.state == CANCELLED || Thread.currentThread().isInterrupted()) {
                    task.state = CANCELLED;
                    break;
                }
                out.write(buf, 0, n);
                task.received += n;
                long now = System.currentTimeMillis();
                if (now - lastFire > 120L) {   // ~8 updates/sec, enough for a smooth bar
                    if (now - sampleTime >= 250L) {
                        long dt = now - sampleTime;
                        long db = task.received - sampleBytes;
                        long inst = dt > 0 && db > 0 ? db * 1000L / dt : 0L;
                        long prev = task.speedBps;
                        // Light EMA so the number reads steady instead of jumping every tick.
                        task.speedBps = prev <= 0 ? inst : (prev * 2L + inst) / 3L;
                        sampleTime = now;
                        sampleBytes = task.received;
                    }
                    lastFire = now;
                    fireProgress(task);
                }
            }
            task.speedBps = 0L;
            out.flush();
        } finally {
            try { out.close(); } catch (Throwable ignored) {}
            try { in.close(); } catch (Throwable ignored) {}
        }
        fireProgress(task);
        if (task.state == CANCELLED) {
            task.dest.delete();
        }
    }

    // ------------------------------------------------------------------ events

    private static void fireProgress(final Task task) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                for (Listener l : LISTENERS) {
                    try { l.onProgress(task); } catch (Throwable ignored) {}
                }
            }
        });
    }

    private static void fireState(final Task task) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                for (Listener l : LISTENERS) {
                    try { l.onState(task); } catch (Throwable ignored) {}
                }
            }
        });
    }

    // ------------------------------------------------------------------ notification

    private static final String DL_CHANNEL = "ux_downloads";
    private static int notifSeq = 1000;

    /** Post a "download finished" notification; tapping it opens the file (or the APK installer). */
    private static void notifyDone(Context c, Task task) {
        try {
            if (Build.VERSION.SDK_INT >= 33 && c.checkSelfPermission(
                    "android.permission.POST_NOTIFICATIONS")
                    != android.content.pm.PackageManager.PERMISSION_GRANTED) {
                return;
            }
            NotificationManager nm = (NotificationManager)
                    c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) {
                return;
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                NotificationChannel ch = new NotificationChannel(DL_CHANNEL, "下载",
                        NotificationManager.IMPORTANCE_DEFAULT);
                ch.setDescription("文件下载完成通知");
                nm.createNotificationChannel(ch);
            }
            Uri uri = UxFileProvider.uriFor(c, task.dest);
            Intent open = new Intent(Intent.ACTION_VIEW);
            open.setDataAndType(uri, mimeOf(task.name));
            open.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION
                    | Intent.FLAG_ACTIVITY_NEW_TASK);
            int piFlags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                piFlags |= PendingIntent.FLAG_IMMUTABLE;
            }
            PendingIntent pi = PendingIntent.getActivity(c, task.url.hashCode(), open, piFlags);

            Notification.Builder b;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                b = new Notification.Builder(c, DL_CHANNEL);
            } else {
                b = new Notification.Builder(c);
            }
            b.setSmallIcon(android.R.drawable.stat_sys_download_done)
                    .setContentTitle("下载完成")
                    .setContentText(task.name)
                    .setContentIntent(pi)
                    .setAutoCancel(true);
            nm.notify(notifSeq++, b.build());
            Log.i(TAG, "notified done: " + task.name);
        } catch (Throwable t) {
            Log.w(TAG, "notifyDone failed", t);
        }
    }

    // ------------------------------------------------------------------ install

    /** Fire the package-installer intent. Kept here so both update card and browser share it. */
    public static void installApk(Context c, File apk) {
        try {
            Uri uri = UxFileProvider.uriFor(c, apk);
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setDataAndType(uri, "application/vnd.android.package-archive");
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                    && !c.getPackageManager().canRequestPackageInstalls()) {
                Intent s = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                        Uri.parse("package:" + c.getPackageName()));
                s.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                c.startActivity(s);
                Toast.makeText(c, "请先允许安装未知应用，再点安装", Toast.LENGTH_LONG).show();
                return;
            }
            c.startActivity(intent);
        } catch (Throwable t) {
            Toast.makeText(c, "安装失败：" + shortMsg(t), Toast.LENGTH_LONG).show();
        }
    }

    /** Open a non-APK downloaded file with a chooser (MIME is guessed from the extension). */
    public static void openFile(Context c, File f) {
        try {
            Uri uri = UxFileProvider.uriFor(c, f);
            String mime = mimeOf(f.getName());
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setDataAndType(uri, mime);
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(Intent.createChooser(intent, "打开文件"));
        } catch (Throwable t) {
            Toast.makeText(c, "打开失败：" + shortMsg(t), Toast.LENGTH_LONG).show();
        }
    }

    private static String shortMsg(Throwable t) {
        String m = t.getMessage();
        if (m == null || m.length() == 0) {
            m = t.getClass().getSimpleName();
        }
        return m.length() > 80 ? m.substring(0, 80) : m;
    }
}
