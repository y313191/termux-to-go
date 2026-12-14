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

.field private sessionRecorded:Z

.field private sessionStart:J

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
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->recordSession()V

    return-void
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxVpnService;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->stopClient()V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Lcom/termux/app/ux/UxVpnService;->buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;
    .locals 7

    .line 412
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 413
    const/high16 v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 414
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 417
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/termux/app/ux/UxVpnService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 418
    const/4 v3, 0x1

    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 421
    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v4, "drawable"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ux_ic_vpn_notify"

    invoke-virtual {v2, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 422
    if-nez v2, :cond_0

    .line 423
    const v2, 0x108009b

    .line 425
    :cond_0
    new-instance v4, Landroid/app/Notification$Builder;

    const-string v5, "ux_vpn_status"

    invoke-direct {v4, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 426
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

    .line 427
    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 428
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 429
    invoke-virtual {v2, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 430
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 431
    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 432
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 433
    const-string p2, "service"

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 434
    if-eqz p3, :cond_1

    .line 435
    new-instance p2, Landroid/app/Notification$Action$Builder;

    const p3, 0x1080038

    const-string v0, "\u65ad\u5f00"

    invoke-direct {p2, p3, v0, v1}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 436
    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p2

    .line 435
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 438
    :cond_1
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private createChannel()V
    .locals 5

    .line 70
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxVpnService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 71
    if-nez v0, :cond_0

    .line 72
    return-void

    .line 75
    :cond_0
    :try_start_0
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "ux_vpn_status"

    const-string v3, "VPN \u72b6\u6001"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 77
    const-string v2, "OpenVPN \u96a7\u9053\u72b6\u6001\u5e38\u9a7b\u901a\u77e5"

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 78
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 79
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    goto :goto_0

    .line 80
    :catchall_0
    move-exception v0

    .line 82
    :goto_0
    return-void
.end method

.method private recordSession()V
    .locals 12

    .line 296
    iget-boolean v1, p0, Lcom/termux/app/ux/UxVpnService;->sessionRecorded:Z

    if-eqz v1, :cond_0

    .line 297
    return-void

    .line 299
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/termux/app/ux/UxVpnService;->sessionRecorded:Z

    .line 300
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->bytesIn(Landroid/content/Context;)J

    move-result-wide v6

    .line 301
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->bytesOut(Landroid/content/Context;)J

    move-result-wide v8

    .line 305
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 306
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 307
    :goto_1
    iget-wide v2, p0, Lcom/termux/app/ux/UxVpnService;->sessionStart:J

    .line 308
    const-wide/16 v10, 0x0

    cmp-long v4, v2, v10

    if-gtz v4, :cond_3

    .line 309
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->time(Landroid/content/Context;)J

    move-result-wide v2

    .line 311
    :cond_3
    cmp-long v4, v2, v10

    if-gtz v4, :cond_4

    .line 312
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 314
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object v0, p0

    invoke-static/range {v0 .. v9}, Lcom/termux/app/ux/UxVpnHistory;->record(Landroid/content/Context;Ljava/lang/String;JJJJ)V

    .line 315
    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v1, 0x0

    invoke-static/range {v0 .. v6}, Lcom/termux/app/ux/UxVpnState;->setTraffic(Landroid/content/Context;JJJ)V

    .line 316
    iput-wide v10, p0, Lcom/termux/app/ux/UxVpnService;->sessionStart:J

    .line 317
    return-void
.end method

.method private stageText(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 369
    const-string v0, "RESOLVE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 370
    const-string p1, "\u89e3\u6790\u670d\u52a1\u5668\u5730\u5740"

    return-object p1

    .line 372
    :cond_0
    const-string v0, "TCP_CONNECT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 373
    const-string p1, "\u5efa\u7acb TCP \u8fde\u63a5"

    return-object p1

    .line 375
    :cond_1
    const-string v0, "UDP_CONNECT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 376
    const-string p1, "\u5efa\u7acb UDP \u8fde\u63a5"

    return-object p1

    .line 378
    :cond_2
    const-string v0, "TLS_CONNECT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 379
    const-string p1, "TLS \u63e1\u624b"

    return-object p1

    .line 381
    :cond_3
    const-string v0, "AUTH"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 382
    const-string p1, "\u8eab\u4efd\u9a8c\u8bc1"

    return-object p1

    .line 384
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

    .line 387
    :cond_5
    const-string v0, "RECONNECTING"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 388
    const-string p1, "\u91cd\u65b0\u8fde\u63a5"

    return-object p1

    .line 390
    :cond_6
    const-string v0, "CONNECTION_TIMEOUT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 391
    const-string p1, "\u8fde\u63a5\u8d85\u65f6"

    return-object p1

    .line 393
    :cond_7
    const-string v0, "DISCONNECTED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 394
    const-string p1, "\u8fde\u63a5\u5df2\u5173\u95ed"

    return-object p1

    .line 396
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, "\u8fde\u63a5\u4e2d"

    :cond_9
    return-object p1

    .line 385
    :cond_a
    :goto_0
    const-string p1, "\u83b7\u53d6\u670d\u52a1\u7aef\u914d\u7f6e"

    return-object p1
.end method

.method private startForegroundCompat(Landroid/app/Notification;)V
    .locals 3

    .line 442
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/16 v2, 0x125d

    if-lt v0, v1, :cond_0

    .line 443
    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p0, v2, p1, v0}, Lcom/termux/app/ux/UxVpnService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 445
    :cond_0
    invoke-virtual {p0, v2, p1}, Lcom/termux/app/ux/UxVpnService;->startForeground(ILandroid/app/Notification;)V

    .line 447
    :goto_0
    return-void
.end method

.method private startTunnel(Landroid/content/Intent;)V
    .locals 8

    .line 85
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->client:Lcom/termux/app/ux/UxOvpn3Client;

    if-eqz v0, :cond_0

    .line 86
    const-string p1, "\u8fde\u63a5\u88ab\u5ffd\u7565\uff1a\u4f1a\u8bdd\u5df2\u5b58\u5728"

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxVpnState;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 87
    return-void

    .line 89
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    .line 91
    :try_start_0
    const-string v1, "\u51c6\u5907\u4e2d\u2026"

    const-string v2, "\u6b63\u5728\u542f\u52a8 OpenVPN 3"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lcom/termux/app/ux/UxVpnService;->buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxVpnService;->startForegroundCompat(Landroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    nop

    .line 99
    nop

    .line 100
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnProfileStore;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-static {p0, v1}, Lcom/termux/app/ux/UxVpnProfileStore;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/termux/app/ux/UxVpnProfileStore$Profile;

    move-result-object v4

    .line 101
    if-nez v4, :cond_1

    .line 102
    const-string p1, "\u6ca1\u6709\u53ef\u7528\u914d\u7f6e\uff0c\u8bf7\u5148\u4ece\u300c\u66f4\u591a\u300d\u5bfc\u5165 .ovpn\u3002"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxVpnService;->engineFailure(Ljava/lang/String;)V

    .line 103
    return-void

    .line 105
    :cond_1
    iget-object v1, v4, Lcom/termux/app/ux/UxVpnProfileStore$Profile;->name:Ljava/lang/String;

    iput-object v1, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/termux/app/ux/UxVpnService;->sessionStart:J

    .line 107
    iput-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->sessionRecorded:Z

    .line 108
    const/4 v0, 0x0

    if-nez p1, :cond_2

    move-object v5, v0

    goto :goto_0

    :cond_2
    const-string v1, "com.termux.app.ux.extra.VPN_USERNAME"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    .line 109
    :goto_0
    if-nez p1, :cond_3

    move-object v6, v0

    goto :goto_1

    :cond_3
    const-string v1, "com.termux.app.ux.extra.VPN_PASSWORD"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    .line 110
    :goto_1
    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    const-string v0, "com.termux.app.ux.extra.VPN_KEY_PASSWORD"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object v7, v0

    .line 112
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->clearLogs(Landroid/content/Context;)V

    .line 113
    const-string p1, "\u6b63\u5728\u521d\u59cb\u5316 OpenVPN 3\u2026"

    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    const-string v1, "connecting"

    invoke-static {p0, v1, p1, v0}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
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

    .line 115
    new-instance v2, Lcom/termux/app/ux/UxVpnService$EngineThread;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/termux/app/ux/UxVpnService$EngineThread;-><init>(Lcom/termux/app/ux/UxVpnService;Lcom/termux/app/ux/UxVpnProfileStore$Profile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v3, Lcom/termux/app/ux/UxVpnService;->engineThread:Lcom/termux/app/ux/UxVpnService$EngineThread;

    .line 116
    iget-object p1, v3, Lcom/termux/app/ux/UxVpnService;->engineThread:Lcom/termux/app/ux/UxVpnService$EngineThread;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVpnService$EngineThread;->start()V

    .line 117
    return-void

    .line 92
    :catchall_0
    move-exception v0

    move-object v3, p0

    move-object p1, v0

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u65e0\u6cd5\u542f\u52a8\u524d\u53f0\u670d\u52a1: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 94
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, v3, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    .line 93
    const-string v1, "error"

    invoke-static {p0, v1, p1, v0}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->stopSelf()V

    .line 96
    return-void
.end method

.method private stopClient()V
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->client:Lcom/termux/app/ux/UxOvpn3Client;

    .line 321
    if-eqz v0, :cond_0

    .line 323
    :try_start_0
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOvpn3Client;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 325
    goto :goto_0

    .line 324
    :catchall_0
    move-exception v0

    .line 327
    :cond_0
    :goto_0
    return-void
.end method

.method private stopTunnel(Ljava/lang/String;)V
    .locals 3

    .line 330
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    .line 331
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->stopClient()V

    .line 332
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->recordSession()V

    .line 333
    const-string v1, "off"

    iget-object v2, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    invoke-static {p0, v1, p1, v2}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 334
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

    .line 335
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    if-eqz p1, :cond_0

    .line 336
    iget-object p1, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxVpnService$TrafficThread;->interrupt()V

    .line 337
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    .line 340
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxVpnService;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 342
    goto :goto_0

    .line 341
    :catchall_0
    move-exception p1

    .line 343
    :goto_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxVpnService;->stopSelf()V

    .line 344
    return-void
.end method

.method private updateNotification(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 403
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxVpnService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 404
    if-eqz v0, :cond_0

    .line 405
    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, v1}, Lcom/termux/app/ux/UxVpnService;->buildNotification(Ljava/lang/String;Ljava/lang/String;Z)Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x125d

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 408
    :cond_0
    goto :goto_0

    .line 407
    :catchall_0
    move-exception p1

    .line 409
    :goto_0
    return-void
.end method


# virtual methods
.method public engineConnected()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$1;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVpnService$1;-><init>(Lcom/termux/app/ux/UxVpnService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 202
    return-void
.end method

.method public engineFailure(Ljava/lang/String;)V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$4;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxVpnService$4;-><init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 269
    return-void
.end method

.method public engineFinished()V
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$5;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVpnService$5;-><init>(Lcom/termux/app/ux/UxVpnService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 289
    return-void
.end method

.method public engineHint(Ljava/lang/String;)V
    .locals 2

    .line 224
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 225
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$3;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxVpnService$3;-><init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 236
    return-void
.end method

.method public engineStage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 205
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    .line 206
    :cond_0
    if-nez p2, :cond_1

    move-object p2, v0

    .line 207
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxVpnService$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxVpnService$2;-><init>(Lcom/termux/app/ux/UxVpnService;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 221
    return-void
.end method

.method public engineTraffic(JJ)V
    .locals 8

    .line 240
    const-wide/16 v6, 0x0

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    :try_start_0
    invoke-static/range {v1 .. v7}, Lcom/termux/app/ux/UxVpnState;->setTraffic(Landroid/content/Context;JJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 242
    goto :goto_0

    .line 241
    :catchall_0
    move-exception v0

    .line 243
    :goto_0
    return-void
.end method

.method public isStopping()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    return v0
.end method

.method public newTunBuilder()Landroid/net/VpnService$Builder;
    .locals 1

    .line 62
    new-instance v0, Landroid/net/VpnService$Builder;

    invoke-direct {v0, p0}, Landroid/net/VpnService$Builder;-><init>(Landroid/net/VpnService;)V

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    .line 46
    invoke-super {p0}, Landroid/net/VpnService;->onCreate()V

    .line 47
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->createChannel()V

    .line 48
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 354
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxVpnService;->stopping:Z

    .line 355
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->stopClient()V

    .line 356
    invoke-direct {p0}, Lcom/termux/app/ux/UxVpnService;->recordSession()V

    .line 357
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    if-eqz v0, :cond_0

    .line 358
    iget-object v0, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxVpnService$TrafficThread;->interrupt()V

    .line 359
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxVpnService;->trafficThread:Lcom/termux/app/ux/UxVpnService$TrafficThread;

    .line 361
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxVpnState;->state(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 362
    const-string v1, "on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 363
    :cond_1
    const-string v0, "VPN \u670d\u52a1\u5df2\u505c\u6b62"

    iget-object v1, p0, Lcom/termux/app/ux/UxVpnService;->currentProfile:Ljava/lang/String;

    const-string v2, "off"

    invoke-static {p0, v2, v0, v1}, Lcom/termux/app/ux/UxVpnState;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    :cond_2
    invoke-super {p0}, Landroid/net/VpnService;->onDestroy()V

    .line 366
    return-void
.end method

.method public onRevoke()V
    .locals 1

    .line 348
    const-string v0, "VPN \u5df2\u88ab\u7cfb\u7edf\u6216\u5176\u4ed6 VPN \u5e94\u7528\u65ad\u5f00"

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxVpnService;->stopTunnel(Ljava/lang/String;)V

    .line 349
    invoke-super {p0}, Landroid/net/VpnService;->onRevoke()V

    .line 350
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 52
    if-nez p1, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 53
    :goto_0
    const-string p3, "com.termux.app.ux.action.VPN_DISCONNECT"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x2

    if-eqz p2, :cond_1

    .line 54
    const-string p1, "\u5df2\u65ad\u5f00"

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnService;->stopTunnel(Ljava/lang/String;)V

    .line 55
    return p3

    .line 57
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxVpnService;->startTunnel(Landroid/content/Intent;)V

    .line 58
    return p3
.end method
