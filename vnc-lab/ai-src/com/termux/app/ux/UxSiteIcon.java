package com.termux.app.ux;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Best-effort favicon loader for the browser's history / bookmark rows.
 *
 * <p>GeckoView 不向宿主暴露 favicon，所以这里自己抓：
 * <ol>
 *   <li>拉目标页 HTML（限 96KB），解析 {@code <link rel="...icon...">}，跳过 SVG（BitmapFactory 解不了）；</li>
 *   <li>再试站点常见路径：apple-touch-icon.png / favicon.ico / favicon.png；</li>
 *   <li>PNG/JPEG/WebP 直接 BitmapFactory；ICO（BMP 或内嵌 PNG 帧）走内置的小解码器；</li>
 *   <li>结果写入 cacheDir/site_icons 磁盘缓存 + LruCache 内存缓存，同一 host 的并发请求合并。</li>
 * </ol>
 * 全部失败就什么都不回调，调用方保留 host 首字母占位（绝不显示时间 emoji）。
 */
public final class UxSiteIcon {

    public interface Callback {
        /** Called on the main thread; {@code icon} is null when no favicon could be fetched. */
        void onIcon(Bitmap icon);
    }

    private static final String UA = "Mozilla/5.0 (Linux; Android 10; Mobile) "
            + "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36";
    private static final int MAX_HTML = 96 * 1024;
    private static final int MAX_ICON = 512 * 1024;
    private static final int ICON_MAX_PX = 96;
    private static final Pattern LINK_TAG = Pattern.compile("<link\\b[^>]*>", Pattern.CASE_INSENSITIVE);
    private static final Pattern ATTR = Pattern.compile(
            "([a-zA-Z:-]+)\\s*=\\s*(?:\"([^\"]*)\"|'([^']*)'|([^\\s>]+))");

    private static final LruCache<String, Bitmap> MEM = new LruCache<String, Bitmap>(48);
    private static final Set<String> FAILED = Collections.synchronizedSet(new HashSet<String>());
    private static final Map<String, List<Callback>> PENDING = new HashMap<String, List<Callback>>();
    private static final Object LOCK = new Object();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService POOL = Executors.newFixedThreadPool(2, new ThreadFactory() {
        public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "ux-site-icon");
            t.setDaemon(true);
            return t;
        }
    });

    private UxSiteIcon() {
    }

    /** Host of a URL, lower-cased, or "" when it cannot be parsed. */
    public static String host(String url) {
        if (url == null) {
            return "";
        }
        try {
            Uri u = Uri.parse(url.trim());
            String h = u.getHost();
            return h == null ? "" : h.toLowerCase(Locale.US);
        } catch (Throwable t) {
            return "";
        }
    }

    /** Request the favicon for {@code url} (keyed by host). Callback only fires when one is found. */
    public static void load(final Context ctx, final String url, final Callback cb) {
        if (ctx == null || cb == null) {
            return;
        }
        final String host = host(url);
        if (host.isEmpty()) {
            return;
        }
        Bitmap cached = MEM.get(host);
        if (cached != null) {
            post(cb, cached);
            return;
        }
        if (FAILED.contains(host)) {
            return;
        }
        final Context app = ctx.getApplicationContext();
        boolean submit = false;
        synchronized (LOCK) {
            List<Callback> q = PENDING.get(host);
            if (q == null) {
                q = new ArrayList<Callback>();
                PENDING.put(host, q);
                submit = true;
            }
            q.add(cb);
        }
        if (!submit) {
            return;
        }
        final String pageUrl = url;
        POOL.execute(new Runnable() {
            public void run() {
                Bitmap b = null;
                try {
                    b = fetch(app, host, pageUrl);
                } catch (Throwable ignored) {
                }
                if (b != null) {
                    MEM.put(host, b);
                } else {
                    if (FAILED.size() > 256) {
                        FAILED.clear();
                    }
                    FAILED.add(host);
                }
                List<Callback> q;
                synchronized (LOCK) {
                    q = PENDING.remove(host);
                }
                if (q != null) {
                    for (Callback c : q) {
                        post(c, b);
                    }
                }
            }
        });
    }

    private static void post(final Callback cb, final Bitmap b) {
        MAIN.post(new Runnable() {
            public void run() {
                try {
                    cb.onIcon(b);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static Bitmap fetch(Context ctx, String host, String pageUrl) {
        File disk = new File(new File(ctx.getCacheDir(), "site_icons"), diskName(host));
        if (disk.isFile() && disk.length() > 0) {
            Bitmap b = null;
            try {
                b = BitmapFactory.decodeFile(disk.getAbsolutePath());
            } catch (Throwable ignored) {
            }
            if (b != null) {
                return b;
            }
            //noinspection ResultOfMethodCallIgnored
            disk.delete();
        }
        final boolean httpPage = pageUrl != null && pageUrl.toLowerCase(Locale.US).startsWith("http://");
        String scheme = httpPage ? "http" : "https";

        List<String> candidates = new ArrayList<String>();
        if (pageUrl != null && pageUrl.startsWith("http")) {
            byte[] html = download(pageUrl, MAX_HTML);
            if (html != null) {
                collectIconLinks(new String(html, Charset.forName("UTF-8")), pageUrl, candidates);
            }
        }
        // Well-known fallbacks: PNG first (decodes everywhere), ICO last (may need the ICO decoder).
        add(candidates, scheme + "://" + host + "/apple-touch-icon.png");
        add(candidates, "https://" + host + "/apple-touch-icon.png");
        add(candidates, scheme + "://" + host + "/favicon.png");
        add(candidates, "https://" + host + "/favicon.png");
        add(candidates, scheme + "://" + host + "/favicon.ico");
        add(candidates, "https://" + host + "/favicon.ico");

        int tried = 0;
        for (String cand : candidates) {
            if (tried >= 8) {
                break;
            }
            tried++;
            byte[] data = download(cand, MAX_ICON);
            if (data == null) {
                continue;
            }
            Bitmap b = decode(data);
            if (b == null) {
                continue;
            }
            b = shrink(b);
            saveDisk(disk, b);
            return b;
        }
        return null;
    }

    private static void collectIconLinks(String html, String baseUrl, List<String> out) {
        List<String> pngs = new ArrayList<String>();
        List<String> icos = new ArrayList<String>();
        Matcher m = LINK_TAG.matcher(html);
        int guard = 0;
        while (m.find() && guard++ < 200) {
            String tag = m.group();
            Matcher am = ATTR.matcher(tag);
            String rel = "";
            String href = "";
            String type = "";
            while (am.find()) {
                String k = am.group(1).toLowerCase(Locale.US);
                String v = am.group(2) != null ? am.group(2)
                        : (am.group(3) != null ? am.group(3) : am.group(4));
                if (v == null) {
                    continue;
                }
                v = v.trim().replace("&amp;", "&");
                if ("rel".equals(k)) {
                    rel = v.toLowerCase(Locale.US);
                } else if ("href".equals(k)) {
                    href = v;
                } else if ("type".equals(k)) {
                    type = v.toLowerCase(Locale.US);
                }
            }
            if (href.isEmpty() || !rel.contains("icon")) {
                continue;
            }
            String low = href.toLowerCase(Locale.US);
            if (low.startsWith("data:") || low.startsWith("javascript:")) {
                continue;
            }
            if (type.contains("svg") || low.endsWith(".svg") || low.contains(".svg?")) {
                continue;
            }
            String abs;
            try {
                abs = new URL(new URL(baseUrl), href).toString();
            } catch (Throwable t) {
                continue;
            }
            if (!abs.startsWith("http")) {
                continue;
            }
            boolean ico = low.endsWith(".ico") || low.contains(".ico?")
                    || type.contains("x-icon") || type.contains("vnd.microsoft.icon");
            if (ico) {
                if (!icos.contains(abs)) {
                    icos.add(abs);
                }
            } else {
                if (!pngs.contains(abs)) {
                    pngs.add(abs);
                }
            }
            if (pngs.size() + icos.size() >= 6) {
                break;
            }
        }
        for (String s : pngs) {
            add(out, s);
        }
        for (String s : icos) {
            add(out, s);
        }
    }

    private static void add(List<String> list, String s) {
        if (s != null && !s.isEmpty() && !list.contains(s)) {
            list.add(s);
        }
    }

    /** HTTP GET with manual redirect following; returns body bytes or null (also null when over limit). */
    private static byte[] download(String urlStr, int max) {
        String cur = urlStr;
        for (int hop = 0; hop < 5; hop++) {
            HttpURLConnection c = null;
            try {
                URL u = new URL(cur);
                String proto = u.getProtocol();
                if (!"http".equals(proto) && !"https".equals(proto)) {
                    return null;
                }
                c = (HttpURLConnection) u.openConnection();
                c.setInstanceFollowRedirects(false);
                c.setConnectTimeout(4000);
                c.setReadTimeout(4000);
                c.setRequestProperty("User-Agent", UA);
                c.setRequestProperty("Accept", "*/*");
                int code = c.getResponseCode();
                if (code >= 300 && code < 400) {
                    String loc = c.getHeaderField("Location");
                    if (loc == null || loc.isEmpty()) {
                        return null;
                    }
                    cur = new URL(u, loc).toString();
                    continue;
                }
                if (code != 200) {
                    return null;
                }
                InputStream in = c.getInputStream();
                try {
                    ByteArrayOutputStream out = new ByteArrayOutputStream();
                    byte[] buf = new byte[8192];
                    int n;
                    int total = 0;
                    while ((n = in.read(buf)) > 0) {
                        total += n;
                        if (total > max) {
                            return null;
                        }
                        out.write(buf, 0, n);
                    }
                    return out.toByteArray();
                } finally {
                    try {
                        in.close();
                    } catch (Throwable ignored) {
                    }
                }
            } catch (Throwable t) {
                return null;
            } finally {
                if (c != null) {
                    try {
                        c.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        return null;
    }

    private static Bitmap decode(byte[] d) {
        if (d == null || d.length < 4) {
            return null;
        }
        boolean ico = d[0] == 0 && d[1] == 0 && d[2] == 1 && d[3] == 0;
        Bitmap b = null;
        if (!ico) {
            try {
                b = BitmapFactory.decodeByteArray(d, 0, d.length);
            } catch (Throwable ignored) {
            }
        }
        if (b == null && ico) {
            try {
                b = decodeIco(d);
            } catch (Throwable ignored) {
            }
        }
        return b;
    }

    /** Minimal ICO reader: picks the best frame, decodes PNG payloads or 32/24bpp BMP DIBs. */
    private static Bitmap decodeIco(byte[] d) {
        if (d.length < 6 || u16(d, 2) != 1) {
            return null;
        }
        int count = u16(d, 4);
        if (count <= 0) {
            return null;
        }
        int bestOff = -1;
        int bestSize = 0;
        long bestScore = -1;
        for (int i = 0; i < count; i++) {
            int e = 6 + i * 16;
            if (e + 16 > d.length) {
                break;
            }
            int w = d[e] & 0xFF;
            int h = d[e + 1] & 0xFF;
            if (w == 0) {
                w = 256;
            }
            if (h == 0) {
                h = 256;
            }
            int bpp = u16(d, e + 6);
            int sz = u32(d, e + 8);
            int off = u32(d, e + 12);
            if (sz <= 0 || off < 0 || off + sz > d.length) {
                continue;
            }
            // Prefer 32/24bpp; prefer ~48px over huge 256px bitmaps.
            long score = (long) bpp * 100000L + w * h - Math.abs(w - 48) * 100L;
            if (score > bestScore) {
                bestScore = score;
                bestOff = off;
                bestSize = sz;
            }
        }
        if (bestOff < 0) {
            return null;
        }
        int end = Math.min(d.length, bestOff + bestSize);
        // PNG-compressed frame
        if (bestSize >= 8 && (d[bestOff] & 0xFF) == 0x89
                && d[bestOff + 1] == 'P' && d[bestOff + 2] == 'N' && d[bestOff + 3] == 'G') {
            try {
                return BitmapFactory.decodeByteArray(d, bestOff, bestSize);
            } catch (Throwable ignored) {
                return null;
            }
        }
        // BMP DIB frame (BITMAPINFOHEADER + palette-less pixels; ICO frames are rarely paletted)
        int p = bestOff;
        if (p + 40 > end) {
            return null;
        }
        int hdr = u32(d, p);
        if (hdr < 40) {
            return null;
        }
        int w = u32(d, p + 4);
        int h2 = u32(d, p + 8);
        int bpp = u16(d, p + 14);
        int comp = u32(d, p + 16);
        if (w <= 0 || w > 512) {
            return null;
        }
        int h = h2 / 2; // ICO stores XOR + AND masks: height is doubled
        if (h <= 0 || h > 512) {
            return null;
        }
        if (comp != 0 && comp != 3) {
            return null; // BI_RGB / BI_BITFIELDS only
        }
        int dataOff = p + hdr;
        int[] px = new int[w * h];
        if (bpp == 32) {
            int stride = w * 4;
            if (dataOff + stride * h > end) {
                return null;
            }
            boolean hasAlpha = false;
            for (int y = 0; y < h; y++) {
                int row = dataOff + (h - 1 - y) * stride;
                for (int x = 0; x < w; x++) {
                    int b = d[row + x * 4] & 0xFF;
                    int g = d[row + x * 4 + 1] & 0xFF;
                    int r = d[row + x * 4 + 2] & 0xFF;
                    int a = d[row + x * 4 + 3] & 0xFF;
                    if (a != 0) {
                        hasAlpha = true;
                    }
                    px[y * w + x] = (a << 24) | (r << 16) | (g << 8) | b;
                }
            }
            if (!hasAlpha) {
                for (int i = 0; i < px.length; i++) {
                    px[i] |= 0xFF000000;
                }
            }
        } else if (bpp == 24) {
            int stride = ((w * 3 + 3) / 4) * 4;
            if (dataOff + stride * h > end) {
                return null;
            }
            for (int y = 0; y < h; y++) {
                int row = dataOff + (h - 1 - y) * stride;
                for (int x = 0; x < w; x++) {
                    int b = d[row + x * 3] & 0xFF;
                    int g = d[row + x * 3 + 1] & 0xFF;
                    int r = d[row + x * 3 + 2] & 0xFF;
                    px[y * w + x] = 0xFF000000 | (r << 16) | (g << 8) | b;
                }
            }
        } else {
            return null;
        }
        Bitmap bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        bmp.setPixels(px, 0, w, 0, 0, w, h);
        return bmp;
    }

    private static Bitmap shrink(Bitmap b) {
        int w = b.getWidth();
        int h = b.getHeight();
        if (w <= 0 || h <= 0) {
            return b;
        }
        if (w <= ICON_MAX_PX && h <= ICON_MAX_PX) {
            return b;
        }
        float s = Math.min((float) ICON_MAX_PX / w, (float) ICON_MAX_PX / h);
        int nw = Math.max(1, Math.round(w * s));
        int nh = Math.max(1, Math.round(h * s));
        Bitmap out = Bitmap.createScaledBitmap(b, nw, nh, true);
        if (out != b) {
            b.recycle();
        }
        return out;
    }

    private static void saveDisk(File file, Bitmap b) {
        FileOutputStream fos = null;
        try {
            File dir = file.getParentFile();
            if (dir != null && !dir.isDirectory()) {
                //noinspection ResultOfMethodCallIgnored
                dir.mkdirs();
            }
            fos = new FileOutputStream(file);
            b.compress(Bitmap.CompressFormat.PNG, 100, fos);
        } catch (Throwable ignored) {
        } finally {
            if (fos != null) {
                try {
                    fos.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static String diskName(String host) {
        return host.replaceAll("[^a-zA-Z0-9._-]", "_") + ".png";
    }

    private static int u16(byte[] d, int o) {
        return (d[o] & 0xFF) | ((d[o + 1] & 0xFF) << 8);
    }

    private static int u32(byte[] d, int o) {
        return (d[o] & 0xFF) | ((d[o + 1] & 0xFF) << 8)
                | ((d[o + 2] & 0xFF) << 16) | ((d[o + 3] & 0xFF) << 24);
    }
}
