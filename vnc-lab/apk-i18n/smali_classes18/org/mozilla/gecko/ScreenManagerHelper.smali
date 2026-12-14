.class Lorg/mozilla/gecko/ScreenManagerHelper;
.super Ljava/lang/Object;
.source "ScreenManagerHelper.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native nativeRefreshScreenInfo()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "RefreshScreenInfo"
    .end annotation
.end method

.method public static refreshScreenInfo()V
    .locals 1

    .line 15
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 16
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->nativeRefreshScreenInfo()V

    .line 18
    :cond_0
    return-void
.end method
