package com.termux.app.ux;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Dynamically-built services page shown when the bottom "service" tab is
 * active. Hosts switches for the embedded web file server and the FTP server.
 * Colors follow the system light / dark theme and rebuild when it changes.
 */
public final class ServicePanelView extends LinearLayout {

    // Fallbacks only used when the host theme attribute cannot be resolved.
    private static final int F_PAGE_DARK = UxTokens.BG;
    private static final int F_PAGE_LIGHT = UxTokens.BG;
    private static final int F_CARD_DARK = UxTokens.SURFACE;
    private static final int F_CARD_LIGHT = UxTokens.SURFACE;
    private static final int F_STROKE_DARK = UxTokens.BORDER;
    private static final int F_STROKE_LIGHT = UxTokens.BORDER;
    private static final int F_TEXT_DARK = UxTokens.INK;
    private static final int F_TEXT_LIGHT = UxTokens.INK;
    private static final int F_DIM_DARK = UxTokens.MUTED;
    private static final int F_DIM_LIGHT = UxTokens.MUTED;
    private static final int F_ACCENT = UxTokens.INK;
    private static final int F_ERR_DARK = UxTokens.DANGER;
    private static final int F_ERR_LIGHT = UxTokens.DANGER;

    private static final String PREFS = "filesvc";

    private final Activity act;
    private LinearLayout content;
    private TextView webStatus;
    private TextView ftpStatus;
    private TextView tunStatus;
    private TextView webCopy;
    private TextView ftpCopy;
    private TextView tunCopy;
    private Switch webSwitch;
    private Switch ftpSwitch;
    private Switch tunSwitch;

    /** 0 = no-login relay (bore.pub), 1 = own frps server. */
    private static final int ENGINE_BORE = 0;
    private static final int ENGINE_FRP = 1;
    /** Pseudo service id used by {@link #statusRow} for the tunnel card. */
    private static final int SVC_TUNNEL = 9;
    private static final Handler sMain = new Handler(Looper.getMainLooper());
    private final Runnable frpTicker = new Runnable() {
        public void run() {
            refreshTunnel();
            if (isAttachedToWindow()) {
                sMain.postDelayed(this, 1200);
            }
        }
    };

    private boolean dark;
    private int pageBg;
    private int cardBg;
    private int stroke;
    private int textMain;
    private int textDim;
    private int accent;
    private int danger;
    /** Only one failure toast per outage, not one per 1.2s refresh. */
    private boolean tunToastShown;

    public ServicePanelView(Activity a) {
        super(a);
        act = a;
        ServerRoot.init(a);
        FrpClient.init(a);
        BoreTunnel.init(a);
        setOrientation(VERTICAL);
        setTag("svc_panel");
        resolveTheme();
        buildUi();
    }

    private boolean systemDark() {
        // Light-only palette: the monochrome system has no dark variant.
        return false;

    }/** Resolve a theme attribute (e.g. "uxSurface") to its color value. */
    private int themeColor(String attrName, int fallback) {
        try {
            int attrId = act.getResources().getIdentifier(attrName, "attr", act.getPackageName());
            if (attrId == 0) {
                return fallback;
            }
            TypedValue tv = new TypedValue();
            if (act.getTheme().resolveAttribute(attrId, tv, true)) {
                if (tv.type >= TypedValue.TYPE_FIRST_COLOR_INT
                        && tv.type <= TypedValue.TYPE_LAST_COLOR_INT) {
                    return tv.data;
                }
                if (tv.resourceId != 0) {
                    return act.getResources().getColor(tv.resourceId);
                }
            }
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private void resolveTheme() {
        dark = systemDark();
        pageBg = themeColor("uxBg", dark ? F_PAGE_DARK : F_PAGE_LIGHT);
        cardBg = themeColor("uxSurface", dark ? F_CARD_DARK : F_CARD_LIGHT);
        stroke = themeColor("uxDivider", dark ? F_STROKE_DARK : F_STROKE_LIGHT);
        textMain = themeColor("uxText", dark ? F_TEXT_DARK : F_TEXT_LIGHT);
        textDim = themeColor("uxTextSecondary", dark ? F_DIM_DARK : F_DIM_LIGHT);
        accent = themeColor("colorPrimary", F_ACCENT);
        danger = themeColor("uxDanger", dark ? F_ERR_DARK : F_ERR_LIGHT);
        if (accent == F_ACCENT) {
            try {
                int cid = act.getResources().getIdentifier("ux_accent", "color", act.getPackageName());
                if (cid != 0) {
                    accent = act.getResources().getColor(cid);
                }
            } catch (Throwable ignored) {
            }
        }
    }

    /** Rebuild the page when the app light/dark palette changed. */
    public void applyTheme() {
        int oldPage = pageBg;
        int oldCard = cardBg;
        int oldText = textMain;
        resolveTheme();
        if (pageBg != oldPage || cardBg != oldCard || textMain != oldText) {
            buildUi();
            refresh();
        }
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }

    /** White plate with a hairline border, inner highlight and a whisper of shadow. */
    private void styleCard(View v) {
        if (v == null) {
            return;
        }
        v.setBackground(UxTokens.cardBg(act));
        v.setElevation(dp(1));
    }

    private void buildUi() {
        removeAllViews();
        setBackgroundColor(pageBg);

        ScrollView sv = new ScrollView(act);
        sv.setFillViewport(true);
        content = new LinearLayout(act);
        content.setOrientation(VERTICAL);
        content.setPadding(dp(16), dp(16), dp(16), dp(16));
        sv.addView(content, new ViewGroup.LayoutParams(-1, -2));
        addView(sv, new LinearLayout.LayoutParams(-1, -1));

        // ---- page title, consistent with the other bottom-tab pages ----
        TextView pageTitle = new TextView(act);
        pageTitle.setText("服务");
        pageTitle.setTextSize(UxTokens.FS_H1);
        pageTitle.setTypeface(UxTokens.titleFace());
        pageTitle.setLetterSpacing(-0.01f);
        pageTitle.setTextColor(textMain);
        content.addView(pageTitle, lp(-1, -2, 0, 0, 0, dp(14)));

        // ---- Web card ----
        LinearLayout webCard = new LinearLayout(act);
        webCard.setOrientation(VERTICAL);
        styleCard(webCard);
        webCard.setPadding(dp(16), dp(14), dp(16), dp(14));

        LinearLayout webRow = new LinearLayout(act);
        webRow.setOrientation(HORIZONTAL);
        webRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView webTitle = new TextView(act);
        webTitle.setText("Web 文件服务器");
        webTitle.setTextColor(textMain);
        webTitle.setTextSize(16);
        webRow.addView(webTitle, new LinearLayout.LayoutParams(0, -2, 1f));
        webSwitch = new Switch(act);
        tintSwitch(webSwitch);
        webSwitch.setOnCheckedChangeListener(webListener);
        webRow.addView(webSwitch, new LinearLayout.LayoutParams(-2, -2));
        webCard.addView(webRow, lp(-2, -2, 0, 0, 0, 0));

        webStatus = new TextView(act);
        webStatus.setTextColor(textDim);
        webStatus.setTextSize(13);
        webCard.addView(statusRow(webStatus, 0), lp(-1, -2, 0, dp(8), 0, 0));
        webCard.addView(rootRow(ServerRoot.SVC_WEB), lp(-1, -2, 0, dp(10), 0, 0));

        content.addView(webCard, lp(-1, -2, 0, 0, 0, dp(14)));

        // ---- FTP card ----
        LinearLayout ftpCard = new LinearLayout(act);
        ftpCard.setOrientation(VERTICAL);
        styleCard(ftpCard);
        ftpCard.setPadding(dp(16), dp(14), dp(16), dp(14));

        LinearLayout ftpRow = new LinearLayout(act);
        ftpRow.setOrientation(HORIZONTAL);
        ftpRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView ftpTitle = new TextView(act);
        ftpTitle.setText("FTP 服务器");
        ftpTitle.setTextColor(textMain);
        ftpTitle.setTextSize(16);
        ftpRow.addView(ftpTitle, new LinearLayout.LayoutParams(0, -2, 1f));
        ftpSwitch = new Switch(act);
        tintSwitch(ftpSwitch);
        ftpSwitch.setOnCheckedChangeListener(ftpListener);
        ftpRow.addView(ftpSwitch, new LinearLayout.LayoutParams(-2, -2));
        ftpCard.addView(ftpRow, lp(-2, -2, 0, 0, 0, 0));

        ftpStatus = new TextView(act);
        ftpStatus.setTextColor(textDim);
        ftpStatus.setTextSize(13);
        ftpCard.addView(statusRow(ftpStatus, ServerRoot.SVC_FTP), lp(-1, -2, 0, dp(8), 0, 0));
        ftpCard.addView(rootRow(ServerRoot.SVC_FTP), lp(-1, -2, 0, dp(10), 0, 0));

        content.addView(ftpCard, lp(-1, -2, 0, 0, 0, dp(14)));

        // ---- Tunnel card: no-login relay (default) or own FRP server ----
        LinearLayout tunCard = new LinearLayout(act);
        tunCard.setOrientation(VERTICAL);
        styleCard(tunCard);
        tunCard.setPadding(dp(16), dp(14), dp(16), dp(14));
        tunCard.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                copyTunnelUrl();
            }
        });
        tunCard.setOnLongClickListener(new View.OnLongClickListener() {
            public boolean onLongClick(View v) {
                showTunnelLog();
                return true;
            }
        });

        LinearLayout tunRow = new LinearLayout(act);
        tunRow.setOrientation(HORIZONTAL);
        tunRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView tunTitle = new TextView(act);
        tunTitle.setText("内网穿透");
        tunTitle.setTextColor(textMain);
        tunTitle.setTextSize(16);
        tunRow.addView(tunTitle, new LinearLayout.LayoutParams(0, -2, 1f));

        TextView tunCfg = new TextView(act);
        tunCfg.setText("配置");
        tunCfg.setTextSize(13);
        tunCfg.setTextColor(accent);
        tunCfg.setPadding(dp(10), dp(4), dp(10), dp(4));
        tunCfg.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                openTunnelConfig();
            }
        });
        tunRow.addView(tunCfg, new LinearLayout.LayoutParams(-2, -2));

        tunSwitch = new Switch(act);
        tintSwitch(tunSwitch);
        tunSwitch.setOnCheckedChangeListener(tunListener);
        LinearLayout.LayoutParams tunSwLp = new LinearLayout.LayoutParams(-2, -2);
        tunSwLp.setMargins(dp(4), 0, 0, 0);
        tunRow.addView(tunSwitch, tunSwLp);
        tunCard.addView(tunRow, lp(-2, -2, 0, 0, 0, 0));

        tunStatus = new TextView(act);
        tunStatus.setTextColor(textDim);
        tunStatus.setTextSize(13);
        tunCard.addView(statusRow(tunStatus, SVC_TUNNEL), lp(-1, -2, 0, dp(8), 0, 0));

        content.addView(tunCard, lp(-1, -2, 0, 0, 0, dp(2)));

        refresh();
        playEnter();
    }

    /** Cards fade up one after another instead of appearing all at once. */
    private void playEnter() {
        UxPageAnim.staggerIn(content, 60, 55);
    }

    /** Give switches the app accent color instead of the default theme tint. */
    private void tintSwitch(Switch s) {
        try {
            int thumbOn = UxTokens.INK;
            int thumbOff = UxTokens.SURFACE;
            int trackOn = 0xFFBDBDBD;
            int trackOff = UxTokens.SURFACE_2;
            ColorStateList thumb = new ColorStateList(
                    new int[][]{{android.R.attr.state_checked}, {-android.R.attr.state_checked}},
                    new int[]{thumbOn, thumbOff});
            ColorStateList track = new ColorStateList(
                    new int[][]{{android.R.attr.state_checked}, {-android.R.attr.state_checked}},
                    new int[]{trackOn, trackOff});
            s.setThumbTintList(thumb);
            s.setTrackTintList(track);
        } catch (Throwable ignored) {
        }
    }

    private LinearLayout.LayoutParams lp(int w, int h, int l, int t, int r, int b) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(w, h);
        p.setMargins(l, t, r, b);
        return p;
    }

    /**
     * Status line of one card: text on the left, a "复制" pill on the right that
     * only shows while the service is reachable. Tapping the text copies too.
     */
    private LinearLayout statusRow(TextView status, final int svc) {
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.addView(status, new LinearLayout.LayoutParams(0, -2, 1f));

        final TextView copy = copyBtn();
        copy.setVisibility(GONE);
        View.OnClickListener tap = new View.OnClickListener() {
            public void onClick(View v) {
                if (svc == SVC_TUNNEL) {
                    copyTunnelUrl();
                } else {
                    copyServiceUrl(svc);
                }
            }
        };
        copy.setOnClickListener(tap);
        status.setOnClickListener(tap);
        if (svc == ServerRoot.SVC_WEB) {
            webCopy = copy;
        } else if (svc == ServerRoot.SVC_FTP) {
            ftpCopy = copy;
        } else {
            tunCopy = copy;
        }
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(-2, -2);
        clp.setMargins(dp(10), 0, 0, 0);
        row.addView(copy, clp);
        return row;
    }

    /** Small outlined pill used by the copy action. */
    private TextView copyBtn() {
        TextView t = new TextView(act);
        t.setText("复制");
        t.setTextSize(12);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(14), dp(5), dp(14), dp(5));
        t.setBackground(UxTokens.outline(act, UxTokens.RADIUS_PILL));
        t.setTextColor(UxTokens.INK);
        t.setElevation(dp(1));
        return t;
    }

    /** Copy the LAN address of the running web / ftp server. */
    private void copyServiceUrl(int svc) {
        String url;
        if (svc == ServerRoot.SVC_WEB) {
            if (!HttpFileServer.isRunning()) {
                toast("开启后可复制地址");
                return;
            }
            url = "http://" + HttpFileServer.localIp() + ":" + HttpFileServer.getPort();
        } else {
            if (!FtpServer.isRunning()) {
                toast("开启后可复制地址");
                return;
            }
            url = "ftp://" + HttpFileServer.localIp() + ":" + FtpServer.getPort();
        }
        copyText(url);
    }

    private void copyText(String text) {
        try {
            android.content.ClipboardManager cm =
                    (android.content.ClipboardManager) act.getSystemService(Activity.CLIPBOARD_SERVICE);
            cm.setPrimaryClip(android.content.ClipData.newPlainText("url", text));
            toast("已复制  " + text);
        } catch (Throwable ignored) {
        }
    }

    /** Root picker shown inside one service card ("目录  内部存储 | Termux 主目录"). */
    private LinearLayout rootRow(final int svc) {
        LinearLayout row = new LinearLayout(act);
        row.setOrientation(HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);

        TextView head = new TextView(act);
        head.setText("目录");
        head.setTextSize(12);
        head.setTextColor(textDim);
        row.addView(head, new LinearLayout.LayoutParams(0, -2, 1f));

        final TextView[] chips = new TextView[2];
        final int[] modes = {ServerRoot.MODE_STORAGE, ServerRoot.MODE_TERMUX};
        for (int i = 0; i < 2; i++) {
            final int idx = i;
            chips[i] = chip(i == 0 ? "内部存储" : "Termux 主目录", ServerRoot.mode(svc) == modes[i]);
            chips[i].setTextSize(12);
            chips[i].setPadding(dp(12), dp(6), dp(12), dp(6));
            if (modes[i] == ServerRoot.MODE_TERMUX && !ServerRoot.termuxAvailable()) {
                chips[i].setTextColor(dark ? UxTokens.INK : UxTokens.MUTED);
            } else {
                chips[i].setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        onPickRoot(svc, modes[idx], chips);
                    }
                });
            }
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(-2, -2);
            if (i > 0) {
                clp.setMargins(dp(8), 0, 0, 0);
            }
            row.addView(chips[i], clp);
        }
        return row;
    }

    /** Switch the root of one service only; that server is restarted alone. */
    private void onPickRoot(final int svc, final int mode, final TextView[] chips) {
        if (mode == ServerRoot.mode(svc)) {
            return;
        }
        if (mode == ServerRoot.MODE_TERMUX && !ServerRoot.termuxAvailable()) {
            toast("无法访问 Termux 主目录");
            return;
        }
        ServerRoot.setMode(act, svc, mode);
        for (int i = 0; i < chips.length; i++) {
            styleChip(chips[i], (i == 0 ? ServerRoot.MODE_STORAGE : ServerRoot.MODE_TERMUX) == mode);
            chips[i].setTextSize(12);
            chips[i].setPadding(dp(12), dp(6), dp(12), dp(6));
        }
        final boolean running = svc == ServerRoot.SVC_WEB
                ? HttpFileServer.isRunning() : FtpServer.isRunning();
        refresh();
        if (!running) {
            return;
        }
        Thread t = new Thread(new Runnable() {
            public void run() {
                if (svc == ServerRoot.SVC_WEB) {
                    HttpFileServer.stopServer();
                } else {
                    FtpServer.stopServer();
                }
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ignored) {
                }
                if (svc == ServerRoot.SVC_WEB) {
                    HttpFileServer.startServer();
                } else {
                    FtpServer.startServer();
                }
                sMain.post(new Runnable() {
                    public void run() {
                        refresh();
                    }
                });
            }
        }, "root-switch");
        t.start();
    }


    private final CompoundButton.OnCheckedChangeListener webListener =
            new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    onToggleWeb(on);
                }
            };

    private final CompoundButton.OnCheckedChangeListener ftpListener =
            new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    onToggleFtp(on);
                }
            };

    private final CompoundButton.OnCheckedChangeListener tunListener =
            new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) {
                    onToggleTunnel(on);
                }
            };

    private boolean hasStorage() {
        return act.checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED
                && act.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED;
    }

    private void askStorage() {
        try {
            act.requestPermissions(new String[]{
                    Manifest.permission.READ_EXTERNAL_STORAGE,
                    Manifest.permission.WRITE_EXTERNAL_STORAGE}, 7001);
        } catch (Throwable ignored) {
        }
    }

    private void prefs(boolean web, boolean ftp) {
        SharedPreferences p = act.getSharedPreferences(PREFS, 0);
        p.edit().putBoolean("web", web).putBoolean("ftp", ftp).apply();
    }

    private void setSilent(Switch s, boolean checked) {
        if (s == null) {
            return;
        }
        s.setOnCheckedChangeListener(null);
        s.setChecked(checked);
        s.setOnCheckedChangeListener(s == webSwitch ? webListener
                : (s == ftpSwitch ? ftpListener : tunListener));
    }

    /** Storage permission is only needed when that service serves shared storage. */
    private boolean needsStorage(int svc) {
        return ServerRoot.mode(svc) == ServerRoot.MODE_STORAGE && !hasStorage();
    }

    private void onToggleWeb(boolean on) {
        if (on) {
            if (needsStorage(ServerRoot.SVC_WEB)) {
                setSilent(webSwitch, false);
                prefs(false, ftpSwitch != null && ftpSwitch.isChecked());
                askStorage();
                toast("需要存储权限，授权后请再次打开");
                return;
            }
            Thread t = new Thread(new Runnable() {
                public void run() {
                    final String url = HttpFileServer.startServer();
                    sMain.post(new Runnable() {
                        public void run() {
                            if (url != null) {
                                prefs(true, ftpSwitch != null && ftpSwitch.isChecked());
                                toast("Web 服务已开启");
                            } else {
                                setSilent(webSwitch, false);
                                toast("Web 服务启动失败");
                            }
                            refresh();
                        }
                    });
                }
            }, "web-start");
            t.start();
        } else {
            HttpFileServer.stopServer();
            prefs(false, ftpSwitch != null && ftpSwitch.isChecked());
            refresh();
        }
    }

    private void onToggleFtp(boolean on) {
        if (on) {
            if (needsStorage(ServerRoot.SVC_FTP)) {
                setSilent(ftpSwitch, false);
                prefs(webSwitch != null && webSwitch.isChecked(), false);
                askStorage();
                toast("需要存储权限，授权后请再次打开");
                return;
            }
            Thread t = new Thread(new Runnable() {
                public void run() {
                    final int port = FtpServer.startServer();
                    sMain.post(new Runnable() {
                        public void run() {
                            if (port > 0) {
                                prefs(webSwitch != null && webSwitch.isChecked(), true);
                                toast("FTP 服务已开启");
                            } else {
                                setSilent(ftpSwitch, false);
                                toast("FTP 服务启动失败");
                            }
                            refresh();
                        }
                    });
                }
            }, "ftp-start");
            t.start();
        } else {
            FtpServer.stopServer();
            prefs(webSwitch != null && webSwitch.isChecked(), false);
            refresh();
        }
    }

    private void toast(String s) {
        try {
            Toast.makeText(act, s, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }

    // --------------------------------------------------------------- tunnel

    private int engine() {
        return act.getSharedPreferences(PREFS, 0).getInt("tunnel_engine", ENGINE_BORE);
    }

    private void setEngine(int e) {
        act.getSharedPreferences(PREFS, 0).edit().putInt("tunnel_engine", e).apply();
    }

    private boolean tunnelAutoStart() {
        return act.getSharedPreferences(PREFS, 0).getBoolean("tunnel_on", false);
    }

    private void setTunnelAutoStart(boolean on) {
        act.getSharedPreferences(PREFS, 0).edit().putBoolean("tunnel_on", on).apply();
    }

    private boolean engineRunning(int e) {
        return e == ENGINE_BORE ? BoreTunnel.isRunning() : FrpClient.isRunning();
    }

    private boolean engineConnected(int e) {
        return e == ENGINE_BORE ? BoreTunnel.isConnected() : FrpClient.isConnected();
    }

    private String engineStatus(int e) {
        return e == ENGINE_BORE ? BoreTunnel.statusText() : FrpClient.statusText();
    }

    private String engineDetail(int e) {
        return e == ENGINE_BORE ? BoreTunnel.detailText() : FrpClient.detailText();
    }

    /** True when the engine reports a failed connection, not merely "not running". */
    private boolean engineFailing(int e) {
        if (e == ENGINE_BORE) {
            return BoreTunnel.isFailed();
        }
        String s = FrpClient.statusText();
        return s.contains("失败") || s.contains("无法连接");
    }

    private String tunnelUrl() {
        return engine() == ENGINE_BORE ? BoreTunnel.publicUrl() : FrpClient.publicUrl();
    }

    private void stopEngine(int e) {
        if (e == ENGINE_BORE) {
            BoreTunnel.stop();
            BoreTunnel.setAutoStart(act, false);
        } else {
            FrpClient.stop();
            FrpClient.setAutoStart(act, false);
        }
    }

    private void onToggleTunnel(final boolean on) {
        BoreTunnel.init(act);
        FrpClient.init(act);
        final int e = engine();
        if (on) {
            if (e == ENGINE_FRP && FrpClient.host().isEmpty()) {
                setSilent(tunSwitch, false);
                toast("请先配置 FRP 服务器");
                openTunnelConfig();
                return;
            }
            // Only one tunnel at a time.
            stopEngine(e == ENGINE_BORE ? ENGINE_FRP : ENGINE_BORE);
            setTunnelAutoStart(true);
            if (e == ENGINE_BORE) {
                if (!HttpFileServer.isRunning()) {
                    HttpFileServer.startServer();
                    act.getSharedPreferences(PREFS, 0).edit().putBoolean("web", true).apply();
                }
                BoreTunnel.setAutoStart(act, true);
            } else {
                FrpClient.setAutoStart(act, true);
            }
            Thread t = new Thread(new Runnable() {
                public void run() {
                    final boolean ok = e == ENGINE_BORE ? BoreTunnel.start(act) : FrpClient.start(act);
                    sMain.post(new Runnable() {
                        public void run() {
                            if (!ok) {
                                setSilent(tunSwitch, false);
                                setTunnelAutoStart(false);
                                String d = engineDetail(e);
                                tunToastShown = true;   // already reported here
                                toast(d.isEmpty() ? engineStatus(e) : d);
                            }
                            refreshTunnel();
                            refresh();
                        }
                    });
                }
            }, "tunnel-start");
            t.start();
        } else {
            stopEngine(e);
            setTunnelAutoStart(false);
        }
        refreshTunnel();
    }

    /** Single status line for the merged tunnel card. */
    private void refreshTunnel() {
        if (tunStatus == null) {
            return;
        }
        int e = engine();
        boolean running = engineRunning(e);
        boolean connected = engineConnected(e);
        // Between retries the process is gone but the user still wants it up.
        boolean active = running || (e == ENGINE_BORE ? BoreTunnel.isWanted() : FrpClient.isWanted());
        boolean failing = !connected && engineFailing(e);
        String text;
        int color;
        if (connected) {
            setSilent(tunSwitch, true);
            text = "已连接  ·  " + tunnelUrl();
            color = accent;
            if (tunCopy != null) {
                tunCopy.setVisibility(VISIBLE);
            }
        } else if (failing) {
            // Keep the switch on while the watcher keeps retrying every 3s.
            setSilent(tunSwitch, active);
            String d = engineDetail(e);
            text = "⚠ 连接失败" + (d.isEmpty() ? "" : "  ·  " + d);
            color = danger;
            if (tunCopy != null) {
                tunCopy.setVisibility(GONE);
            }
            if (!tunToastShown) {
                tunToastShown = true;
                toast(d.isEmpty() ? "内网穿透连接失败" : "内网穿透连接失败：" + d);
            }
        } else if (active) {
            setSilent(tunSwitch, true);
            String d = engineDetail(e);
            text = engineStatus(e) + (d.isEmpty() ? "" : "  ·  " + d);
            color = textDim;
            if (tunCopy != null) {
                tunCopy.setVisibility(GONE);
            }
        } else {
            setSilent(tunSwitch, false);
            if (e == ENGINE_BORE) {
                int keep = BoreTunnel.wantedPort();
                text = "免登录  ·  bore.pub  " + (keep > 0 ? "固定 " + keep : "随机端口");
            } else {
                text = "FRP  ·  " + (FrpClient.host().isEmpty() ? "需自备 frps 服务器" : FrpClient.host());
            }
            color = textDim;
            if (tunCopy != null) {
                tunCopy.setVisibility(GONE);
            }
        }
        if (!failing) {
            tunToastShown = false;
        }
        if (!text.equals(tunStatus.getText().toString())) {
            tunStatus.setText(text);
        }
        if (tunStatus.getCurrentTextColor() != color) {
            tunStatus.setTextColor(color);
        }
    }

    private void copyTunnelUrl() {
        if (!engineConnected(engine())) {
            toast("开启后这里会显示公网地址");
            return;
        }
        copyText(tunnelUrl());
    }

    private void showTunnelLog() {
        int e = engine();
        String log = e == ENGINE_BORE ? BoreTunnel.logText() : FrpClient.logText();
        if (log.isEmpty()) {
            log = engineStatus(e) + "\n" + engineDetail(e);
        }
        TextView t = new TextView(act);
        t.setText(log);
        t.setTextSize(11);
        t.setTextColor(textMain);
        t.setTypeface(Typeface.MONOSPACE);
        t.setPadding(dp(16), dp(12), dp(16), dp(12));
        ScrollView sv = new ScrollView(act);
        sv.addView(t, new ViewGroup.LayoutParams(-1, -2));
        new AlertDialog.Builder(act)
                .setTitle(e == ENGINE_BORE ? "隧道日志" : "frpc 日志")
                .setView(sv)
                .setPositiveButton("关闭", null)
                .show();
    }
    private TextView label(String s) {
        TextView t = new TextView(act);
        t.setText(s);
        t.setTextSize(12);
        t.setTextColor(textDim);
        t.setPadding(0, dp(10), 0, dp(2));
        return t;
    }

    private TextView chip(String s, boolean on) {
        TextView t = new TextView(act);
        t.setText(s);
        t.setTextSize(13);
        t.setGravity(Gravity.CENTER);
        t.setPadding(dp(12), dp(6), dp(12), dp(6));
        styleChip(t, on);
        return t;
    }

    private void styleChip(TextView t, boolean on) {
        if (on) {
            t.setBackground(UxTokens.solid(act, UxTokens.INK, UxTokens.RADIUS_PILL));
            t.setTextColor(UxTokens.ON_INK);
        } else {
            t.setBackground(UxTokens.outline(act, UxTokens.RADIUS_PILL));
            t.setTextColor(UxTokens.MUTED);
        }
        t.setElevation(on ? 0 : dp(1));
    }

    private EditText input(LinearLayout parent, String hint, String value, boolean number) {
        parent.addView(label(hint));
        EditText e = new EditText(act);
        e.setText(value);
        e.setTextSize(15);
        e.setTextColor(textMain);
        e.setHintTextColor(textDim);
        e.setSingleLine(true);
        e.setBackground(UxTokens.field(act));
        e.setPadding(dp(12), dp(9), dp(12), dp(9));
        if (number) {
            e.setInputType(InputType.TYPE_CLASS_NUMBER);
        } else {
            e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD);
        }
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = dp(2);
        lp.bottomMargin = dp(6);
        parent.addView(e, lp);
        return e;
    }

    private static int parseInt(String s, int fallback) {
        try {
            return Integer.parseInt(s.trim());
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    /** Dialog: pick the tunnel engine, then its parameters. */
    private void openTunnelConfig() {
        FrpClient.init(act);
        BoreTunnel.init(act);
        final int[] eng = {engine()};
        final int[] preset = {FrpClient.preset()};
        final int[] local = {FrpClient.localPort()};
        int keepPort = BoreTunnel.wantedPort();

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(VERTICAL);
        box.setPadding(dp(20), dp(2), dp(20), dp(2));

        box.addView(label("方式"));
        final String[] engNames = {"免登录（bore.pub）", "FRP 服务器"};
        final TextView[] engChips = new TextView[2];
        LinearLayout engRow = new LinearLayout(act);
        engRow.setOrientation(HORIZONTAL);
        for (int i = 0; i < 2; i++) {
            engChips[i] = chip(engNames[i], eng[0] == i);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(-2, -2);
            if (i > 0) {
                clp.setMargins(dp(8), 0, 0, 0);
            }
            engRow.addView(engChips[i], clp);
        }
        box.addView(engRow, lp(-2, -2, 0, 0, 0, dp(2)));

        // ---- no-login relay ----
        final LinearLayout boreBox = new LinearLayout(act);
        boreBox.setOrientation(VERTICAL);
        final EditText eKeep = input(boreBox, "固定公网端口（留空为随机）",
                keepPort > 0 ? String.valueOf(keepPort) : "", true);
        TextView boreHint = new TextView(act);
        boreHint.setText("转发本机 Web 服务 8090，不需要账号；留空则每次随机端口，填了会尽量复用，被别人占用时自动换随机。");
        boreHint.setTextSize(11);
        boreHint.setTextColor(textDim);
        boreHint.setPadding(0, dp(4), 0, dp(10));
        boreBox.addView(boreHint);
        box.addView(boreBox);

        // ---- own frps ----
        final LinearLayout frpBox = new LinearLayout(act);
        frpBox.setOrientation(VERTICAL);
        frpBox.addView(label("节点"));
        final TextView[] chips = new TextView[3];
        LinearLayout chipRow = new LinearLayout(act);
        chipRow.setOrientation(HORIZONTAL);
        for (int i = 0; i < 3; i++) {
            chips[i] = chip(FrpClient.PRESET_NAMES[i], preset[0] == i);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(-2, -2);
            if (i > 0) {
                clp.setMargins(dp(8), 0, 0, 0);
            }
            chipRow.addView(chips[i], clp);
        }
        frpBox.addView(chipRow, lp(-2, -2, 0, 0, 0, dp(6)));

        final EditText eHost = input(frpBox, "服务器地址", FrpClient.host(), false);
        final EditText ePort = input(frpBox, "服务端口", String.valueOf(FrpClient.port()), true);
        final EditText eToken = input(frpBox, "Token", FrpClient.token(), false);
        final EditText eUser = input(frpBox, "用户名（可留空）", FrpClient.user(), false);

        for (int i = 0; i < 3; i++) {
            final int idx = i;
            chips[i].setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    preset[0] = idx;
                    for (int k = 0; k < 3; k++) {
                        styleChip(chips[k], preset[0] == k);
                    }
                    if (idx != FrpClient.PRESET_CUSTOM) {
                        eHost.setText(FrpClient.PRESET_HOST[idx]);
                        ePort.setText("7000");
                        eToken.setText(FrpClient.PRESET_TOKEN[idx]);
                        eUser.setText("");
                    }
                }
            });
        }

        frpBox.addView(label("映射到"));
        final TextView[] locals = new TextView[2];
        final int[] localVals = {8090, 2121};
        LinearLayout localRow = new LinearLayout(act);
        localRow.setOrientation(HORIZONTAL);
        for (int i = 0; i < 2; i++) {
            final int idx = i;
            locals[i] = chip(i == 0 ? "Web 8090" : "FTP 2121", local[0] == localVals[i]);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(-2, -2);
            if (i > 0) {
                clp.setMargins(dp(8), 0, 0, 0);
            }
            locals[i].setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    local[0] = localVals[idx];
                    for (int k = 0; k < 2; k++) {
                        styleChip(locals[k], local[0] == localVals[k]);
                    }
                }
            });
            localRow.addView(locals[i], clp);
        }
        frpBox.addView(localRow, lp(-2, -2, 0, 0, 0, dp(4)));

        final EditText eRemote = input(frpBox, "公网端口", String.valueOf(FrpClient.remotePort()), true);

        TextView frpHint = new TextView(act);
        frpHint.setText("可用端口 " + FrpClient.PRESET_PORTS[preset[0]] + "，需要自己有 frps 或已注册的免费节点。");
        frpHint.setTextSize(11);
        frpHint.setTextColor(textDim);
        frpHint.setPadding(0, dp(4), 0, dp(10));
        frpBox.addView(frpHint);
        box.addView(frpBox);

        final Runnable applyVisibility = new Runnable() {
            public void run() {
                boreBox.setVisibility(eng[0] == ENGINE_BORE ? VISIBLE : GONE);
                frpBox.setVisibility(eng[0] == ENGINE_FRP ? VISIBLE : GONE);
            }
        };
        applyVisibility.run();

        for (int i = 0; i < 2; i++) {
            final int idx = i;
            engChips[i].setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    eng[0] = idx;
                    for (int k = 0; k < 2; k++) {
                        styleChip(engChips[k], eng[0] == k);
                    }
                    applyVisibility.run();
                }
            });
        }

        ScrollView sv = new ScrollView(act);
        sv.addView(box, new ViewGroup.LayoutParams(-1, -2));

        new AlertDialog.Builder(act)
                .setTitle("内网穿透")
                .setView(sv)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dlg, int which) {
                        setEngine(eng[0]);
                        if (eng[0] == ENGINE_BORE) {
                            BoreTunnel.setWantedPort(act, parseInt(eKeep.getText().toString(), 0));
                        } else {
                            FrpClient.save(act, preset[0],
                                    eHost.getText().toString(),
                                    parseInt(ePort.getText().toString(), 7000),
                                    eToken.getText().toString(),
                                    eUser.getText().toString(),
                                    local[0],
                                    parseInt(eRemote.getText().toString(), 0));
                        }
                        if (tunnelAutoStart()) {
                            Thread t = new Thread(new Runnable() {
                                public void run() {
                                    BoreTunnel.stop();
                                    FrpClient.stop();
                                    try {
                                        Thread.sleep(400);
                                    } catch (InterruptedException ignored) {
                                    }
                                    if (eng[0] == ENGINE_BORE) {
                                        BoreTunnel.start(act);
                                    } else {
                                        FrpClient.start(act);
                                    }
                                    sMain.post(new Runnable() {
                                        public void run() {
                                            refreshTunnel();
                                        }
                                    });
                                }
                            }, "tunnel-restart");
                            t.start();
                        } else {
                            refreshTunnel();
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }


    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        sMain.removeCallbacks(frpTicker);
        sMain.postDelayed(frpTicker, 800);
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        sMain.removeCallbacks(frpTicker);
    }

    /** Update status lines from current server state (must run on UI thread). */
    /**
     * Status label with the system's only chromatic accent: a 7dp warm dot for
     * "running", a hollow hairline ring for "stopped".
     */
    private void markLive(TextView tv, boolean live) {
        if (tv == null) {
            return;
        }
        tv.setTextColor(live ? UxTokens.INK : UxTokens.MUTED);
        GradientDrawable d = new GradientDrawable();
        d.setShape(GradientDrawable.OVAL);
        if (live) {
            d.setColor(UxTokens.DANGER);
        } else {
            d.setColor(Color.TRANSPARENT);
            d.setStroke(dp(1), UxTokens.BORDER);
        }
        d.setSize(dp(7), dp(7));
        tv.setCompoundDrawablesRelativeWithIntrinsicBounds(d, null, null, null);
        tv.setCompoundDrawablePadding(dp(7));
    }

    public void refresh() {
        if (webStatus == null || ftpStatus == null) {
            return;
        }
        if (HttpFileServer.isRunning()) {
            webStatus.setText("运行中  ·  http://" + HttpFileServer.localIp() + ":" + HttpFileServer.getPort());
            markLive(webStatus, true);
            setSilent(webSwitch, true);
            if (webCopy != null) {
                webCopy.setVisibility(VISIBLE);
            }
        } else {
            webStatus.setText("未运行");
            markLive(webStatus, false);
            setSilent(webSwitch, false);
            if (webCopy != null) {
                webCopy.setVisibility(GONE);
            }
        }
        if (FtpServer.isRunning()) {
            ftpStatus.setText("运行中  ·  ftp://" + HttpFileServer.localIp() + ":" + FtpServer.getPort());
            markLive(ftpStatus, true);
            setSilent(ftpSwitch, true);
            if (ftpCopy != null) {
                ftpCopy.setVisibility(VISIBLE);
            }
        } else {
            ftpStatus.setText("未运行");
            markLive(ftpStatus, false);
            setSilent(ftpSwitch, false);
            if (ftpCopy != null) {
                ftpCopy.setVisibility(GONE);
            }
        }
        refreshTunnel();
    }

    /** Create or reuse the panel and insert it above the bottom tab bar. */
    public static ServicePanelView attach(Activity a) {
        ViewGroup root = a.findViewById(id(a, "activity_termux_root_view"));
        if (root == null) {
            return null;
        }
        View found = root.findViewWithTag("svc_panel");
        if (found instanceof ServicePanelView) {
            ServicePanelView p = (ServicePanelView) found;
            p.applyTheme();
            return p;
        }
        ServicePanelView panel = new ServicePanelView(a);
        View bar = root.findViewById(id(a, "bottom_tab_bar"));
        int index = bar != null ? indexOfChildSafe(root, bar) : root.getChildCount();
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, 0, 1f);
        root.addView(panel, index, p);
        return panel;
    }

    private static int indexOfChildSafe(ViewGroup g, View v) {
        for (int i = 0; i < g.getChildCount(); i++) {
            if (g.getChildAt(i) == v) {
                return i;
            }
        }
        return g.getChildCount();
    }

    public static int id(Activity a, String name) {
        return a.getResources().getIdentifier(name, "id", a.getPackageName());
    }

    /** Show the services page (true) or the terminal (false). */
    public static void show(Activity a, boolean service) {
        try {
            ViewGroup root = a.findViewById(id(a, "activity_termux_root_view"));
            if (root == null) {
                return;
            }
            View rel = a.findViewById(id(a, "activity_termux_root_relative_layout"));
            View tabT = a.findViewById(id(a, "tab_terminal"));
            View tabS = a.findViewById(id(a, "tab_service"));
            if (service) {
                ServicePanelView panel = attach(a);
                if (panel != null) {
                    panel.setVisibility(VISIBLE);
                    panel.refresh();
                }
                if (rel != null) {
                    rel.setVisibility(GONE);
                }
                setTab(tabT, false);
                setTab(tabS, true);
            } else {
                View panel = root.findViewWithTag("svc_panel");
                if (panel != null) {
                    panel.setVisibility(GONE);
                }
                if (rel != null) {
                    rel.setVisibility(VISIBLE);
                }
                setTab(tabT, true);
                setTab(tabS, false);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void setTab(View v, boolean active) {
        if (v instanceof TextView) {
            ((TextView) v).setTextColor(active ? UxTokens.ON_INK : UxTokens.MUTED);
        }
    }

    /** Restore switches persisted from the previous session (off UI thread). */
    public static void restoreAsync(final Activity a) {
        Thread t = new Thread(new Runnable() {
            public void run() {
                try {
                    ServerRoot.init(a);
                    FrpClient.init(a);
                    BoreTunnel.init(a);
                    SharedPreferences p = a.getSharedPreferences(PREFS, 0);
                    boolean web = p.getBoolean("web", false);
                    boolean ftp = p.getBoolean("ftp", false);
                    int eng = p.getInt("tunnel_engine", ENGINE_BORE);
                    boolean tunnel = p.getBoolean("tunnel_on", false);
                    if (!web && !ftp && !tunnel) {
                        return;
                    }
                    boolean granted = a.checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE)
                            == PackageManager.PERMISSION_GRANTED;
                    boolean webOk = ServerRoot.mode(ServerRoot.SVC_WEB) != ServerRoot.MODE_STORAGE
                            || granted;
                    boolean ftpOk = ServerRoot.mode(ServerRoot.SVC_FTP) != ServerRoot.MODE_STORAGE
                            || granted;
                    if (web && webOk) {
                        HttpFileServer.startServer();
                    }
                    if (ftp && ftpOk) {
                        FtpServer.startServer();
                    }
                    if (tunnel) {
                        if (eng == ENGINE_FRP) {
                            if (!FrpClient.host().isEmpty()) {
                                FrpClient.start(a);
                            }
                        } else if (webOk) {
                            // The tunnel is useless without its local target.
                            if (!HttpFileServer.isRunning()) {
                                HttpFileServer.startServer();
                            }
                            BoreTunnel.start(a);
                        }
                    }
                } catch (Throwable ignored) {
                }
            }
        }, "svc-restore");
        t.start();
    }
}
