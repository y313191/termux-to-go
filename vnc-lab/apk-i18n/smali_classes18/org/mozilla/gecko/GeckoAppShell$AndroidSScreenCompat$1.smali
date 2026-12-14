.class Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat$1;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1321
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat$1;->this$0:Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 1324
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1326
    return-void

    .line 1328
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V

    .line 1329
    return-void
.end method

.method public onLowMemory()V
    .locals 0

    .line 1333
    return-void
.end method
