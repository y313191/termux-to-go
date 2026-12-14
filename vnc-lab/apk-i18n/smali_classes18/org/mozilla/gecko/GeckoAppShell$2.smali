.class Lorg/mozilla/gecko/GeckoAppShell$2;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/GeckoAppShell;->maybeInitScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1427
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1431
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->-$$Nest$sfgetsDisplayId()I

    move-result v1

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    .line 1432
    return-void
.end method
