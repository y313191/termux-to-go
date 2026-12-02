package com.termux.app.ux;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.InputStream;
import java.io.OutputStream;

/**
 * 青龙面板的部署 / 运行状态（数据层，不持有 View）。
 *
 * <p>部署方式：Termux 原生跑，不用容器。青龙自带安装脚本只认 alpine/debian/ubuntu，
 * 还要写 {@code /etc/nginx} 并跑 nginx，Termux 里做不了；proot 容器在本机第一次 fork
 * 就挂死（dpkg 必然死锁），所以整套改成「npm 全局装 + 预编译 sqlite3 绑定 + node 直跑
 * app.js」，细节见 {@code assets/ux-qinglong/install.sh}。
 *
 * <p>状态判定全部看文件，不去 exec 命令：抽屉每次拉开都会调一次，必须廉价。
 * 「运行中」看 <code>/proc/net/tcp</code> 里 5700（0x1644）有没有 LISTEN —— 面板和本 App
 * 是同一个 uid，能看见自己的 socket。
 */
public final class UxQinglong {

    private static final String TAG = "UxQinglong";

    private static final String HOME = "/data/data/com.termux/files/home";
    private static final String PANEL_URL = "http://127.0.0.1:5700";
    private static final String ASSET_DIR = "ux-qinglong";
    /** 部署完成标记，由 install.sh 写入；删掉它 = 重新部署。 */
    private static final String MARK = ".provisioned";
    private static final int PORT = 5700;

    /** 随 APK 分发的部署文件；node_sqlite3.node 是预编译的 Android N-API 绑定，必须一起解包。 */
    private static final String[] ASSETS = {"install.sh", "node_sqlite3.node"};

    private UxQinglong() {
    }

    public static File dir() {
        return new File(HOME, ".ql");
    }

    public static boolean installed() {
        return new File(dir(), MARK).exists() && new File(dir(), "run.sh").exists();
    }

    public static boolean running() {
        return findPanelPid() > 0;
    }

    /**
     * 真的连一次 127.0.0.1:5700 —— 阻塞 350ms，**不要在主线程调用**。
     *
     * <p>为什么要连：/proc/net/tcp* 在 App 域里被过滤、跨进程的 /proc/&lt;pid&gt; 也未必 stat
     * 得到，文件层面的判定在本机全部不可靠。端口能连上就是最硬的证据，且无需权限。
     */
    public static boolean httpAlive() {
        java.net.Socket s = new java.net.Socket();
        try {
            s.connect(new java.net.InetSocketAddress("127.0.0.1", PORT), 350);
            return true;
        } catch (Throwable t) {
            return false;
        } finally {
            try {
                s.close();
            } catch (Throwable ignored) {
            }
        }
    }

    /**
     * 面板在终端里跑，判定方式有三层，全部只看文件、不 exec 命令：
     *
     * <ol>
     *   <li>socket 表：青龙监听 {@code :::5700}（IPv6 双栈），只在 {@code /proc/net/tcp6} 里，
     *       两张表都读；</li>
     *   <li>pid 文件：run.sh 启动时把 {@code $$} 写进 {@code ~/.ql/panel.pid}，这里看
     *       {@code /proc/<pid>} 还在不在 —— Android 对 {@code /proc/net/*} 有过滤，
     *       跨进程读 cmdline 也未必放行，pid 目录的 stat 最稳；</li>
     *   <li>进程表兜底：扫 {@code /proc/*&#47;cmdline} 找 node build/app.js。</li>
     * </ol>
     */
    private static int findPanelPid() {
        if (listensIn("/proc/net/tcp") || listensIn("/proc/net/tcp6")) {
            return 1;
        }
        if (pidFileAlive()) {
            return 1;
        }
        return panelProcessAlive() ? 1 : -1;
    }

    private static boolean pidFileAlive() {
        BufferedReader r = null;
        try {
            r = new BufferedReader(new FileReader(new File(dir(), "panel.pid")));
            String line = r.readLine();
            if (line == null) {
                return false;
            }
            int pid = Integer.parseInt(line.trim());
            return pid > 1 && new File("/proc/" + pid).exists();
        } catch (Throwable ignored) {
            return false;
        } finally {
            if (r != null) {
                try {
                    r.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static boolean listensIn(String path) {
        BufferedReader r = null;
        try {
            // 0x1644 = 5700；state 0A = LISTEN
            r = new BufferedReader(new FileReader(path));
            String line;
            while ((line = r.readLine()) != null) {
                String[] f = line.trim().split("\\s+");
                if (f.length < 4) {
                    continue;
                }
                String local = f[1];
                int idx = local.lastIndexOf(':');
                if (idx < 0) {
                    continue;
                }
                if (!local.substring(idx + 1).equalsIgnoreCase(Integer.toHexString(PORT))) {
                    continue;
                }
                if ("0A".equalsIgnoreCase(f[3])) {
                    return true;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "read " + path + " failed", t);
        } finally {
            if (r != null) {
                try {
                    r.close();
                } catch (Throwable ignored) {
                }
            }
        }
        return false;
    }

    /** 扫 /proc/<pid>/cmdline 找 node static/build/app.js。 */
    private static boolean panelProcessAlive() {
        File[] pids = new File("/proc").listFiles();
        if (pids == null) {
            return false;
        }
        int scanned = 0;
        for (File p : pids) {
            String name = p.getName();
            if (name.isEmpty() || !Character.isDigit(name.charAt(0))) {
                continue;
            }
            if (++scanned > 2000) {
                break;
            }
            File cmd = new File(p, "cmdline");
            BufferedReader r = null;
            try {
                r = new BufferedReader(new FileReader(cmd));
                StringBuilder sb = new StringBuilder(128);
                char[] buf = new char[256];
                int n;
                while ((n = r.read(buf)) > 0 && sb.length() < 512) {
                    sb.append(buf, 0, n);
                }
                if (sb.indexOf("build/app.js") >= 0) {
                    return true;
                }
            } catch (Throwable ignored) {
                // 读不到就算了，继续下一个
            } finally {
                if (r != null) {
                    try {
                        r.close();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        return false;
    }

    /** 把部署文件解包到 ~/.ql/，返回 null 表示成功。 */
    public static String extractInstaller(Context ctx) {
        try {
            Context c = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
            File d = dir();
            if (!d.exists() && !d.mkdirs()) {
                return "无法创建 " + d;
            }
            for (String name : ASSETS) {
                String error = extract(c, ASSET_DIR + "/" + name, new File(d, name));
                if (error != null) {
                    return error;
                }
            }
            File sh = new File(d, "install.sh");
            sh.setReadable(true, true);
            sh.setExecutable(true, true);
            return null;
        } catch (Throwable t) {
            Log.e(TAG, "extract installer failed", t);
            return "解包失败：" + t.getClass().getSimpleName();
        }
    }

    private static String extract(Context c, String asset, File dst) {
        InputStream in = null;
        OutputStream out = null;
        File tmp = new File(dst.getPath() + ".tmp");
        try {
            in = c.getAssets().open(asset);
            out = new FileOutputStream(tmp);
            byte[] buf = new byte[32 * 1024];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.flush();
            out.close();
            out = null;
            if (dst.exists() && !dst.delete()) {
                return "无法覆盖 " + dst.getName();
            }
            if (!tmp.renameTo(dst)) {
                return "无法写入 " + dst.getName();
            }
            return null;
        } catch (Throwable t) {
            Log.e(TAG, "extract " + asset + " failed", t);
            return "解包 " + dst.getName() + " 失败";
        } finally {
            try {
                if (in != null) {
                    in.close();
                }
            } catch (Throwable ignored) {
            }
            try {
                if (out != null) {
                    out.close();
                }
            } catch (Throwable ignored) {
            }
            if (tmp.exists()) {
                //noinspection ResultOfMethodCallIgnored
                tmp.delete();
            }
        }
    }

    /** 部署命令：脚本自己会打印每一步，结尾停住等回车，日志不会随标签消失。 */
    public static String installCommand() {
        return "cd ~ && bash ~/.ql/install.sh; "
                + "echo; echo '按回车关闭此标签 …'; read -r _";
    }

    public static String runCommand() {
        return "cd ~ && bash ~/.ql/run.sh";
    }

    /** 停止命令：走 stop.sh，杀整个进程树（含 gRPC 子服务），结尾停住等回车看结果。 */
    public static String stopCommand() {
        return "cd ~ && bash ~/.ql/stop.sh; "
                + "echo; echo '按回车关闭此标签 …'; read -r _";
    }

    /** 看日志命令：前台 tail -f，Ctrl-C 退出不影响面板。 */
    public static String logCommand() {
        return "cd ~ && bash ~/.ql/log.sh";
    }

    public static void openPanel(Context ctx) {
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(PANEL_URL));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
        } catch (Throwable t) {
            Log.w(TAG, "open panel failed", t);
        }
    }
}
