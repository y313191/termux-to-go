.class Lorg/mozilla/geckoview/GeckoView$2;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 609
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$2;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 612
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$2;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->postInvalidateOnAnimation()V

    .line 613
    return-void
.end method
