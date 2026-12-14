.class Lorg/mozilla/geckoview/GeckoView$4;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoView;->requestNewSurface()V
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

    .line 1394
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1397
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1398
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$4;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->-$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1399
    return-void
.end method
