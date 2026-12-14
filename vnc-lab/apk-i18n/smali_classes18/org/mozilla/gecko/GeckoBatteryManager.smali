.class public Lorg/mozilla/gecko/GeckoBatteryManager;
.super Landroid/content/BroadcastReceiver;
.source "GeckoBatteryManager.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoBatteryManager"

.field private static final kDefaultCharging:Z = true

.field private static final kDefaultLevel:D = 1.0

.field private static final kDefaultRemainingTime:D = 0.0

.field private static final kUnknownRemainingTime:D = -1.0

.field private static sCharging:Z

.field private static final sInstance:Lorg/mozilla/gecko/GeckoBatteryManager;

.field private static sLastLevelChange:J

.field private static sLevel:D

.field private static sNotificationsEnabled:Z

.field private static sRemainingTime:D


# instance fields
.field private mApplicationContext:Landroid/content/Context;

.field private final mFilter:Landroid/content/IntentFilter;

.field private mIsEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sput-wide v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    .line 30
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    .line 31
    const-wide/16 v0, 0x0

    sput-wide v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    .line 33
    new-instance v0, Lorg/mozilla/gecko/GeckoBatteryManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoBatteryManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sInstance:Lorg/mozilla/gecko/GeckoBatteryManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 44
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mFilter:Landroid/content/IntentFilter;

    .line 45
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mFilter:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 46
    return-void
.end method

.method public static disableNotifications()V
    .locals 1

    .line 203
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sNotificationsEnabled:Z

    .line 204
    return-void
.end method

.method public static enableNotifications()V
    .locals 1

    .line 199
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sNotificationsEnabled:Z

    .line 200
    return-void
.end method

.method public static getCurrentInformation(Landroid/content/Context;)[D
    .locals 7

    .line 207
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getInstance()Lorg/mozilla/gecko/GeckoBatteryManager;

    move-result-object v0

    iget-boolean v0, v0, Lorg/mozilla/gecko/GeckoBatteryManager;->mIsEnabled:Z

    if-nez v0, :cond_0

    .line 208
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getInstance()Lorg/mozilla/gecko/GeckoBatteryManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/GeckoBatteryManager;->start(Landroid/content/Context;)V

    .line 210
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getLevel()D

    move-result-wide v0

    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->isCharging()Z

    move-result p0

    if-eqz p0, :cond_1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getRemainingTime()D

    move-result-wide v4

    const/4 p0, 0x3

    new-array p0, p0, [D

    const/4 v6, 0x0

    aput-wide v0, p0, v6

    const/4 v0, 0x1

    aput-wide v2, p0, v0

    const/4 v0, 0x2

    aput-wide v4, p0, v0

    return-object p0
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoBatteryManager;
    .locals 1

    .line 40
    sget-object v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sInstance:Lorg/mozilla/gecko/GeckoBatteryManager;

    return-object v0
.end method

.method public static getLevel()D
    .locals 2

    .line 191
    sget-wide v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    return-wide v0
.end method

.method public static getRemainingTime()D
    .locals 2

    .line 195
    sget-wide v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    return-wide v0
.end method

.method public static isCharging()Z
    .locals 1

    .line 187
    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    return v0
.end method

.method private static native onBatteryChange(DZD)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 17

    .line 89
    move-object/from16 v0, p2

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "GeckoBatteryManager"

    if-nez v1, :cond_0

    .line 90
    const-string v0, "Got an unexpected intent!"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    return-void

    .line 94
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->isCharging()Z

    move-result v1

    .line 95
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getLevel()D

    move-result-wide v3

    .line 103
    const-string v5, "present"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    const/4 v7, 0x1

    const-wide/16 v8, 0x0

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    if-nez v5, :cond_2

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 104
    const-string v12, "Galaxy Nexus"

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 164
    :cond_1
    sput-wide v10, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    .line 165
    sput-boolean v7, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    .line 166
    sput-wide v8, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    goto/16 :goto_6

    .line 105
    :cond_2
    :goto_0
    const-string v5, "plugged"

    const/4 v12, -0x1

    invoke-virtual {v0, v5, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 106
    if-ne v5, v12, :cond_3

    .line 107
    sput-boolean v7, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    .line 108
    const-string v5, "Failed to get the plugged status!"

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 112
    :cond_3
    if-eqz v5, :cond_4

    move v6, v7

    :cond_4
    sput-boolean v6, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    .line 115
    :goto_1
    sget-boolean v5, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    const-wide/16 v6, 0x0

    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    if-eq v5, v1, :cond_5

    .line 116
    sput-wide v13, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    .line 119
    sput-wide v6, Lorg/mozilla/gecko/GeckoBatteryManager;->sLastLevelChange:J

    .line 123
    :cond_5
    const-string v5, "level"

    invoke-virtual {v0, v5, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    int-to-double v6, v5

    .line 124
    const-string v5, "scale"

    invoke-virtual {v0, v5, v12}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    int-to-double v8, v0

    .line 125
    cmpl-double v0, v6, v13

    if-eqz v0, :cond_7

    cmpl-double v0, v8, v13

    if-nez v0, :cond_6

    goto :goto_2

    .line 129
    :cond_6
    div-double/2addr v6, v8

    sput-wide v6, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    goto :goto_3

    .line 126
    :cond_7
    :goto_2
    const-string v0, "Failed to get battery level!"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    sput-wide v10, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    .line 132
    :goto_3
    sget-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    cmpl-double v0, v5, v10

    if-nez v0, :cond_8

    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    if-eqz v0, :cond_8

    .line 133
    const-wide/16 v5, 0x0

    sput-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    goto :goto_5

    .line 134
    :cond_8
    sget-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    cmpl-double v0, v5, v3

    if-eqz v0, :cond_d

    .line 136
    sget-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->sLastLevelChange:J

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-eqz v0, :cond_c

    .line 138
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 139
    sget-wide v7, Lorg/mozilla/gecko/GeckoBatteryManager;->sLastLevelChange:J

    sub-long v7, v5, v7

    const-wide/16 v15, 0x3e8

    div-long/2addr v7, v15

    .line 140
    sget-wide v15, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    sub-double v10, v15, v3

    .line 142
    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sCharging:Z

    if-eqz v0, :cond_a

    .line 143
    const-wide/16 v15, 0x0

    cmpg-double v0, v10, v15

    if-gez v0, :cond_9

    .line 144
    sput-wide v13, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    goto :goto_4

    .line 146
    :cond_9
    long-to-double v7, v7

    div-double/2addr v7, v10

    sget-wide v9, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    sub-double v10, v11, v9

    mul-double/2addr v7, v10

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-double v7, v7

    sput-wide v7, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    goto :goto_4

    .line 149
    :cond_a
    const-wide/16 v15, 0x0

    cmpl-double v0, v10, v15

    if-lez v0, :cond_b

    .line 150
    const-string v0, "When discharging, level should decrease!"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    sput-wide v13, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    goto :goto_4

    .line 153
    :cond_b
    long-to-double v7, v7

    neg-double v9, v10

    div-double/2addr v7, v9

    sget-wide v9, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    mul-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-double v7, v7

    sput-wide v7, Lorg/mozilla/gecko/GeckoBatteryManager;->sRemainingTime:D

    .line 157
    :goto_4
    sput-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->sLastLevelChange:J

    .line 158
    goto :goto_5

    .line 160
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sput-wide v5, Lorg/mozilla/gecko/GeckoBatteryManager;->sLastLevelChange:J

    .line 163
    :cond_d
    :goto_5
    nop

    .line 180
    :goto_6
    sget-boolean v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sNotificationsEnabled:Z

    if-eqz v0, :cond_f

    .line 181
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->isCharging()Z

    move-result v0

    if-ne v1, v0, :cond_e

    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getLevel()D

    move-result-wide v0

    cmpl-double v0, v3, v0

    if-eqz v0, :cond_f

    .line 182
    :cond_e
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getLevel()D

    move-result-wide v0

    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->isCharging()Z

    move-result v2

    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->getRemainingTime()D

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lorg/mozilla/gecko/GeckoBatteryManager;->onBatteryChange(DZD)V

    .line 184
    :cond_f
    return-void
.end method

.method public declared-synchronized start(Landroid/content/Context;)V
    .locals 6

    monitor-enter p0

    .line 49
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mIsEnabled:Z

    if-eqz v0, :cond_0

    .line 50
    const-string p1, "GeckoBatteryManager"

    const-string v0, "Already started!"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    monitor-exit p0

    return-void

    .line 54
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mApplicationContext:Landroid/content/Context;

    .line 56
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mApplicationContext:Landroid/content/Context;

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mFilter:Landroid/content/IntentFilter;

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p1

    .line 57
    if-nez p1, :cond_1

    .line 58
    const-string p1, "GeckoBatteryManager"

    const-string v0, "Registering receiver failed"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    monitor-exit p0

    return-void

    .line 62
    :cond_1
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mIsEnabled:Z

    .line 63
    const-string v0, "level"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    int-to-double v2, v0

    .line 64
    const-string v0, "scale"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    int-to-double v0, p1

    .line 65
    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    cmpl-double p1, v2, v4

    if-eqz p1, :cond_3

    cmpl-double p1, v0, v4

    if-nez p1, :cond_2

    goto :goto_0

    .line 69
    :cond_2
    div-double/2addr v2, v0

    sput-wide v2, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D

    goto :goto_1

    .line 66
    :cond_3
    :goto_0
    const-string p1, "GeckoBatteryManager"

    const-string v0, "Failed to get battery level!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sput-wide v0, Lorg/mozilla/gecko/GeckoBatteryManager;->sLevel:D
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 71
    :goto_1
    monitor-exit p0

    return-void

    .line 48
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    .line 74
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mIsEnabled:Z

    if-nez v0, :cond_0

    .line 75
    const-string v0, "GeckoBatteryManager"

    const-string v1, "Already stopped!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    monitor-exit p0

    return-void

    .line 79
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mApplicationContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 80
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mApplicationContext:Landroid/content/Context;

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/GeckoBatteryManager;->mIsEnabled:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    monitor-exit p0

    return-void

    .line 73
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
