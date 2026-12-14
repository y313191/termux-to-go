package com.termux.app.ux;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Build;
import android.provider.Settings;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

/**
 * 设置页里的「检查更新」卡片，自包含：UI + GitHub API 检查 + 进度显示 + 安装。
 * 直接在 ux_page_settings.xml 里以 <com.termux.app.ux.UxUpdateCard/> 引用，
 * 不需要改 UxSettingsPage 的代码。
 *
 * <p>下载交给共享的 {@link UxDownloader}：它强制走内置 127.0.0.1:18080 代理，
 * 因此下载也遵循 Termux 私有 hosts 映射；进度由它的 listener 回传到这里画进度条。
 */
public final class UxUpdateCard extends LinearLayout implements UxDownloader.Listener {

    private static final String TAG = "UxUpdateCard";

    /** 发布仓库。更新检查与下载都指向这里。 */
    private static final String OWNER = "y313191";
    private static final String REPO = "termux-to-go";
    private static final String API_LATEST =
            "https://api.github.com/repos/" + OWNER + "/" + REPO + "/releases/latest";
    private static final String APKMIRROR_FALLBACK =
            "https://github.com/" + OWNER + "/" + REPO + "/releases/latest";

    private TextView statusText;
    /** 版本号行：当前 vN → 最新 vM，常驻显示。 */
    private TextView versionText;
    /** 下载进度：进度条 + 百分比文字，仅下载中显示。 */
    private ProgressBar progressBar;
    private TextView progressText;
    private TextView button;

    private String remoteVersion = null;
    private String downloadUrl;
    private boolean checking;
    private UxDownloader.Task activeTask;
    /** 0=检查更新 1=下载安装(浏览器下载器) 2=打开网页 */
    private int actionMode;
    private boolean listenerRegistered;

    /** 代码里直接 new 时用。 */
    public UxUpdateCard(Context ctx) {
        this(ctx, null);
    }

    /**
     * XML inflate 必需：LayoutInflater 固定用 (Context, AttributeSet) 签名构造自定义 View，
     * 缺这个构造函数会导致「Error inflating class UxUpdateCard」，设置页里卡片直接消失。
     */
    public UxUpdateCard(Context ctx, AttributeSet attrs) {
        super(ctx, attrs);
        setOrientation(VERTICAL);
        buildUi();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        UxDownloader.addListener(this);
        listenerRegistered = true;
        // 若下载在别的界面已开始，回到卡片时也能看到进度
        syncFromActiveTask();
    }

    @Override
    protected void onDetachedFromWindow() {
        if (listenerRegistered) {
            UxDownloader.removeListener(this);
            listenerRegistered = false;
        }
        super.onDetachedFromWindow();
    }

    // ---------------------------------------------------------------- UI

    private void buildUi() {
        Context c = getContext();
        int pad = UxTokens.dp(c, UxTokens.CARD_PAD);

        setBackground(UxTokens.cardBg(c));
        setPadding(pad, pad, pad, pad);

        // 标题行：左侧「检查更新」+ 右侧当前版本 pill
        LinearLayout header = new LinearLayout(c);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        addView(header, new LinearLayout.LayoutParams(
                LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        TextView title = new TextView(c);
        title.setText("检查更新");
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_H2);
        title.setTextColor(textMain());
        title.setTypeface(UxTokens.titleFace());
        header.addView(title, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView badge = new TextView(c);
        badge.setText(UxUpdateVersion.get());
        badge.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_SMALL);
        badge.setTextColor(textMain());
        badge.setTypeface(UxTokens.bodyFace());
        UxTokens.tabular(badge);
        badge.setGravity(Gravity.CENTER);
        badge.setPadding(UxTokens.dp(c, 10), UxTokens.dp(c, 3),
                UxTokens.dp(c, 10), UxTokens.dp(c, 3));
        badge.setBackground(UxTokens.pill(c, false));
        header.addView(badge, new LinearLayout.LayoutParams(-2, -2));

        // 版本号行（检查后显示「当前 → 最新」；初始显示当前）
        versionText = new TextView(c);
        versionText.setText(versionLine());
        versionText.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
        versionText.setTextColor(textMain());
        versionText.setTypeface(UxTokens.bodyFace());
        UxTokens.tabular(versionText);
        LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(
                LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        vlp.topMargin = UxTokens.dp(c, 10);
        versionText.setLayoutParams(vlp);
        addView(versionText);

        statusText = new TextView(c);
        statusText.setText("点击检查是否有新版本");
        statusText.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_SMALL);
        statusText.setTextColor(textDim());
        statusText.setTypeface(UxTokens.bodyFace());
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        lp.topMargin = UxTokens.dp(c, 4);
        statusText.setLayoutParams(lp);
        addView(statusText);

        // 进度条（下载中显示）
        progressBar = new ProgressBar(c, null, android.R.attr.progressBarStyleHorizontal);
        progressBar.setMax(100);
        progressBar.setIndeterminate(false);
        progressBar.setProgressTintList(android.content.res.ColorStateList.valueOf(UxTokens.INK));
        progressBar.setProgressBackgroundTintList(
                android.content.res.ColorStateList.valueOf(UxTokens.TRACK));
        progressBar.setVisibility(View.GONE);
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        plp.topMargin = UxTokens.dp(c, 10);
        progressBar.setLayoutParams(plp);
        addView(progressBar);

        progressText = new TextView(c);
        progressText.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_SMALL);
        progressText.setTextColor(textDim());
        progressText.setTypeface(UxTokens.bodyFace());
        UxTokens.tabular(progressText);
        progressText.setVisibility(View.GONE);
        LinearLayout.LayoutParams ptlp = new LinearLayout.LayoutParams(
                LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        ptlp.topMargin = UxTokens.dp(c, 3);
        progressText.setLayoutParams(ptlp);
        addView(progressText);

        button = new TextView(c);
        button.setText("检查更新");
        button.setTextSize(TypedValue.COMPLEX_UNIT_SP, UxTokens.FS_BODY);
        button.setTextColor(buttonFg());
        button.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        button.setGravity(Gravity.CENTER);
        button.setBackground(UxTokens.solid(c, buttonBg(), UxTokens.RADIUS_PILL));
        int bpad = UxTokens.dp(c, 12);
        button.setPadding(bpad, bpad / 2, bpad, bpad / 2);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        blp.topMargin = UxTokens.dp(c, 14);
        button.setLayoutParams(blp);
        button.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                onButtonClick();
            }
        });
        addView(button);
    }

    private String versionLine() {
        if (remoteVersion != null) {
            return "当前 " + UxUpdateVersion.get() + "   →   最新 " + remoteVersion;
        }
        return "当前版本 " + UxUpdateVersion.get();
    }

    /**
     * 版本号转成可比较的单调整数。支持两种格式：
     * <ul>
     *   <li>新格式 {@code rc0.118-v{M}.{MM}} → {@code M*1000 + MM}（如 v13.01 → 13001）；</li>
     *   <li>旧纯数字 tag {@code v13} → {@code M*1000}（13000），映射到同一量纲，老设备能平滑升级。</li>
     * </ul>
     * 解析失败返回 -1。
     */
    private static long versionValue(String s) {
        if (s == null) {
            return -1L;
        }
        String t = s.trim();
        // 提取迭代部分：rc0.118-v13.01 → "13.01"；v13 → "13"
        int vIdx = t.lastIndexOf("-v");
        String core;
        if (vIdx >= 0) {
            core = t.substring(vIdx + 2);
        } else if (t.toLowerCase().startsWith("v")) {
            core = t.substring(1);
        } else {
            core = t;
        }
        // 分离大版本和小版本
        int major;
        int minor = 0;
        int dot = core.indexOf('.');
        if (dot >= 0) {
            try {
                major = Integer.parseInt(core.substring(0, dot).trim());
            } catch (NumberFormatException e) {
                return -1L;
            }
            String m = core.substring(dot + 1).trim();
            // 只取数字部分（容忍 "01"、"01-beta" 等）
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < m.length(); i++) {
                char ch = m.charAt(i);
                if (ch >= '0' && ch <= '9') {
                    sb.append(ch);
                } else {
                    break;
                }
            }
            if (sb.length() == 0) {
                minor = 0;
            } else {
                try {
                    minor = Integer.parseInt(sb.toString());
                } catch (NumberFormatException e) {
                    minor = 0;
                }
            }
        } else {
            // 纯数字（旧格式）：如 "13"
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < core.length(); i++) {
                char ch = core.charAt(i);
                if (ch >= '0' && ch <= '9') {
                    sb.append(ch);
                } else {
                    break;
                }
            }
            if (sb.length() == 0) {
                return -1L;
            }
            try {
                major = Integer.parseInt(sb.toString());
            } catch (NumberFormatException e) {
                return -1L;
            }
        }
        return (long) major * 1000L + minor;
    }

    // 与全项目设计系统一致：中性灰阶 + 黑底白字主按钮，不引入第二个品牌色。
    private int textMain() {
        return UxTokens.INK;
    }

    private int textDim() {
        return UxTokens.MUTED;
    }

    private int buttonBg() {
        return UxTokens.INK;
    }

    private int buttonFg() {
        return UxTokens.ON_INK;
    }

    // ---------------------------------------------------------------- 交互

    private void onButtonClick() {
        if (checking) {
            return;
        }
        if (activeTask != null && (activeTask.state == UxDownloader.RUNNING
                || activeTask.state == UxDownloader.QUEUED)) {
            // 下载中再点 = 取消
            UxDownloader.cancel(activeTask);
            return;
        }
        if (actionMode == 1 && downloadUrl != null) {
            confirmDownload();
        } else if (actionMode == 2) {
            openReleasePage();
        } else {
            checkUpdate();
        }
    }

    private void openReleasePage() {
        // 走内置浏览器：把 URL 交给浏览页加载并切到该 tab，而不是唤起系统浏览器。
        try {
            UxBrowserPage.requestOpenUrl(APKMIRROR_FALLBACK);
            ((UxShellActivity) getContext()).switchTo(6); // 浏览是第 7 个 tab（index 6）
        } catch (Throwable t) {
            // 回退：系统浏览器
            try {
                Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(APKMIRROR_FALLBACK));
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                getContext().startActivity(intent);
            } catch (Throwable ignored) {
                Toast.makeText(getContext(), "打开失败：" + shortMsg(t), Toast.LENGTH_SHORT).show();
            }
        }
    }

    private void checkUpdate() {
        // 检查也走内置代理，先确保它在跑（用户可能没先打开浏览器页）。
        try {
            UxLocalProxy.get().start(getContext().getApplicationContext());
        } catch (Throwable ignored) {
        }
        checking = true;
        button.setEnabled(false);
        button.setText("检查中…");
        statusText.setText("正在连接 GitHub…");
        new CheckTask().execute();
    }

    private void confirmDownload() {
        UxDialog.Opts o = new UxDialog.Opts();
        o.positive = "下载安装";
        o.negative = "取消";
        o.onPositive = new android.content.DialogInterface.OnClickListener() {
            @Override
            public void onClick(android.content.DialogInterface dialog, int which) {
                startDownload();
            }
        };
        UxDialog.message((Activity) getContext(), "发现新版本 " + remoteVersion,
                "当前 " + UxUpdateVersion.get() + "，是否下载并安装 " + remoteVersion + "？\n"
                        + "下载经内置浏览器下载器（走代理 / hosts），完成后自动唤起安装。",
                o);
    }

    private void startDownload() {
        String name = "termux-to-go-" + remoteVersion + ".apk";
        activeTask = UxDownloader.enqueue(getContext().getApplicationContext(),
                downloadUrl, name, true);
        button.setText("取消下载");
        button.setEnabled(true);
        statusText.setText("下载中：" + remoteVersion);
        showProgress(activeTask);
    }

    // ---------------------------------------------------------------- 进度回调

    @Override
    public void onProgress(UxDownloader.Task task) {
        if (task == activeTask) {
            showProgress(task);
        }
    }

    @Override
    public void onState(UxDownloader.Task task) {
        if (task != activeTask) {
            return;
        }
        if (task.state == UxDownloader.DONE) {
            progressBar.setProgress(100);
            progressText.setText("下载完成 " + humanSize(task.received));
            statusText.setText("下载完成，准备安装…");
            button.setText("重新安装");
            button.setEnabled(true);
        } else if (task.state == UxDownloader.FAILED) {
            progressBar.setVisibility(View.GONE);
            progressText.setVisibility(View.GONE);
            statusText.setText("下载失败：" + (task.error == null ? "未知错误" : task.error));
            button.setText("重试下载");
            button.setEnabled(true);
        } else if (task.state == UxDownloader.CANCELLED) {
            progressBar.setVisibility(View.GONE);
            progressText.setVisibility(View.GONE);
            statusText.setText("已取消下载");
            button.setText("重新下载");
            button.setEnabled(true);
        } else if (task.state == UxDownloader.RUNNING) {
            statusText.setText("下载中：" + remoteVersion);
            button.setText("取消下载");
            button.setEnabled(true);
        }
    }

    private void syncFromActiveTask() {
        if (activeTask == null) {
            return;
        }
        if (activeTask.state == UxDownloader.RUNNING || activeTask.state == UxDownloader.QUEUED) {
            showProgress(activeTask);
        } else {
            onState(activeTask);
        }
    }

    private void showProgress(UxDownloader.Task task) {
        try {
            progressBar.setVisibility(View.VISIBLE);
            progressText.setVisibility(View.VISIBLE);
            int pct = task.percent();
            if (pct >= 0) {
                progressBar.setIndeterminate(false);
                progressBar.setProgress(pct);
                progressText.setText(pct + "% · " + humanSize(task.received)
                        + " / " + humanSize(task.total));
            } else {
                progressBar.setIndeterminate(true);
                progressText.setText(humanSize(task.received));
            }
        } catch (Throwable ignored) {
        }
    }

    private static String humanSize(long bytes) {
        if (bytes < 1024L) {
            return bytes + " B";
        }
        if (bytes < 1024L * 1024L) {
            return (bytes / 1024L) + " KB";
        }
        return String.format(java.util.Locale.US, "%.1f MB", bytes / (1024.0 * 1024.0));
    }

    // ---------------------------------------------------------------- 网络（仅 API 检查）

    private static String httpGet(String urlStr) throws Exception {
        // 首选走内置代理（hosts 映射对检查也生效）；代理不可用时回退直连，保证检查不因代理挂掉而失败。
        try {
            return httpGetVia(urlStr, true);
        } catch (Throwable proxied) {
            return httpGetVia(urlStr, false);
        }
    }

    private static String httpGetVia(String urlStr, boolean proxied) throws Exception {
        HttpURLConnection conn = null;
        try {
            if (proxied) {
                conn = UxDownloader.openProxied(urlStr);
            } else {
                conn = (HttpURLConnection) new URL(urlStr).openConnection();
                conn.setConnectTimeout(12000);
                conn.setReadTimeout(20000);
            }
            conn.setRequestMethod("GET");
            conn.setRequestProperty("Accept", "application/vnd.github+json");
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) {
                throw new IllegalStateException("HTTP " + code);
            }
            InputStream in = new BufferedInputStream(conn.getInputStream());
            byte[] bytes = readAll(in);
            in.close();
            return new String(bytes, StandardCharsets.UTF_8);
        } finally {
            if (conn != null) {
                conn.disconnect();
            }
        }
    }

    private static byte[] readAll(InputStream in) throws Exception {
        java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) != -1) {
            out.write(buf, 0, n);
        }
        return out.toByteArray();
    }

    /** 手写极简 JSON 取值：取第一个匹配 key 的字符串值。够用，避免引入 JSON 库。 */
    private static String jsonString(String json, String key) {
        String needle = "\"" + key + "\"";
        int i = json.indexOf(needle);
        if (i < 0) {
            return null;
        }
        int colon = json.indexOf(':', i + needle.length());
        if (colon < 0) {
            return null;
        }
        int q = colon + 1;
        while (q < json.length() && Character.isWhitespace(json.charAt(q))) {
            q++;
        }
        if (q >= json.length() || json.charAt(q) != '"') {
            return null;
        }
        int end = q + 1;
        while (end < json.length()) {
            char ch = json.charAt(end);
            if (ch == '\\') {
                end += 2;
                continue;
            }
            if (ch == '"') {
                return json.substring(q + 1, end);
            }
            end++;
        }
        return null;
    }

    /** 从 releases/latest 的 JSON 里找 APK 下载直链。 */
    private static String findApkUrl(String json) {
        int idx = 0;
        String lastName = null;
        while (true) {
            int namePos = json.indexOf("\"name\"", idx);
            int urlPos = json.indexOf("\"browser_download_url\"", idx);
            if (namePos < 0 && urlPos < 0) {
                break;
            }
            if (namePos >= 0 && (urlPos < 0 || namePos < urlPos)) {
                lastName = jsonString(json.substring(namePos), "name");
                idx = namePos + 6;
            } else {
                String url = jsonString(json.substring(urlPos), "browser_download_url");
                if (url != null && lastName != null && lastName.toLowerCase().endsWith(".apk")) {
                    return url;
                }
                idx = urlPos + 22;
            }
        }
        return null;
    }

    private final class CheckTask extends AsyncTask<Void, Void, String> {
        @Override
        protected String doInBackground(Void... params) {
            try {
                return httpGet(API_LATEST);
            } catch (Throwable t) {
                return "ERR:" + shortMsg(t);
            }
        }

        @Override
        protected void onPostExecute(String result) {
            checking = false;
            button.setEnabled(true);
            if (result == null || result.startsWith("ERR:")) {
                String msg = result == null ? "未知错误" : result.substring(4);
                statusText.setText("检查失败：" + msg);
                versionText.setText(versionLine());
                button.setText("重试检查");
                actionMode = 0;
                remoteVersion = null;
                downloadUrl = null;
                return;
            }
            try {
                String tag = jsonString(result, "tag_name");
                String url = findApkUrl(result);
                long verVal = versionValue(tag);
                remoteVersion = tag;
                downloadUrl = url;
                versionText.setText(versionLine());
                if (verVal < 0) {
                    statusText.setText("无法解析最新版本");
                    button.setText("重试检查");
                    actionMode = 0;
                    remoteVersion = null;
                    return;
                }
                long localVal = versionValue(UxUpdateVersion.get());
                if (verVal > localVal) {
                    statusText.setText("发现新版本 " + tag + "，点击下载安装");
                    if (url == null) {
                        statusText.setText("新版本 " + tag + "，但未找到 APK 附件");
                        button.setText("打开网页");
                        actionMode = 2;
                    } else {
                        button.setText("下载安装");
                        actionMode = 1;
                    }
                } else {
                    statusText.setText("已是最新版本 ✓");
                    button.setText("重新检查");
                    actionMode = 0;
                }
            } catch (Throwable t) {
                statusText.setText("检查失败：数据解析异常");
                versionText.setText(versionLine());
                button.setText("重试检查");
                actionMode = 0;
                remoteVersion = null;
                downloadUrl = null;
            }
        }
    }

    private static String shortMsg(Throwable t) {
        String m = t.getMessage();
        if (m == null || m.length() == 0) {
            m = t.getClass().getSimpleName();
        }
        if (m.length() > 80) {
            m = m.substring(0, 80);
        }
        return m;
    }
}
