.class final Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;
.super Lorg/mozilla/gecko/process/IProcessManager$Stub;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProcessManagerProxy"
.end annotation


# instance fields
.field private final mConnection:Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lorg/mozilla/gecko/process/IProcessManager$Stub;-><init>()V

    .line 73
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;->mConnection:Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 74
    return-void
.end method


# virtual methods
.method public getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;J)V
    .locals 1

    .line 78
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;->mConnection:Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getChildId()I

    move-result v0

    invoke-static {p1, v0, p2, p3}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$smnativeGetEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;IJ)V

    .line 79
    return-void
.end method

.method public getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 1

    .line 85
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object p1

    return-object p1
.end method
