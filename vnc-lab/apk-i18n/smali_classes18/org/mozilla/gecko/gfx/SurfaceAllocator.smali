.class final Lorg/mozilla/gecko/gfx/SurfaceAllocator;
.super Ljava/lang/Object;
.source "SurfaceAllocator.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "SurfaceAllocator"

.field private static sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

.field private static final sClient:Landroid/os/IBinder;

.field private static final sSurfaces:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lorg/mozilla/gecko/gfx/GeckoSurface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsSurfaces()Landroid/util/LongSparseArray;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsAllocator(Lorg/mozilla/gecko/gfx/ISurfaceAllocator;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sClient:Landroid/os/IBinder;

    .line 25
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    .line 74
    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->ensureConnection()V

    .line 76
    sget-object v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-nez v2, :cond_0

    .line 77
    const-string p0, "SurfaceAllocator"

    const-string p1, "Failed to acquire GeckoSurface: not connected"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    monitor-exit v0

    return-object v1

    .line 81
    :cond_0
    :try_start_1
    sget-object v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    invoke-interface {v2, p0, p1, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;

    move-result-object p0

    .line 82
    if-nez p0, :cond_1

    .line 83
    const-string p0, "SurfaceAllocator"

    const-string p1, "Failed to acquire GeckoSurface: RemoteSurfaceAllocator returned null"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    monitor-exit v0

    return-object v1

    .line 86
    :cond_1
    :try_start_2
    sget-object p1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3, p0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 88
    monitor-exit v0

    return-object p0

    .line 73
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 89
    :catch_0
    move-exception p0

    .line 90
    :try_start_3
    const-string p1, "SurfaceAllocator"

    const-string p2, "Failed to acquire GeckoSurface"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 91
    monitor-exit v0

    return-object v1

    .line 73
    :goto_0
    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized disposeSurface(Lorg/mozilla/gecko/gfx/GeckoSurface;)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    .line 99
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->isReleased()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 100
    monitor-exit v0

    return-void

    .line 103
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sSurfaces:Landroid/util/LongSparseArray;

    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->remove(J)V

    .line 106
    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->release()V

    .line 108
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 109
    monitor-exit v0

    return-void

    .line 115
    :cond_1
    :try_start_2
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-eqz v1, :cond_2

    .line 116
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    invoke-virtual {p0}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getHandle()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->releaseSurface(J)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 120
    :cond_2
    goto :goto_0

    .line 118
    :catch_0
    move-exception p0

    .line 119
    :try_start_3
    const-string v1, "SurfaceAllocator"

    const-string v2, "Failed to release surface texture"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 121
    :goto_0
    monitor-exit v0

    return-void

    .line 98
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static declared-synchronized ensureConnection()V
    .locals 4

    const-class v0, Lorg/mozilla/gecko/gfx/SurfaceAllocator;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 30
    monitor-exit v0

    return-void

    .line 34
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->isParentProcess()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 35
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v1

    sget-object v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sClient:Landroid/os/IBinder;

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    goto :goto_0

    .line 37
    :cond_1
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sClient:Landroid/os/IBinder;

    invoke-static {v1}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    .line 40
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-nez v1, :cond_2

    .line 41
    const-string v1, "SurfaceAllocator"

    const-string v2, "Failed to connect to RemoteSurfaceAllocator"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 42
    monitor-exit v0

    return-void

    .line 44
    :cond_2
    :try_start_2
    sget-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    .line 45
    invoke-interface {v1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    new-instance v2, Lorg/mozilla/gecko/gfx/SurfaceAllocator$1;

    invoke-direct {v2}, Lorg/mozilla/gecko/gfx/SurfaceAllocator$1;-><init>()V

    .line 46
    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 67
    goto :goto_1

    .line 64
    :catch_0
    move-exception v1

    .line 65
    :try_start_3
    const-string v2, "SurfaceAllocator"

    const-string v3, "Failed to connect to RemoteSurfaceAllocator"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    const/4 v1, 0x0

    sput-object v1, Lorg/mozilla/gecko/gfx/SurfaceAllocator;->sAllocator:Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 68
    :goto_1
    monitor-exit v0

    return-void

    .line 28
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method
