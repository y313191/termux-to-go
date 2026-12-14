.class public Lorg/mozilla/gecko/GeckoScreenChangeListener;
.super Ljava/lang/Object;
.source "GeckoScreenChangeListener.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "ScreenChangeListener"

.field private static final NOTIFY_SCREEN_DELAY_MS:I = 0x64


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getDisplayManager()Landroid/hardware/display/DisplayManager;
    .locals 2

    .line 65
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 64
    return-object v0
.end method


# virtual methods
.method public disable()V
    .locals 1

    .line 77
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    .line 78
    if-nez v0, :cond_0

    .line 79
    return-void

    .line 81
    :cond_0
    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 82
    return-void
.end method

.method public enable()V
    .locals 2

    .line 69
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenChangeListener;->getDisplayManager()Landroid/hardware/display/DisplayManager;

    move-result-object v0

    .line 70
    if-nez v0, :cond_0

    .line 71
    return-void

    .line 73
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 74
    return-void
.end method

.method public onDisplayAdded(I)V
    .locals 0

    .line 21
    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 2

    .line 40
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getDisplayId()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 44
    return-void

    .line 49
    :cond_0
    new-instance p1, Lorg/mozilla/gecko/GeckoScreenChangeListener$1;

    invoke-direct {p1, p0}, Lorg/mozilla/gecko/GeckoScreenChangeListener$1;-><init>(Lorg/mozilla/gecko/GeckoScreenChangeListener;)V

    const-wide/16 v0, 0x64

    invoke-static {p1, v0, v1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThreadDelayed(Ljava/lang/Runnable;J)V

    .line 61
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    .line 29
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->onDisplayRemoved(I)V

    .line 30
    return-void
.end method
