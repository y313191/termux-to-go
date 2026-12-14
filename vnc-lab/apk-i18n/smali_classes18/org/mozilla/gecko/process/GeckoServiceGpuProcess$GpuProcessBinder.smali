.class final Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$GpuProcessBinder;
.super Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;
.source "GeckoServiceGpuProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoServiceGpuProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GpuProcessBinder"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$GpuProcessBinder-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$GpuProcessBinder;-><init>()V

    return-void
.end method


# virtual methods
.method public getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
    .locals 1

    .line 22
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;->-$$Nest$smgetInstance()Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;

    move-result-object v0

    return-object v0
.end method

.method public getSurfaceAllocator(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 0

    .line 27
    invoke-static {p1, p2}, Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;->create(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/RemoteSurfaceAllocator;

    move-result-object p1

    return-object p1
.end method
