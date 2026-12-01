package com.termux.app.ux;

import android.content.res.AssetManager;
import android.util.Log;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.List;
import java.util.Map;

/**
 * 「自动签到」的数据层：读写 {@code ~/.signin}、跑调度器、算下次执行时间。
 *
 * <p>脚本框架本身（{@code run.py} / {@code lib.py} / {@code tasks/*.py}）还是 v33 那套，
 * 这个类只做两件事：
 * <ul>
 *   <li>把目录里的 {@code tasks}、{@code state.json}、{@code schedule} 解析成界面能直接用的结构；</li>
 *   <li>用 Termux 自己的 {@code python3} 起子进程，输出按行回调 {@link Sink}（界面流式显示）。</li>
 * </ul>
 *
 * <p>没有用 {@code Runtime.exec} 的默认环境：Termux 的原生库要求清掉 {@code LD_PRELOAD} /
 * {@code LD_LIBRARY_PATH}，否则 python3 会去加载宿主的 libc 直接崩（和 {@link UxSigninBoot} 一致）。
 *
 * <p>所有方法都是阻塞的，界面层要放到后台线程调用。
 */
public final class UxSigninStore {

    private static final String TAG = "UxSignin";

    public static final String FILES = "/data/data/com.termux/files";
    public static final String PREFIX = FILES + "/usr";
    public static final String HOME = FILES + "/home";
    public static final String ROOT = HOME + "/.signin";
    public static final String TASKS = ROOT + "/tasks";
    public static final String LOGS = ROOT + "/logs";
    public static final String ACCOUNTS = ROOT + "/accounts";
    public static final String STATE = ROOT + "/state.json";
    /** 定时表达式单独存一份：crontab 在 $PREFIX/var/spool 里，App 读不到，也不该去读。 */
    public static final String SCHEDULE = ROOT + "/schedule";
    /** 打包进 APK 的框架文件目录（构建时从 vnc-lab/signin 同步）。 */
    public static final String ASSET_DIR = "ux-signin";

    /** 默认时间和 setup.sh 保持一致。 */
    public static final String DEFAULT_SCHEDULE = "10 8 * * *";

    private UxSigninStore() {
    }

    // ------------------------------------------------------------------ model

    /** 一个任务 = tasks/<名字>.py；停用就是把后缀改成 .py.off（run.py 只 glob *.py）。 */
    public static final class Task {
        public String name = "";
        public boolean disabled;
        public boolean hasState;
        public boolean ok;
        public String msg = "";
        public String at = "";
        public int ms;

        public File file() {
            return new File(TASKS, name + (disabled ? ".py.off" : ".py"));
        }
    }

    /** 一次界面刷新需要的全部信息。 */
    public static final class Snap {
        public boolean installed;
        public boolean crond;
        public String schedule = DEFAULT_SCHEDULE;
        public long nextAt;
        public Task[] tasks = new Task[0];
        public int okToday;
        public int failToday;
        public String lastAt = "";

        public int enabledCount() {
            int n = 0;
            for (Task t : tasks) {
                if (!t.disabled) {
                    n++;
                }
            }
            return n;
        }
    }

    /** 跑脚本时的按行回调（在后台线程触发，界面自己 post 到主线程）。 */
    public interface Sink {
        void line(String text);
    }

    // ------------------------------------------------------------------ read

    public static boolean installed() {
        return new File(ROOT, "run.py").isFile() && new File(PREFIX, "bin/python3").exists();
    }

    public static Snap probe() {
        Snap s = new Snap();
        s.installed = installed();
        if (!s.installed) {
            return s;
        }
        s.schedule = schedule();
        s.nextAt = nextRunAt(s.schedule);
        s.tasks = tasks();
        JSONObject state = readState();
        JSONObject map = state == null ? null : state.optJSONObject("tasks");
        String today = today();
        for (Task t : s.tasks) {
            JSONObject o = map == null ? null : map.optJSONObject(t.name);
            if (o == null) {
                continue;
            }
            t.hasState = true;
            t.ok = o.optBoolean("ok", false);
            t.msg = o.optString("msg", "");
            t.at = o.optString("at", "");
            t.ms = o.optInt("ms", 0);
            if (t.at.startsWith(today)) {
                if (t.ok) {
                    s.okToday++;
                } else {
                    s.failToday++;
                }
            }
            if (t.at.compareTo(s.lastAt) > 0) {
                s.lastAt = t.at;
            }
        }
        s.crond = crondRunning();
        return s;
    }

    public static Task[] tasks() {
        List<Task> out = new ArrayList<Task>();
        File dir = new File(TASKS);
        File[] all = dir.listFiles();
        if (all == null) {
            return new Task[0];
        }
        for (File f : all) {
            String n = f.getName();
            Task t = new Task();
            if (n.endsWith(".py")) {
                t.name = n.substring(0, n.length() - 3);
            } else if (n.endsWith(".py.off")) {
                t.name = n.substring(0, n.length() - 7);
                t.disabled = true;
            } else {
                continue;
            }
            // 下划线开头是模板/私有脚本，run.py 会跳过，界面也不显示
            if (t.name.startsWith("_") || t.name.isEmpty()) {
                continue;
            }
            out.add(t);
        }
        Task[] arr = out.toArray(new Task[0]);
        Arrays.sort(arr, new java.util.Comparator<Task>() {
            @Override
            public int compare(Task a, Task b) {
                return a.name.compareToIgnoreCase(b.name);
            }
        });
        return arr;
    }

    private static JSONObject readState() {
        try {
            String text = read(new File(STATE));
            return text.isEmpty() ? null : new JSONObject(text);
        } catch (Throwable e) {
            return null;
        }
    }

    /** 定时表达式：优先读 schedule 文件，没有就退回 crontab（老版本 setup.sh 不写这个文件）。 */
    public static String schedule() {
        try {
            String s = read(new File(SCHEDULE)).trim();
            if (!s.isEmpty()) {
                return s.split("\n")[0].trim();
            }
        } catch (Throwable ignored) {
        }
        try {
            String out = exec(20000, PREFIX + "/bin/bash", "-c",
                    "crontab -l 2>/dev/null | grep -v '^#' | grep -v '^$' | head -1");
            // 形如：10 8 * * * cd /data/.../signin && python3 run.py
            String line = out.trim();
            if (!line.isEmpty()) {
                String[] f = line.split("\\s+");
                if (f.length >= 5) {
                    return f[0] + " " + f[1] + " " + f[2] + " " + f[3] + " " + f[4];
                }
            }
        } catch (Throwable ignored) {
        }
        return DEFAULT_SCHEDULE;
    }

    public static boolean crondRunning() {
        try {
            String out = exec(15000, PREFIX + "/bin/bash", "-c",
                    "pgrep -x crond >/dev/null 2>&1 && echo 1 || echo 0");
            return out.trim().endsWith("1");
        } catch (Throwable e) {
            return false;
        }
    }

    public static String todayLogPath() {
        return LOGS + "/" + today() + ".log";
    }

    /** 今天的日志；没有就跑 cron.log 兜底（手动跑的任务也写当天日志，一般不会缺）。 */
    public static String readTodayLog() {
        String t = tail(new File(todayLogPath()), 64 * 1024);
        if (t.trim().isEmpty()) {
            t = tail(new File(LOGS, "cron.log"), 32 * 1024);
        }
        return t;
    }

    // ------------------------------------------------------------------ write

    /**
     * 解压 APK 里打包的框架到 {@code ~/.signin} 并跑一次 setup.sh（写 crontab + 起 crond）。
     *
     * <p>已存在的 {@code tasks/*.py} 不覆盖：重装 App 或重建目录时，用户自己写的任务不能丢。
     */
    public static String install(AssetManager am) throws IOException {
        StringBuilder log = new StringBuilder();
        File root = new File(ROOT);
        if (!root.isDirectory() && !root.mkdirs()) {
            throw new IOException("无法创建 " + ROOT);
        }
        new File(TASKS).mkdirs();
        new File(LOGS).mkdirs();
        new File(ACCOUNTS).mkdirs();
        copyAssets(am, ASSET_DIR, root, log);
        exec(60000, PREFIX + "/bin/bash", "-c", "chmod 700 " + ACCOUNTS);
        String out = applySchedule(schedule());
        log.append(out);
        Log.i(TAG, "installed");
        return log.toString();
    }

    private static void copyAssets(AssetManager am, String dir, File dest, StringBuilder log)
            throws IOException {
        String[] names = am.list(dir);
        if (names == null) {
            return;
        }
        for (String name : names) {
            String path = dir + "/" + name;
            String[] sub = am.list(path);
            File target = new File(dest, name);
            if (sub != null && sub.length > 0) {
                if (!target.isDirectory() && !target.mkdirs()) {
                    throw new IOException("无法创建 " + target);
                }
                copyAssets(am, path, target, log);
                continue;
            }
            // 用户任务不覆盖
            if (target.exists() && target.getParentFile() != null
                    && TASKS.equals(target.getParentFile().getAbsolutePath())) {
                log.append("跳过已存在的任务 ").append(name).append('\n');
                continue;
            }
            InputStream in = am.open(path);
            OutputStream os = new FileOutputStream(target);
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                os.write(buf, 0, n);
            }
            os.close();
            in.close();
            if (name.endsWith(".sh") || name.endsWith(".py")) {
                target.setExecutable(true, true);
            }
            log.append("+ ").append(name).append('\n');
        }
    }

    /** 改写定时并重启 crond（等价于 {@code bash setup.sh "<cron>"}），返回脚本输出。 */
    public static String applySchedule(String cron) throws IOException {
        String when = cron == null ? "" : cron.trim().replaceAll("\\s+", " ");
        if (!validCron(when)) {
            throw new IOException("定时格式不对，要 5 段：分 时 日 月 周");
        }
        return exec(60000, PREFIX + "/bin/bash", ROOT + "/setup.sh", when);
    }

    public static boolean validCron(String expr) {
        String[] f = expr.trim().split("\\s+");
        if (f.length != 5) {
            return false;
        }
        int[][] bounds = {{0, 59}, {0, 23}, {1, 31}, {1, 12}, {0, 7}};
        for (int i = 0; i < 5; i++) {
            if (!fieldOk(f[i], bounds[i][0], bounds[i][1])) {
                return false;
            }
        }
        return true;
    }

    private static boolean fieldOk(String f, int min, int max) {
        if (f.isEmpty()) {
            return false;
        }
        try {
            expand(f, min, max);
            return true;
        } catch (Throwable e) {
            return false;
        }
    }

    public static void setDisabled(String name, boolean disabled) {
        File src = new File(TASKS, name + (disabled ? ".py" : ".py.off"));
        File dst = new File(TASKS, name + (disabled ? ".py.off" : ".py"));
        if (src.isFile()) {
            src.renameTo(dst);
        }
    }

    public static void remove(String name) {
        new File(TASKS, name + ".py").delete();
        new File(TASKS, name + ".py.off").delete();
    }

    /** 从模板新建任务；返回新文件路径。名字只允许字母数字下划线短横线。 */
    public static File createTask(String name) throws IOException {
        if (!name.matches("[A-Za-z0-9_-]{1,32}")) {
            throw new IOException("名字只能用字母、数字、_ 和 -（最多 32 个字符）");
        }
        File f = new File(TASKS, name + ".py");
        if (f.exists()) {
            throw new IOException("已经有同名任务了");
        }
        String body = read(new File(TASKS, "_template.py"));
        if (body.isEmpty()) {
            throw new IOException("缺 tasks/_template.py，先重装签到框架");
        }
        // 模板里 NAME = "example"，换成新名字；引号两种写法都认
        body = body.replace("NAME = \"example\"", "NAME = \"" + name + "\"");
        body = body.replace("NAME = 'example'", "NAME = '" + name + "'");
        write(f, body);
        return f;
    }

    // ------------------------------------------------------------------ exec

    /**
     * 跑调度器：{@code python3 -u run.py [名字...]}，输出按行回调。
     *
     * <p>{@code -u} 必须有：stdout 是管道时 Python 默认块缓冲，界面会一直空白到最后。
     * 返回进程退出码（0 = 全部成功 / 1 = 有失败）。
     */
    public static int run(String[] names, Sink sink, long timeoutMs) {
        List<String> cmd = new ArrayList<String>();
        cmd.add(PREFIX + "/bin/python3");
        cmd.add("-u");
        cmd.add(ROOT + "/run.py");
        if (names != null) {
            for (String n : names) {
                if (n != null && !n.isEmpty()) {
                    cmd.add(n);
                }
            }
        }
        Process p = null;
        try {
            ProcessBuilder pb = new ProcessBuilder(cmd);
            pb.directory(new File(ROOT));
            pb.redirectErrorStream(true);
            env(pb);
            p = pb.start();
            final Process proc = p;
            Thread watchdog = new Thread(new Runnable() {
                public void run() {
                    try {
                        Thread.sleep(Math.max(30000L, timeoutMs));
                        proc.destroy();
                    } catch (Throwable ignored) {
                    }
                }
            }, "ux-signin-watchdog");
            watchdog.setDaemon(true);
            watchdog.start();

            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
            String line;
            while ((line = br.readLine()) != null) {
                if (sink != null) {
                    sink.line(line);
                }
            }
            br.close();
            int rc = p.waitFor();
            watchdog.interrupt();
            return rc;
        } catch (Throwable e) {
            if (sink != null) {
                sink.line("启动失败：" + e);
            }
            if (p != null) {
                p.destroy();
            }
            return -1;
        }
    }

    /** 同步执行一段命令，返回合并后的输出（简单场景用，不流式）。 */
    public static String exec(long timeoutMs, String... cmd) throws IOException {
        final Process p = builder(cmd).start();
        Thread watchdog = new Thread(new Runnable() {
            public void run() {
                try {
                    Thread.sleep(timeoutMs);
                    p.destroy();
                } catch (Throwable ignored) {
                }
            }
        }, "ux-signin-exec");
        watchdog.setDaemon(true);
        watchdog.start();
        StringBuilder sb = new StringBuilder();
        BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
        String line;
        while ((line = br.readLine()) != null) {
            sb.append(line).append('\n');
        }
        br.close();
        try {
            p.waitFor();
        } catch (InterruptedException ignored) {
        }
        watchdog.interrupt();
        return sb.toString();
    }

    private static ProcessBuilder builder(String... cmd) {
        ProcessBuilder pb = new ProcessBuilder(cmd);
        pb.redirectErrorStream(true);
        env(pb);
        return pb;
    }

    private static void env(ProcessBuilder pb) {
        Map<String, String> e = pb.environment();
        e.put("PREFIX", PREFIX);
        e.put("HOME", HOME);
        e.put("PATH", PREFIX + "/bin:/system/bin:/system/xbin");
        e.put("TMPDIR", PREFIX + "/tmp");
        e.put("LANG", "C.UTF-8");
        e.remove("LD_PRELOAD");
        e.remove("LD_LIBRARY_PATH");
    }

    // ------------------------------------------------------------------ file io

    public static String read(File f) {
        if (f == null || !f.isFile()) {
            return "";
        }
        try {
            byte[] buf = new byte[(int) Math.min(f.length(), 512 * 1024)];
            FileInputStream in = new FileInputStream(f);
            int off = 0;
            int n;
            while (off < buf.length && (n = in.read(buf, off, buf.length - off)) > 0) {
                off += n;
            }
            in.close();
            return new String(buf, 0, off, "UTF-8");
        } catch (Throwable e) {
            return "";
        }
    }

    public static void write(File f, String body) throws IOException {
        File parent = f.getParentFile();
        if (parent != null && !parent.isDirectory()) {
            parent.mkdirs();
        }
        FileOutputStream os = new FileOutputStream(f);
        os.write(body.getBytes("UTF-8"));
        os.close();
    }

    /** 只读文件尾巴：日志可能几 MB，全读进内存不值。 */
    public static String tail(File f, int maxBytes) {
        if (f == null || !f.isFile()) {
            return "";
        }
        try {
            long len = f.length();
            long from = Math.max(0, len - maxBytes);
            java.io.RandomAccessFile raf = new java.io.RandomAccessFile(f, "r");
            raf.seek(from);
            byte[] buf = new byte[(int) (len - from)];
            raf.readFully(buf);
            raf.close();
            String s = new String(buf, "UTF-8");
            if (from > 0) {
                int nl = s.indexOf('\n');
                if (nl >= 0) {
                    s = s.substring(nl + 1);
                }
            }
            return s;
        } catch (Throwable e) {
            return "";
        }
    }

    // ------------------------------------------------------------------ cron

    private static boolean[] expand(String field, int min, int max) {
        boolean[] set = new boolean[max + 1];
        for (String part : field.split(",")) {
            part = part.trim();
            if (part.isEmpty()) {
                continue;
            }
            int step = 1;
            int slash = part.indexOf('/');
            if (slash >= 0) {
                step = Integer.parseInt(part.substring(slash + 1).trim());
                part = part.substring(0, slash).trim();
            }
            int lo;
            int hi;
            if (part.equals("*")) {
                lo = min;
                hi = max;
            } else if (part.contains("-")) {
                String[] r = part.split("-");
                lo = Integer.parseInt(r[0].trim());
                hi = Integer.parseInt(r[1].trim());
            } else {
                lo = Integer.parseInt(part);
                hi = lo;
            }
            if (step < 1) {
                step = 1;
            }
            for (int i = lo; i <= hi && i <= max; i += step) {
                if (i >= min) {
                    set[i] = true;
                }
            }
        }
        return set;
    }

    /**
     * 下次触发时间（毫秒），算不出来返回 0。
     *
     * <p>只按分钟暴力往后找 8 天，实现简单也不会错；「日」和「周」都限定时的 OR 语义
     * 没有实现（本功能用的是每天定时，用不到），两边都写就会按 AND 算。
     */
    public static long nextRunAt(String expr) {
        if (expr == null) {
            return 0;
        }
        String[] f = expr.trim().split("\\s+");
        if (f.length != 5) {
            return 0;
        }
        try {
            boolean[] mi = expand(f[0], 0, 59);
            boolean[] ho = expand(f[1], 0, 23);
            boolean[] dom = expand(f[2], 1, 31);
            boolean[] mo = expand(f[3], 1, 12);
            boolean[] dow = expand(f[4], 0, 7);
            if (dow.length > 7 && dow[7]) {
                dow[0] = true;
            }
            Calendar c = Calendar.getInstance();
            c.set(Calendar.SECOND, 0);
            c.set(Calendar.MILLISECOND, 0);
            c.add(Calendar.MINUTE, 1);
            for (int i = 0; i < 8 * 24 * 60; i++) {
                int minute = c.get(Calendar.MINUTE);
                int hour = c.get(Calendar.HOUR_OF_DAY);
                int day = c.get(Calendar.DAY_OF_MONTH);
                int mon = c.get(Calendar.MONTH) + 1;
                int week = c.get(Calendar.DAY_OF_WEEK) - 1;
                if (mi[minute] && ho[hour] && dom[day] && mo[mon] && dow[week]) {
                    return c.getTimeInMillis();
                }
                c.add(Calendar.MINUTE, 1);
            }
        } catch (Throwable ignored) {
        }
        return 0;
    }

    /** 人能读的定时说明：`10 8 * * *` → 每天 08:10。 */
    public static String describe(String expr) {
        if (expr == null) {
            return "";
        }
        String[] f = expr.trim().split("\\s+");
        if (f.length == 5 && f[0].matches("\\d{1,2}") && f[1].matches("\\d{1,2}")
                && f[2].equals("*") && f[3].equals("*") && f[4].equals("*")) {
            return "每天 " + pad2(f[1]) + ":" + pad2(f[0]);
        }
        return expr.trim();
    }

    /** 下次执行的人话：今天 08:10 / 明天 08:10 / 12月3日 08:10。 */
    public static String describeNext(long at) {
        if (at <= 0) {
            return "—";
        }
        Calendar now = Calendar.getInstance();
        Calendar t = Calendar.getInstance();
        t.setTimeInMillis(at);
        String hm = pad2(String.valueOf(t.get(Calendar.HOUR_OF_DAY))) + ":"
                + pad2(String.valueOf(t.get(Calendar.MINUTE)));
        boolean sameDay = now.get(Calendar.YEAR) == t.get(Calendar.YEAR)
                && now.get(Calendar.DAY_OF_YEAR) == t.get(Calendar.DAY_OF_YEAR);
        if (sameDay) {
            return "今天 " + hm;
        }
        now.add(Calendar.DAY_OF_YEAR, 1);
        boolean tomorrow = now.get(Calendar.YEAR) == t.get(Calendar.YEAR)
                && now.get(Calendar.DAY_OF_YEAR) == t.get(Calendar.DAY_OF_YEAR);
        if (tomorrow) {
            return "明天 " + hm;
        }
        return (t.get(Calendar.MONTH) + 1) + "月" + t.get(Calendar.DAY_OF_MONTH) + "日 " + hm;
    }

    private static String pad2(String v) {
        try {
            return String.format(java.util.Locale.US, "%02d", Integer.parseInt(v));
        } catch (Throwable e) {
            return v;
        }
    }

    public static String today() {
        Calendar c = Calendar.getInstance();
        return String.format(java.util.Locale.US, "%04d-%02d-%02d",
                c.get(Calendar.YEAR), c.get(Calendar.MONTH) + 1, c.get(Calendar.DAY_OF_MONTH));
    }
}
