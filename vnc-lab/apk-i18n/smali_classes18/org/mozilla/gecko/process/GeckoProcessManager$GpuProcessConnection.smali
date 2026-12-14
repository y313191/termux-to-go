.class final Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;
.super Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GpuProcessConnection"
.end annotation


# static fields
.field private static sUniqueGpuProcessIdCounter:I


# instance fields
.field private mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

.field private final mUniqueGpuProcessId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 390
    const/4 v0, 0x0

    sput v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;I)V
    .locals 1

    .line 393
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-direct {p0, p1, v0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;I)V

    .line 399
    sget p1, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    if-nez p1, :cond_0

    .line 400
    sget p1, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    .line 402
    :cond_0
    sget p1, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    add-int/lit8 p2, p1, 0x1

    sput p2, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->sUniqueGpuProcessIdCounter:I

    iput p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mUniqueGpuProcessId:I

    .line 403
    return-void
.end method


# virtual methods
.method public getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    .locals 2

    .line 406
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 408
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    .line 409
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v1

    invoke-interface {v1}, Lorg/mozilla/gecko/process/IChildProcess;->getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;-><init>(Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;)V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 411
    goto :goto_0

    .line 410
    :catch_0
    move-exception v0

    .line 413
    :cond_0
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mCompositorSurfaceManager:Lorg/mozilla/gecko/gfx/CompositorSurfaceManager;

    return-object v0
.end method

.method public getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 2

    .line 417
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 419
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->getChild()Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;->mUniqueGpuProcessId:I

    invoke-interface {v0, v1, p1}, Lorg/mozilla/gecko/process/IChildProcess;->getSurfaceAllocator(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 420
    :catch_0
    move-exception p1

    .line 423
    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
