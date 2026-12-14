.class final Lorg/mozilla/gecko/util/GeckoBackgroundThread;
.super Ljava/lang/Thread;
.source "GeckoBackgroundThread.java"


# static fields
.field private static final LOOPER_NAME:Ljava/lang/String; = "GeckoBackgroundThread"

.field private static handler:Landroid/os/Handler;

.field private static thread:Ljava/lang/Thread;


# instance fields
.field private mInitialRunnable:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 23
    iput-object p1, p0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->mInitialRunnable:Ljava/lang/Runnable;

    .line 24
    return-void
.end method

.method static declared-synchronized getHandler()Landroid/os/Handler;
    .locals 2

    const-class v0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;

    monitor-enter v0

    .line 52
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->thread:Ljava/lang/Thread;

    if-nez v1, :cond_0

    .line 53
    const/4 v1, 0x0

    invoke-static {v1}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->startThread(Ljava/lang/Runnable;)V

    .line 56
    :cond_0
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->handler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    .line 58
    :try_start_1
    const-class v1, Lorg/mozilla/gecko/util/GeckoBackgroundThread;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 59
    :catch_0
    move-exception v1

    .line 60
    :goto_1
    goto :goto_0

    .line 62
    :cond_1
    :try_start_2
    sget-object v1, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->handler:Landroid/os/Handler;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    .line 51
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized post(Ljava/lang/Runnable;)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->thread:Ljava/lang/Thread;

    if-nez v1, :cond_0

    .line 67
    invoke-static {p0}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->startThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    monitor-exit v0

    return-void

    .line 70
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    monitor-exit v0

    return-void

    .line 65
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static startThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 45
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;-><init>(Ljava/lang/Runnable;)V

    sput-object v0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->thread:Ljava/lang/Thread;

    .line 46
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->thread:Ljava/lang/Thread;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 47
    sget-object p0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->thread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 48
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 28
    const-string v0, "GeckoBackgroundThread"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->setName(Ljava/lang/String;)V

    .line 29
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 31
    const-class v0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;

    monitor-enter v0

    .line 32
    :try_start_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->handler:Landroid/os/Handler;

    .line 33
    const-class v1, Lorg/mozilla/gecko/util/GeckoBackgroundThread;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 34
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->mInitialRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->mInitialRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/util/GeckoBackgroundThread;->mInitialRunnable:Ljava/lang/Runnable;

    .line 41
    :cond_0
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 42
    return-void

    .line 34
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
