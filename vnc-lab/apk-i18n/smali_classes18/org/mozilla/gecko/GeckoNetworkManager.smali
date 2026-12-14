.class public Lorg/mozilla/gecko/GeckoNetworkManager;
.super Landroid/content/BroadcastReceiver;
.source "GeckoNetworkManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;,
        Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;
    }
.end annotation


# static fields
.field private static final LINK_DATA_CHANGED:Ljava/lang/String; = "changed"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoNetworkManager"

.field private static instance:Lorg/mozilla/gecko/GeckoNetworkManager;

.field private static volatile sIsPrivateDnsActive:Z


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field private mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

.field private mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

.field private mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

.field private mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field private mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

.field private mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;


# direct methods
.method static bridge synthetic -$$Nest$mupdatePrivateDnsState(Lorg/mozilla/gecko/GeckoNetworkManager;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updatePrivateDnsState(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 84
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/GeckoNetworkManager;->sIsPrivateDnsActive:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 96
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 88
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    .line 89
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 90
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->NONE:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 91
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 92
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 93
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 94
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 96
    return-void
.end method

.method public static destroy()V
    .locals 1

    .line 61
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    if-eqz v0, :cond_0

    .line 62
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->onDestroy()V

    .line 63
    const/4 v0, 0x0

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 65
    :cond_0
    return-void
.end method

.method public static getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;
    .locals 1

    .line 103
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    if-nez v0, :cond_0

    .line 104
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    .line 107
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager;->instance:Lorg/mozilla/gecko/GeckoNetworkManager;

    return-object v0
.end method

.method public static getNextState(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    .locals 2

    .line 260
    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 302
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown current state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 282
    :pswitch_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p0

    packed-switch p0, :pswitch_data_1

    .line 290
    :pswitch_1
    return-object v1

    .line 288
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 286
    :pswitch_3
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 284
    :pswitch_4
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 271
    :pswitch_5
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p0

    packed-switch p0, :pswitch_data_2

    .line 279
    :pswitch_6
    return-object v1

    .line 277
    :pswitch_7
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 275
    :pswitch_8
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 273
    :pswitch_9
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 293
    :pswitch_a
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    .line 299
    return-object v1

    .line 297
    :sswitch_0
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 295
    :sswitch_1
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 262
    :pswitch_b
    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->ordinal()I

    move-result p0

    packed-switch p0, :pswitch_data_3

    .line 268
    :pswitch_c
    return-object v1

    .line 266
    :pswitch_d
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    .line 264
    :pswitch_e
    sget-object p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_5
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_1
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_6
        :pswitch_7
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_e
        :pswitch_c
        :pswitch_d
    .end packed-switch
.end method

.method private getProxyInfoAndReport(Landroid/content/Context;)V
    .locals 11

    .line 131
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    sget-object v1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    sget-object v1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    if-eq v0, v1, :cond_0

    .line 133
    return-void

    .line 136
    :cond_0
    nop

    .line 137
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 138
    if-nez p1, :cond_1

    .line 139
    return-void

    .line 142
    :cond_1
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object p1

    .line 143
    const-string v0, "onProxyChanged"

    const-class v1, Lorg/mozilla/gecko/GeckoNetworkManager;

    const-string v2, ""

    if-nez p1, :cond_3

    .line 144
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    .line 145
    new-array p1, v3, [Ljava/lang/String;

    invoke-static {v2, v3, v2, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_0

    .line 147
    :cond_2
    const-class v4, Ljava/lang/String;

    .line 152
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    const-class v9, [Ljava/lang/String;

    new-array v10, v3, [Ljava/lang/String;

    const-string v5, ""

    const-string v8, ""

    filled-new-array/range {v4 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    .line 147
    invoke-static {v1, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 158
    :goto_0
    return-void

    .line 161
    :cond_3
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v3

    .line 162
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPort()I

    move-result v4

    .line 163
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getExclusionList()[Ljava/lang/String;

    move-result-object v8

    .line 165
    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {p1}, Landroid/net/ProxyInfo;->getPacFileUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    move-object v6, v2

    .line 167
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 168
    invoke-static {v3, v4, v6, v8}, Lorg/mozilla/gecko/GeckoNetworkManager;->onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 170
    :cond_5
    const-class v2, Ljava/lang/String;

    .line 175
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-class v5, Ljava/lang/String;

    const-class v7, [Ljava/lang/String;

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    .line 170
    invoke-static {v1, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    :goto_1
    return-void
.end method

.method private declared-synchronized handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z
    .locals 4

    monitor-enter p0

    .line 209
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->getNextState(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    move-result-object v0

    .line 211
    const-string v1, "GeckoNetworkManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Incoming event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " for state "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 213
    const-string v0, "GeckoNetworkManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " for state "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 214
    monitor-exit p0

    return v1

    .line 227
    :cond_0
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 228
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    goto :goto_0

    .line 230
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 233
    :goto_0
    if-nez v2, :cond_2

    .line 234
    const-string v0, "GeckoNetworkManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Context is not available while processing event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " for state "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 240
    monitor-exit p0

    return v1

    .line 243
    :cond_2
    :try_start_2
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-direct {p0, v2, v1, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->performActionsForStateEvent(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)V

    .line 244
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentState:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 246
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 208
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static isPrivateDnsActive()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 405
    sget-boolean v0, Lorg/mozilla/gecko/GeckoNetworkManager;->sIsPrivateDnsActive:Z

    return v0
.end method

.method private static native onConnectionChanged(ILjava/lang/String;ZI)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private onDestroy()V
    .locals 1

    .line 99
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 100
    return-void
.end method

.method private static native onProxyChanged(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native onStatusChanged(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private performActionsForStateEvent(Landroid/content/Context;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)V
    .locals 1

    .line 322
    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 362
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown current state: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 346
    :pswitch_0
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_0

    .line 347
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 348
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->sendNetworkStateToListeners(Landroid/content/Context;)V

    .line 350
    :cond_0
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 351
    invoke-direct {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 333
    :pswitch_1
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_1

    .line 334
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 335
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->sendNetworkStateToListeners(Landroid/content/Context;)V

    .line 337
    :cond_1
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_2

    .line 338
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 339
    invoke-direct {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 341
    :cond_2
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 342
    invoke-direct {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 356
    :pswitch_2
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 357
    invoke-direct {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 324
    :pswitch_3
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_3

    .line 325
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 326
    invoke-direct {p0, p1, p0}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 328
    :cond_3
    sget-object p2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    if-ne p3, p2, :cond_4

    .line 329
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->updateNetworkStateAndConnectionType(Landroid/content/Context;)V

    .line 364
    :cond_4
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private registerBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 2

    .line 467
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 468
    const-string v1, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 469
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 470
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->registerNetworkCallback(Landroid/content/Context;)V

    .line 471
    return-void
.end method

.method private registerNetworkCallback(Landroid/content/Context;)V
    .locals 2

    .line 479
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_0

    .line 480
    return-void

    .line 483
    :cond_0
    nop

    .line 484
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 485
    if-nez p1, :cond_1

    .line 486
    return-void

    .line 489
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager$1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoNetworkManager$1;-><init>(Lorg/mozilla/gecko/GeckoNetworkManager;)V

    .line 506
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 507
    iput-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 511
    goto :goto_0

    .line 508
    :catch_0
    move-exception p1

    .line 510
    const-string v0, "GeckoNetworkManager"

    const-string v1, "Failed to register default network callback"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 512
    :goto_0
    return-void
.end method

.method private sendNetworkStateToListeners(Landroid/content/Context;)V
    .locals 6

    .line 410
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 413
    :goto_1
    const-class v1, Lorg/mozilla/gecko/GeckoNetworkManager;

    if-eqz v0, :cond_5

    .line 414
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iput-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 415
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iput-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 417
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    sget-object v5, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    if-ne v4, v5, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    .line 418
    :goto_2
    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->wifiDhcpGatewayAddress(Landroid/content/Context;)I

    move-result v3

    .line 420
    :goto_3
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 421
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iget p1, p1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    iget-object v4, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v4, v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->value:Ljava/lang/String;

    invoke-static {p1, v4, v2, v3}, Lorg/mozilla/gecko/GeckoNetworkManager;->onConnectionChanged(ILjava/lang/String;ZI)V

    goto :goto_4

    .line 424
    :cond_4
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    iget p1, p1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    .line 427
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-class v4, Ljava/lang/String;

    iget-object v5, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    iget-object v5, v5, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->value:Ljava/lang/String;

    .line 430
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 431
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v4, v5, v2, v3}, [Ljava/lang/Object;

    move-result-object p1

    .line 424
    const-string v2, "onConnectionChanged"

    invoke-static {v1, v2, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 436
    :cond_5
    :goto_4
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    if-ne p1, v2, :cond_6

    if-nez v0, :cond_6

    .line 437
    return-void

    .line 443
    :cond_6
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    if-ne p1, v0, :cond_7

    .line 444
    const-string p1, "changed"

    goto :goto_5

    .line 446
    :cond_7
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mPreviousNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 447
    iget-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    iget-object p1, p1, Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;->value:Ljava/lang/String;

    .line 450
    :goto_5
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 451
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->onStatusChanged(Ljava/lang/String;)V

    goto :goto_6

    .line 453
    :cond_8
    const-class v0, Ljava/lang/String;

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onStatusChanged"

    invoke-static {v1, v0, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 456
    :goto_6
    return-void
.end method

.method private unregisterBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 0

    .line 461
    invoke-virtual {p1, p2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 462
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->unregisterNetworkCallback(Landroid/content/Context;)V

    .line 463
    return-void
.end method

.method private unregisterNetworkCallback(Landroid/content/Context;)V
    .locals 1

    .line 516
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    if-nez v0, :cond_0

    .line 517
    return-void

    .line 520
    :cond_0
    nop

    .line 521
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 522
    if-eqz p1, :cond_1

    .line 524
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p1, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 527
    goto :goto_0

    .line 525
    :catch_0
    move-exception p1

    .line 529
    :cond_1
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 530
    return-void
.end method

.method private updateNetworkStateAndConnectionType(Landroid/content/Context;)V
    .locals 3

    .line 368
    nop

    .line 369
    const-string v0, "connectivity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 371
    const-string v0, "GeckoNetworkManager"

    if-nez p1, :cond_0

    .line 372
    const-string v1, "ConnectivityManager does not exist."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getConnectionType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 375
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getNetworkStatus(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    .line 376
    invoke-static {p1}, Lorg/mozilla/gecko/util/NetworkUtils;->getConnectionSubType(Landroid/net/ConnectivityManager;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 377
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New network state: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentNetworkStatus:Lorg/mozilla/gecko/util/NetworkUtils$NetworkStatus;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionSubtype:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    return-void
.end method

.method private updatePrivateDnsState(Z)V
    .locals 2

    .line 537
    sget-boolean v0, Lorg/mozilla/gecko/GeckoNetworkManager;->sIsPrivateDnsActive:Z

    if-ne p1, v0, :cond_0

    .line 538
    return-void

    .line 540
    :cond_0
    sput-boolean p1, Lorg/mozilla/gecko/GeckoNetworkManager;->sIsPrivateDnsActive:Z

    .line 542
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result p1

    const-string v0, "changed"

    if-eqz p1, :cond_1

    .line 543
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->onStatusChanged(Ljava/lang/String;)V

    goto :goto_0

    .line 545
    :cond_1
    const-class p1, Ljava/lang/String;

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-class v0, Lorg/mozilla/gecko/GeckoNetworkManager;

    const-string v1, "onStatusChanged"

    invoke-static {v0, v1, p1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 548
    :goto_0
    return-void
.end method

.method private static wifiDhcpGatewayAddress(Landroid/content/Context;)I
    .locals 2

    .line 551
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 552
    return v0

    .line 556
    :cond_0
    nop

    .line 557
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 558
    if-nez p0, :cond_1

    .line 559
    return v0

    .line 562
    :cond_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object p0

    .line 563
    if-nez p0, :cond_2

    .line 564
    return v0

    .line 567
    :cond_2
    iget p0, p0, Landroid/net/DhcpInfo;->gateway:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 569
    :catch_0
    move-exception p0

    .line 573
    return v0
.end method


# virtual methods
.method public disableNotifications()V
    .locals 1

    .line 198
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->disableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 199
    return-void
.end method

.method public enableNotifications()V
    .locals 1

    .line 194
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->enableNotifications:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 195
    return-void
.end method

.method public getCurrentInformation()[D
    .locals 9

    .line 111
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mCurrentConnectionType:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    .line 113
    iget v2, v1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->value:I

    int-to-double v2, v2

    .line 115
    sget-object v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    const-wide/16 v5, 0x0

    if-ne v1, v4, :cond_0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    :cond_0
    move-wide v7, v5

    .line 116
    :goto_0
    sget-object v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionType;

    if-ne v1, v4, :cond_1

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->wifiDhcpGatewayAddress(Landroid/content/Context;)I

    move-result v0

    int-to-double v5, v0

    :cond_1
    const/4 v0, 0x3

    new-array v0, v0, [D

    const/4 v1, 0x0

    aput-wide v2, v0, v1

    const/4 v1, 0x1

    aput-wide v7, v0, v1

    const/4 v1, 0x2

    aput-wide v5, v0, v1

    .line 113
    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 122
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 123
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->getProxyInfoAndReport(Landroid/content/Context;)V

    .line 124
    return-void

    .line 127
    :cond_0
    sget-object p1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->receivedUpdate:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 128
    return-void
.end method

.method public start(Landroid/content/Context;)V
    .locals 1

    .line 184
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoNetworkManager;->mContext:Landroid/content/Context;

    .line 185
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->start:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 186
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoNetworkManager;->getProxyInfoAndReport(Landroid/content/Context;)V

    .line 187
    return-void
.end method

.method public stop()V
    .locals 1

    .line 190
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;->stop:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->handleManagerEvent(Lorg/mozilla/gecko/GeckoNetworkManager$ManagerEvent;)Z

    .line 191
    return-void
.end method
