.class Lorg/mozilla/gecko/GeckoScreenChangeListener$1;
.super Ljava/lang/Object;
.source "GeckoScreenChangeListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/GeckoScreenChangeListener;->onDisplayChanged(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/GeckoScreenChangeListener;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/GeckoScreenChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoScreenChangeListener$1;->this$0:Lorg/mozilla/gecko/GeckoScreenChangeListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 53
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    return-void

    .line 57
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V

    .line 58
    return-void
.end method
