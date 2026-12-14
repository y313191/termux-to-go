package com.termux.app.ux;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.net.VpnService;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;

/**
 * Foreground VpnService backed by the OpenVPN 3 engine.
 *
 * <p>"CONNECTED" is only set on the engine's real CONNECTED event (after TLS handshake and TUN
 * establishment) - there is no synthetic connected state. Global traffic is redirected because
 * the engine requests redirect-gateway and we honour it in the TUN builder.
 */
public class UxVpnService extends VpnService {

    public static final String ACTION_CONNECT = "com.termux.app.ux.action.VPN_CONNECT";
    public static final String ACTION_DISCONNECT = "com.termux.app.ux.action.VPN_DISCONNECT";

    public static final String EXTRA_USERNAME = "com.termux.app.ux.extra.VPN_USERNAME";
    public static final String EXTRA_PASSWORD = "com.termux.app.ux.extra.VPN_PASSWORD";
    public static final String EXTRA_KEY_PASSWORD = "com.termux.app.ux.extra.VPN_KEY_PASSWORD";

    private static final String CHANNEL_ID = "ux_vpn_status";
    private static final int NOTIFICATION_ID = 4701;

    private final Handler main = new Handler(Looper.getMainLooper());
    private volatile UxOvpn3Client client;
    private volatile boolean stopping;
    private EngineThread engineThread;
    private TrafficThread trafficThread;
    private String currentProfile = "";
    /** Wall-clock start of the current session, 0 when none is running. */
    private long sessionStart;
    /** Guards against archiving the same session twice (stopTunnel then onDestroy). */
    private boolean sessionRecorded;

    @Override
    public void onCreate() {
        super.onCreate();
        createChannel();
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        String action = intent == null ? null : intent.getAction();
        if (ACTION_DISCONNECT.equals(action)) {
            stopTunnel("已断开");
            return START_NOT_STICKY;
        }
        startTunnel(intent);
        return START_NOT_STICKY;
    }

    public VpnService.Builder newTunBuilder() {
        return new Builder();
    }

    public boolean isStopping() {
        return stopping;
    }

    private void createChannel() {
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        if (nm == null) {
            return;
        }
        try {
            NotificationChannel ch = new NotificationChannel(
                    CHANNEL_ID, "VPN 状态", NotificationManager.IMPORTANCE_LOW);
            ch.setDescription("OpenVPN 隧道状态常驻通知");
            ch.setShowBadge(false);
            nm.createNotificationChannel(ch);
        } catch (Throwable ignored) {
        }
    }

    private void startTunnel(Intent intent) {
        if (client != null) {
            UxVpnState.log(this, "连接被忽略：会话已存在");
            return;
        }
        stopping = false;
        try {
            startForegroundCompat(buildNotification("准备中…", "正在启动 OpenVPN 3", true));
        } catch (Throwable t) {
            UxVpnState.set(this, UxVpnState.ERROR,
                    "无法启动前台服务: " + t.getClass().getSimpleName(), currentProfile);
            stopSelf();
            return;
        }

        UxVpnProfileStore.Profile profile = UxVpnProfileStore.find(this,
                UxVpnProfileStore.active(this));
        if (profile == null) {
            engineFailure("没有可用配置，请先从「更多」导入 .ovpn。");
            return;
        }
        currentProfile = profile.name;
        sessionStart = System.currentTimeMillis();
        sessionRecorded = false;
        String user = intent == null ? null : intent.getStringExtra(EXTRA_USERNAME);
        String pass = intent == null ? null : intent.getStringExtra(EXTRA_PASSWORD);
        String key = intent == null ? null : intent.getStringExtra(EXTRA_KEY_PASSWORD);

        UxVpnState.clearLogs(this);
        UxVpnState.set(this, UxVpnState.CONNECTING, "正在初始化 OpenVPN 3…", currentProfile);
        UxVpnState.log(this, "=== 连接 " + currentProfile + " ===");
        engineThread = new EngineThread(profile, user, pass, key);
        engineThread.start();
    }

    private final class EngineThread extends Thread {
        private final UxVpnProfileStore.Profile profile;
        private final String user;
        private final String pass;
        private final String key;

        EngineThread(UxVpnProfileStore.Profile profile, String user, String pass, String key) {
            super("ux-ovpn3-engine");
            this.profile = profile;
            this.user = user;
            this.pass = pass;
            this.key = key;
        }

        @Override
        public void run() {
            UxOvpn3Client c = null;
            try {
                c = new UxOvpn3Client(UxVpnService.this, profile.name, profile.config,
                        user, pass, key);
                client = c;
                if (!c.prepare()) {
                    if (!stopping) {
                        engineFailure(c.getPrepareError());
                    }
                    return;
                }
                if (stopping) {
                    return;
                }
                c.runSession();
            } catch (Throwable t) {
                if (!stopping) {
                    engineFailure("OpenVPN 3 启动失败: " + t.getClass().getSimpleName()
                            + (t.getMessage() == null ? "" : ": " + t.getMessage()));
                }
            } finally {
                if (client == c) {
                    client = null;
                }
            }
        }
    }

    private final class TrafficThread extends Thread {
        TrafficThread() {
            super("ux-ovpn3-traffic");
        }

        @Override
        public void run() {
            while (!stopping) {
                UxOvpn3Client c = client;
                if (c == null) {
                    break;
                }
                c.pollTraffic();
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException e) {
                    break;
                }
            }
        }
    }

    /* --------------------------- callbacks from engine --------------------------- */

    public void engineConnected() {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (stopping) {
                    return;
                }
                UxVpnState.set(UxVpnService.this, UxVpnState.ON, "隧道已连接", currentProfile);
                updateNotification("已连接", currentProfile + " · 全局流量已走隧道");
                if (trafficThread == null || !trafficThread.isAlive()) {
                    trafficThread = new TrafficThread();
                    trafficThread.start();
                }
            }
        });
    }

    public void engineStage(String name, String info) {
        final String stage = name == null ? "" : name;
        final String detail = info == null ? "" : info;
        main.post(new Runnable() {
            @Override
            public void run() {
                if (stopping) {
                    return;
                }
                if (UxVpnState.ON.equals(UxVpnState.state(UxVpnService.this))) {
                    return;
                }
                String message = stageText(stage) + (detail.isEmpty() ? "" : " · " + detail);
                UxVpnState.set(UxVpnService.this, UxVpnState.CONNECTING, message, currentProfile);
                updateNotification("连接中…", stageText(stage));
            }
        });
    }

    public void engineHint(String line) {
        final String text = line == null ? "" : line.trim();
        main.post(new Runnable() {
            @Override
            public void run() {
                if (stopping || UxVpnState.ON.equals(UxVpnState.state(UxVpnService.this))
                        || text.isEmpty()) {
                    return;
                }
                UxVpnState.set(UxVpnService.this, UxVpnState.CONNECTING,
                        text.length() > 220 ? text.substring(0, 220) + "…" : text, currentProfile);
            }
        });
    }

    public void engineTraffic(final long in, final long out) {
        try {
            UxVpnState.setTraffic(this, in, out, 0L);
        } catch (Throwable ignored) {
        }
    }

    public void engineFailure(final String message) {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (stopping) {
                    return;
                }
                stopping = true;
                recordSession();
                UxVpnState.log(UxVpnService.this, "FAILURE: " + message);
                UxVpnState.set(UxVpnService.this, UxVpnState.ERROR, message, currentProfile);
                stopClient();
                try {
                    stopForeground(STOP_FOREGROUND_REMOVE);
                    NotificationManager nm =
                            (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
                    if (nm != null) {
                        nm.notify(NOTIFICATION_ID, buildNotification("连接失败", message, false));
                    }
                } catch (Throwable ignored) {
                }
                stopSelf();
            }
        });
    }

    public void engineFinished() {
        main.post(new Runnable() {
            @Override
            public void run() {
                if (stopping) {
                    return;
                }
                stopping = true;
                recordSession();
                UxVpnState.set(UxVpnService.this, UxVpnState.OFF,
                        "会话已由引擎关闭", currentProfile);
                try {
                    stopForeground(STOP_FOREGROUND_REMOVE);
                } catch (Throwable ignored) {
                }
                stopSelf();
            }
        });
    }

    /**
     * Archive the finished session into {@link UxVpnHistory} and zero the live counters, so a
     * paused/disconnected page never keeps showing the previous session's numbers.
     */
    private void recordSession() {
        if (sessionRecorded) {
            return;
        }
        sessionRecorded = true;
        long in = UxVpnState.bytesIn(this);
        long out = UxVpnState.bytesOut(this);
        // The process may have been recreated (MIUI reclaims it aggressively), leaving these
        // fields empty while the traffic counters survive in prefs. Fall back to the persisted
        // profile/time so the history row still has a name and a sane duration.
        String profile = currentProfile == null || currentProfile.isEmpty()
                ? UxVpnState.profile(this) : currentProfile;
        long start = sessionStart;
        if (start <= 0) {
            start = UxVpnState.time(this);
        }
        if (start <= 0) {
            start = System.currentTimeMillis();
        }
        UxVpnHistory.record(this, profile, start, System.currentTimeMillis(), in, out);
        UxVpnState.setTraffic(this, 0L, 0L, 0L);
        sessionStart = 0;
    }

    private void stopClient() {
        UxOvpn3Client c = client;
        if (c != null) {
            try {
                c.stop();
            } catch (Throwable ignored) {
            }
        }
    }

    private void stopTunnel(String message) {
        stopping = true;
        stopClient();
        recordSession();
        UxVpnState.set(this, UxVpnState.OFF, message, currentProfile);
        UxVpnState.log(this, "Stop: " + message);
        if (trafficThread != null) {
            trafficThread.interrupt();
            trafficThread = null;
        }
        try {
            stopForeground(STOP_FOREGROUND_REMOVE);
        } catch (Throwable ignored) {
        }
        stopSelf();
    }

    @Override
    public void onRevoke() {
        stopTunnel("VPN 已被系统或其他 VPN 应用断开");
        super.onRevoke();
    }

    @Override
    public void onDestroy() {
        stopping = true;
        stopClient();
        recordSession();
        if (trafficThread != null) {
            trafficThread.interrupt();
            trafficThread = null;
        }
        String state = UxVpnState.state(this);
        if (UxVpnState.ON.equals(state) || UxVpnState.CONNECTING.equals(state)) {
            UxVpnState.set(this, UxVpnState.OFF, "VPN 服务已停止", currentProfile);
        }
        super.onDestroy();
    }

    private String stageText(String name) {
        if ("RESOLVE".equals(name)) {
            return "解析服务器地址";
        }
        if ("TCP_CONNECT".equals(name)) {
            return "建立 TCP 连接";
        }
        if ("UDP_CONNECT".equals(name)) {
            return "建立 UDP 连接";
        }
        if ("TLS_CONNECT".equals(name)) {
            return "TLS 握手";
        }
        if ("AUTH".equals(name)) {
            return "身份验证";
        }
        if ("GET_CONFIG".equals(name) || "PUSH_REQUEST".equals(name)) {
            return "获取服务端配置";
        }
        if ("RECONNECTING".equals(name)) {
            return "重新连接";
        }
        if ("CONNECTION_TIMEOUT".equals(name)) {
            return "连接超时";
        }
        if ("DISCONNECTED".equals(name)) {
            return "连接已关闭";
        }
        return name.isEmpty() ? "连接中" : name;
    }

    /* ------------------------------ notification ------------------------------ */

    private void updateNotification(String title, String text) {
        try {
            NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
            if (nm != null) {
                nm.notify(NOTIFICATION_ID, buildNotification(title, text, true));
            }
        } catch (Throwable ignored) {
        }
    }

    private Notification buildNotification(String title, String text, boolean ongoing) {
        Intent open = new Intent(this, UxShellActivity.class);
        open.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        PendingIntent content = PendingIntent.getActivity(this, 0, open,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

        Intent stop = new Intent(this, UxVpnService.class).setAction(ACTION_DISCONNECT);
        PendingIntent stopPi = PendingIntent.getService(this, 1, stop,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

        int small = getResources().getIdentifier("ux_ic_vpn_notify", "drawable", getPackageName());
        if (small == 0) {
            small = android.R.drawable.ic_dialog_info;
        }
        Notification.Builder b = new Notification.Builder(this, CHANNEL_ID)
                .setSmallIcon(small)
                .setContentTitle("OpenVPN · " + title)
                .setContentText(text)
                .setStyle(new Notification.BigTextStyle().bigText(text))
                .setContentIntent(content)
                .setOngoing(ongoing)
                .setOnlyAlertOnce(true)
                .setCategory(Notification.CATEGORY_SERVICE);
        if (ongoing) {
            b.addAction(new Notification.Action.Builder(android.R.drawable.ic_menu_close_clear_cancel,
                    "断开", stopPi).build());
        }
        return b.build();
    }

    private void startForegroundCompat(Notification n) {
        if (Build.VERSION.SDK_INT >= 34) {
            startForeground(NOTIFICATION_ID, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
        } else {
            startForeground(NOTIFICATION_ID, n);
        }
    }
}
