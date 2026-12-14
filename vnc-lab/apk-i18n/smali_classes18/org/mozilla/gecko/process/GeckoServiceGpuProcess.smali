.class public Lorg/mozilla/gecko/process/GeckoServiceGpuProcess;
.super Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.source "GeckoServiceGpuProcess.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$GpuProcessBinder;,
        Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$RemoteCompositorSurfaceManager;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ServiceGpuProcess"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;-><init>()V

    return-void
.end method


# virtual methods
.method protected createBinder()Landroid/os/Binder;
    .locals 2

    .line 33
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$GpuProcessBinder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$GpuProcessBinder;-><init>(Lorg/mozilla/gecko/process/GeckoServiceGpuProcess$GpuProcessBinder-IA;)V

    return-object v0
.end method
