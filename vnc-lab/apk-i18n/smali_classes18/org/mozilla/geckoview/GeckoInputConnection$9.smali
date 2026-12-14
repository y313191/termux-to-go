.class Lorg/mozilla/geckoview/GeckoInputConnection$9;
.super Ljava/lang/Object;
.source "GeckoInputConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoInputConnection;->getBackgroundHandler()Landroid/os/Handler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 498
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 501
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 502
    const-class v0, Lorg/mozilla/geckoview/GeckoInputConnection;

    monitor-enter v0

    .line 503
    :try_start_0
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->-$$Nest$sfputsBackgroundHandler(Landroid/os/Handler;)V

    .line 504
    const-class v1, Lorg/mozilla/geckoview/GeckoInputConnection;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 505
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 506
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 508
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    const-string v1, "unreachable code"

    invoke-direct {v0, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 505
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
