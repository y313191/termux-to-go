.class public final Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
.super Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub;
.source "GeckoServiceGpuProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoServiceGpuProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RemoteCompositorSurfaceManager"
.end annotation


# static fields
.field private static mInstance:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;


# instance fields
.field private final mSurfaces:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smgetInstance()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->getInstance()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager$Stub;-><init>()V

    .line 47
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mSurfaces:Landroid/util/SparseArray;

    return-void
.end method

.method private static declared-synchronized getInstance()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mInstance:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    invoke-direct {v1}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;-><init>()V

    sput-object v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mInstance:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    .line 44
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mInstance:Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 40
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public declared-synchronized getCompositorSurface(I)Landroid/view/Surface;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 63
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mSurfaces:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Surface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 63
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized onSurfaceChanged(ILandroid/view/Surface;)V
    .locals 1

    monitor-enter p0

    .line 51
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mSurfaces:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    .line 52
    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 54
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mSurfaces:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 56
    :cond_0
    if-eqz p2, :cond_1

    .line 57
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->mSurfaces:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :cond_1
    monitor-exit p0

    return-void

    .line 50
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
