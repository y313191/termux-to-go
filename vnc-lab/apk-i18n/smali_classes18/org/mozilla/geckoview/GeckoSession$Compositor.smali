.class Lorg/mozilla/geckoview/GeckoSession$Compositor;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Compositor"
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

    .line 331
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    return-void
.end method

.method private getSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 338
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method private notifyCompositorScrollUpdate(Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 427
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorScrollUpdate(Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    .line 428
    return-void
.end method

.method private onCompositorAttached()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 343
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorAttached()V

    .line 344
    return-void
.end method

.method private onCompositorDetached()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 349
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorDetached()V

    .line 350
    return-void
.end method

.method private recvToolbarAnimatorMessage(I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 391
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->handleCompositorMessage(I)V

    .line 392
    return-void
.end method

.method private requestNewSurface()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 396
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmNewSurfaceProvider(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    move-result-object v0

    .line 397
    if-eqz v0, :cond_0

    .line 398
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;->requestNewSurface()V

    goto :goto_0

    .line 400
    :cond_0
    const-string v0, "GeckoSession"

    const-string v1, "Cannot request new Surface: No NewSurfaceProvider set."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    :goto_0
    return-void
.end method

.method private startDragAndDrop(Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 457
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->startDragAndDrop(Landroid/graphics/Bitmap;)V

    .line 458
    return-void
.end method

.method private updateDragImage(Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 462
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->updateDragImage(Landroid/graphics/Bitmap;)V

    .line 463
    return-void
.end method

.method private updateOverscrollOffset(FF)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 437
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->updateOverscrollOffset(FF)V

    .line 438
    return-void
.end method

.method private updateOverscrollVelocity(FF)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 432
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->updateOverscrollVelocity(FF)V

    .line 433
    return-void
.end method


# virtual methods
.method public native attachNPZC(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method

.method protected native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native enableLayerUpdateNotifications(Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "current"
    .end annotation
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 467
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->disposeNative()V

    .line 468
    return-void
.end method

.method public native getMagnifiableSurface()Landroid/view/Surface;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "current"
    .end annotation
.end method

.method public isReady()Z
    .locals 1

    .line 333
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    move-result v0

    return v0
.end method

.method public native notifyMemoryPressure()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native onBoundsChanged(IIII)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onKeyboardHeightChanged(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native onPipModeChanged(Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native onSafeAreaInsetsChanged(IIII)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method

.method native requestScreenPixels(Lorg/mozilla/geckoview/GeckoResult;Landroid/graphics/Bitmap;IIIIII)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "IIIIII)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "current"
    .end annotation
.end method

.method public native sendToolbarAnimatorMessage(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "current"
    .end annotation
.end method

.method public native setDefaultClearColor(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "current"
    .end annotation
.end method

.method public native setDynamicToolbarMaxHeight(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native setFixedBottomOffset(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public setPointerIcon(ILandroid/graphics/Bitmap;FF)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 452
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Compositor;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession;->setPointerIcon(ILandroid/graphics/Bitmap;FF)V

    .line 453
    return-void
.end method

.method public native syncPauseCompositor()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "current"
    .end annotation
.end method

.method public native syncResumeResizeCompositor(IIIILjava/lang/Object;Ljava/lang/Object;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "current"
    .end annotation
.end method
