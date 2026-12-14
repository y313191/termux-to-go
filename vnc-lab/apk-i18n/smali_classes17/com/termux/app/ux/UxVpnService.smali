.class public Lcom/termux/app/ux/UxVpnService;
.super Landroid/net/VpnService;
.source "UxVpnService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxVpnService$TrafficThread;,
        Lcom/termux/app/ux/UxVpnService$EngineThread;
    }
.end annotation


# static fields
.field public static final ACTION_CONNECT:Ljava/lang/String; = "com.termux.app.ux.action.VPN_CONNECT"

.field public static final ACTION_DISCONNECT:Ljava/lang/String; = "com.termux.app.ux.action.VPN_DISCONNECT"

.field private static final CHANNEL_ID:Ljava/lang/String; = "ux_vpn_status"

.field public static final EXTRA_KEY_PASSWORD:Ljava/lang/String; = "com.termux.app.ux.extra.VPN_KEY_PASSWORD"

.field public static final EXTRA_PASSWORD:Ljava/lang/String; = "com.termux.app.ux.extra.VPN_PASSWORD"

.field public static final EXTRA_USERNAME:Ljava/lang/String; = "com.termux.app.ux.extra.VPN_USERNAME"

.field private static final NOTIFICATION_ID:I = 0x125d


# instance fields
.field private volatile client:Lcom/termux/app/ux/UxOvpn3Client;

.field private currentProfile:Ljava/lang/String;

.field private engineThread:Lcom/termux/app/ux/UxVpnService$EngineThread;

.field private final main:Landroid/os/Handler;

.field private volatile stopping:Z

.field private trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Landroid/net/VpnService;-><init>()V

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    .line 38
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxOvpn3Client;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnService;->client:Lcom/termux/app/ux/UxOvpn3Client;

    return-object p0
.end method

.method static synthetic access$002(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxOvpn3Client;)Lcom/termux/app/ux/UxOvpn3Client;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService;->client:Lcom/termux/app/ux/UxOvpn3Client;

    return-object p1
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxVpnService;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    return p0
.end method

.method static synthetic access$102(Lcom/termux/app/ux/UxVpnService;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    return p1
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxVpnService;)Ljava/lang/String;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxVpnService;->updateNotification(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxVpnService;)Lcom/termux/app/ux/UxVpnService$TrafficThread;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    return-object p0
.end method

.method static synthetic access$402(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxVpnService$TrafficThread;)Lcom/termux/app/ux/UxVpnService$TrafficThread;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    return-object p1
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnService;->stageText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxVpnService;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->stopClient()V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxVpnService;->buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;
    .locals 7

    .line 374
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 375
    const/high16 v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 376
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 379
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 380
    const/4 v3, 0x1

    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 383
    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v4, "drawable"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ux_ic_vpn_notify"

    invoke-virtual {v2, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 384
    if-nez v2, :cond_0

    .line 385
    const v2, 0x108009b

    .line 387
    :cond_0
    new-instance v4, Landroid/app/Notification$Builder;

    const-string v5, "ux_vpn_status"

    invoke-direct {v4, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 388
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OpenVPN \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 389
    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 390
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 391
    invoke-virtual {v2, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 392
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 393
    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 394
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 395
    const-string p2, "service"

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 396
    if-eqz p3, :cond_1

    .line 397
    new-instance p2, Landroid/app/Notification$Action$Builder;

    const p3, 0x1080038

    const-string v0, "\u65ad\u5f00"

    invoke-direct {p2, p3, v0, v1}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 398
    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p2

    .line 397
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 400
    :cond_1
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private createChannel()V
    .locals 5

    .line 66
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxVpnService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 67
    if-nez v0, :cond_0

    .line 68
    return-void

    .line 71
    :cond_0
    :try_start_0
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "ux_vpn_status"

    const-string v3, "VPN \u72b6\u6001"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 73
    const-string v2, "OpenVPN \u96a7\u9053\u72b6\u6001\u5e38\u9a7b\u901a\u77e5"

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 74
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 75
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    goto :goto_0

    .line 76
    :catchall_0
    move-exception v0

    .line 78
    :goto_0
    return-void
.end method

.method private stageText(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 331
    const-string v0, "RESOLVE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 332
    const-string p1, "\u89e3\u6790\u670d\u52a1\u5668\u5730\u5740"

    return-object p1

    .line 334
    :cond_0
    const-string v0, "TCP_CONNECT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 335
    const-string p1, "\u5efa\u7acb TCP \u8fde\u63a5"

    return-object p1

    .line 337
    :cond_1
    const-string v0, "UDP_CONNECT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 338
    const-string p1, "\u5efa\u7acb UDP \u8fde\u63a5"

    return-object p1

    .line 340
    :cond_2
    const-string v0, "TLS_CONNECT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 341
    const-string p1, "TLS \u63e1\u624b"

    return-object p1

    .line 343
    :cond_3
    const-string v0, "AUTH"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 344
    const-string p1, "\u8eab\u4efd\u9a8c\u8bc1"

    return-object p1

    .line 346
    :cond_4
    const-string v0, "GET_CONFIG"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "PUSH_REQUEST"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 349
    :cond_5
    const-string v0, "RECONNECTING"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 350
    const-string p1, "\u91cd\u65b0\u8fde\u63a5"

    return-object p1

    .line 352
    :cond_6
    const-string v0, "CONNECTION_TIMEOUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 353
    const-string p1, "\u8fde\u63a5\u8d85\u65f6"

    return-object p1

    .line 355
    :cond_7
    const-string v0, "DISCONNECTED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 356
    const-string p1, "\u8fde\u63a5\u5df2\u5173\u95ed"

    return-object p1

    .line 358
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, "\u8fde\u63a5\u4e2d"

    :cond_9
    return-object p1

    .line 347
    :cond_a
    :goto_0
    const-string p1, "\u83b7\u53d6\u670d\u52a1\u7aef\u914d\u7f6e"

    return-object p1
.end method

.method private startForegroundCompat(Landroid/app/Notification;)V
    .locals 3

    .line 404
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/16 v2, 0x125d

    if-lt v0, v1, :cond_0

    .line 405
    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p0, v2, p1, v0}, Lcom/termux/app/ux/UxVpnService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 407
    :cond_0
    invoke-virtual {p0, v2, p1}, Lcom/termux/app/ux/UxVpnService;->startForeground(ILandroid/app/Notification;)V

    .line 409
    :goto_0
    return-void
.end method

.method private startTunnel(Landroid/content/Intent;)V
    .locals 7

    .line 81
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->client:Lcom/termux/app/ux/UxOvpn3Client;

    if-eqz v0, :cond_0

    .line 82
    const-string p1, "\u8fde\u63a5\u88ab\u5ffd\u7565\uff1a\u4f1a\u8bdd\u5df2\u5b58\u5728"

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxVpnState;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 83
    return-void

    .line 85
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    .line 87
    :try_start_0
    const-string v0, "\u51c6\u5907\u4e2d\u2026"

    const-string v1, "\u6b63\u5728\u542f\u52a8 OpenVPN 3"

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/termux/app/ux/UxVpnService;->buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnService;->startForegroundCompat(Landroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    nop

    .line 95
    nop

    .line 96
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object v3

    .line 97
    if-nez v3, :cond_1

    .line 98
    const-string p1, "\u6ca1\u6709\u53ef\u7528\u914d\u7f6e\uff0c\u8bf7\u5148\u4ece\u300c\u66f4\u591a\u300d\u5bfc\u5165 .ovpn\u3002"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    .line 99
    return-void

    .line 101
    :cond_1
    iget-object v0, v3, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    .line 102
    const/4 v0, 0x0

    if-nez p1, :cond_2

    move-object v4, v0

    goto :goto_0

    :cond_2
    const-string v1, "com.termux.app.ux.extra.VPN_USERNAME"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    .line 103
    :goto_0
    if-nez p1, :cond_3

    move-object v5, v0

    goto :goto_1

    :cond_3
    const-string v1, "com.termux.app.ux.extra.VPN_PASSWORD"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    .line 104
    :goto_1
    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    const-string v0, "com.termux.app.ux.extra.VPN_KEY_PASSWORD"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object v6, v0

    .line 106
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->clearLogs(Landroid/content/Context;)V

    .line 107
    const-string p1, "\u6b63\u5728\u521d\u59cb\u5316 OpenVPN 3\u2026"

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    const-string v1, "connecting"

    invoke-static {p0, v1, p1, v0}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "=== \u8fde\u63a5 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ==="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxVpnState;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 109
    new-instance v1, Lcom/termux/app/ux/UxVpnService$EngineThread;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxVpnService$EngineThread;-><init>(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, v2, Lcom/termux/app/ux/UxVpnService;->engineThread:Lcom/termux/app/ux/UxVpnService$EngineThread;

    .line 110
    iget-object p1, v2, Lcom/termux/app/ux/UxVpnService;->engineThread:Lcom/termux/app/ux/UxVpnService$EngineThread;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVpnService$EngineThread;->start()V

    .line 111
    return-void

    .line 88
    :catchall_0
    move-exception v0

    move-object v2, p0

    move-object p1, v0

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u65e0\u6cd5\u542f\u52a8\u524d\u53f0\u670d\u52a1: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 90
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, v2, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    .line 89
    const-string v1, "error"

    invoke-static {p0, v1, p1, v0}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->stopSelf()V

    .line 92
    return-void
.end method

.method private stopClient()V
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->client:Lcom/termux/app/ux/UxOvpn3Client;

    .line 285
    if-eqz v0, :cond_0

    .line 287
    :try_start_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpn3Client;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 289
    goto :goto_0

    .line 288
    :catchall_0
    move-exception v0

    .line 291
    :cond_0
    :goto_0
    return-void
.end method

.method private stopTunnel(Ljava/lang/String;)V
    .locals 3

    .line 294
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    .line 295
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->stopClient()V

    .line 296
    const-string v1, "off"

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    invoke-static {p0, v1, p1, v2}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stop: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxVpnState;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 298
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    if-eqz p1, :cond_0

    .line 299
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVpnService$TrafficThread;->interrupt()V

    .line 300
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    .line 303
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxVpnService;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    goto :goto_0

    .line 304
    :catchall_0
    move-exception p1

    .line 306
    :goto_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->stopSelf()V

    .line 307
    return-void
.end method

.method private updateNotification(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 365
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxVpnService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 366
    if-eqz v0, :cond_0

    .line 367
    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, v1}, Lcom/termux/app/ux/UxVpnService;->buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x125d

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 370
    :cond_0
    goto :goto_0

    .line 369
    :catchall_0
    move-exception p1

    .line 371
    :goto_0
    return-void
.end method


# virtual methods
.method public engineConnected()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVpnService$1;-><init>(Lcom/termux/app/ux/UxVpnService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 196
    return-void
.end method

.method public engineFailure(Ljava/lang/String;)V
    .locals 2

    .line 240
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$4;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxVpnService$4;-><init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 262
    return-void
.end method

.method public engineFinished()V
    .locals 2

    .line 265
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVpnService$5;-><init>(Lcom/termux/app/ux/UxVpnService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 281
    return-void
.end method

.method public engineHint(Ljava/lang/String;)V
    .locals 2

    .line 218
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 219
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$3;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxVpnService$3;-><init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 230
    return-void
.end method

.method public engineStage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 199
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    .line 200
    :cond_0
    if-nez p2, :cond_1

    move-object p2, v0

    .line 201
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxVpnService$2;-><init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 215
    return-void
.end method

.method public engineTraffic(JJ)V
    .locals 8

    .line 234
    const-wide/16 v6, 0x0

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    :try_start_0
    invoke-static/range {v1 .. v7}, Lcom/termux/app/ux/UxVpnState;->setTraffic(Landroid/content/Context;JJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 236
    goto :goto_0

    .line 235
    :catchall_0
    move-exception v0

    .line 237
    :goto_0
    return-void
.end method

.method public isStopping()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    return v0
.end method

.method public newTunBuilder()Landroid/net/VpnService$Builder;
    .locals 1

    .line 58
    new-instance v0, Landroid/net/VpnService$Builder;

    invoke-direct {v0, p0}, Landroid/net/VpnService$Builder;-><init>(Landroid/net/VpnService;)V

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    .line 42
    invoke-super {p0}, Landroid/net/VpnService;->onCreate()V

    .line 43
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->createChannel()V

    .line 44
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 317
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    .line 318
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->stopClient()V

    .line 319
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService$TrafficThread;->interrupt()V

    .line 321
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    .line 323
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 324
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 325
    :cond_1
    const-string v0, "VPN \u670d\u52a1\u5df2\u505c\u6b62"

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    const-string v2, "off"

    invoke-static {p0, v2, v0, v1}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    :cond_2
    invoke-super {p0}, Landroid/net/VpnService;->onDestroy()V

    .line 328
    return-void
.end method

.method public onRevoke()V
    .locals 1

    .line 311
    const-string v0, "VPN \u5df2\u88ab\u7cfb\u7edf\u6216\u5176\u4ed6 VPN \u5e94\u7528\u65ad\u5f00"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnService;->stopTunnel(Ljava/lang/String;)V

    .line 312
    invoke-super {p0}, Landroid/net/VpnService;->onRevoke()V

    .line 313
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 48
    if-nez p1, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 49
    :goto_0
    const-string p3, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x2

    if-eqz p2, :cond_1

    .line 50
    const-string p1, "\u5df2\u624b\u52a8\u65ad\u5f00"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnService;->stopTunnel(Ljava/lang/String;)V

    .line 51
    return p3

    .line 53
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnService;->startTunnel(Landroid/content/Intent;)V

    .line 54
    return p3
.end method
