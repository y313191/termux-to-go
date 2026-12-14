.class final Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;
.super Ljava/lang/Object;
.source "CrashPullController.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/CrashPullController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CrashPullProxy"
.end annotation


# static fields
.field private static final CRASH_PULL_EVENT:Ljava/lang/String; = "GeckoView:RemoteSettingsCrashPull"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private registerListener()V
    .locals 3

    .line 74
    const-string v0, "CrashPull"

    const-string v1, "registerListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 76
    const-string v1, "GeckoView:CrashPullController.Delegate:Attached"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 77
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:RemoteSettingsCrashPull"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 78
    return-void
.end method

.method private unregisterListener()V
    .locals 2

    .line 81
    const-string v0, "CrashPull"

    const-string v1, "unregisterListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:RemoteSettingsCrashPull"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 83
    return-void
.end method


# virtual methods
.method public declared-synchronized getDelegate()Lorg/mozilla/geckoview/CrashPullController$Delegate;
    .locals 1

    monitor-enter p0

    .line 70
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 70
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 3

    monitor-enter p0

    .line 88
    :try_start_0
    const-string v0, "CrashPull"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    if-nez v0, :cond_1

    .line 91
    if-eqz p3, :cond_0

    .line 92
    const-string p1, "No delegate attached"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    :cond_0
    monitor-exit p0

    return-void

    .line 97
    :cond_1
    :try_start_1
    const-string p3, "GeckoView:RemoteSettingsCrashPull"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 98
    const-string p1, "crashIDs"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 99
    const-string p2, "CrashPull"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Adding crashIDs: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    if-eqz p1, :cond_2

    .line 101
    iget-object p2, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/CrashPullController$Delegate;->onCrashPull([Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 104
    :cond_2
    monitor-exit p0

    return-void

    .line 87
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setDelegate(Lorg/mozilla/geckoview/CrashPullController$Delegate;)V
    .locals 1

    monitor-enter p0

    .line 55
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p1, :cond_0

    .line 56
    monitor-exit p0

    return-void

    .line 58
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    if-eqz v0, :cond_1

    .line 59
    invoke-direct {p0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->unregisterListener()V

    .line 62
    :cond_1
    iput-object p1, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    .line 64
    iget-object p1, p0, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->mDelegate:Lorg/mozilla/geckoview/CrashPullController$Delegate;

    if-eqz p1, :cond_2

    .line 65
    invoke-direct {p0}, Lorg/mozilla/geckoview/CrashPullController$CrashPullProxy;->registerListener()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 67
    :cond_2
    monitor-exit p0

    return-void

    .line 54
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
