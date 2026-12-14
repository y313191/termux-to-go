.class Lorg/mozilla/geckoview/GeckoSession$1;
.super Ljava/lang/Object;
.source "GeckoSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$1;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 127
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$1;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmCompositorReady(Lorg/mozilla/geckoview/GeckoSession;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$1;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->notifyMemoryPressure()V

    .line 130
    :cond_0
    return-void
.end method
