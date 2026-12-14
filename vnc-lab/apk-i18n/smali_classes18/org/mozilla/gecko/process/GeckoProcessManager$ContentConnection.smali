.class final Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;
.super Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ContentConnection"
.end annotation


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 1

    .line 433
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessType;->determineContentProcessType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V

    .line 434
    return-void
.end method


# virtual methods
.method protected onBinderConnected(Landroid/os/IBinder;)V
    .locals 0

    .line 438
    invoke-super {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->onBinderConnected(Landroid/os/IBinder;)V

    .line 439
    return-void
.end method

.method protected onReleaseResources()V
    .locals 0

    .line 443
    invoke-super {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->onReleaseResources()V

    .line 444
    return-void
.end method
