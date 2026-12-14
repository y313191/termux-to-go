.class final Lorg/mozilla/geckoview/PanZoomController$NativeProvider;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PanZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "NativeProvider"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/PanZoomController;


# direct methods
.method static bridge synthetic -$$Nest$mhandleDragEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleDragEvent(IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleMotionEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleMotionEvent(Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleMouseEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJIFFII)I
    .locals 0

    invoke-direct/range {p0 .. p8}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleMouseEvent(IJIFFII)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleScrollEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;JIFFFF)I
    .locals 0

    invoke-direct/range {p0 .. p7}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->handleScrollEvent(JIFFFF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnativeSetIsLongpressEnabled(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->nativeSetIsLongpressEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAttached(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->setAttached(Z)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    return-void
.end method

.method private native handleDragEvent(IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private native handleMotionEvent(Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/PanZoomController$MotionEventData;",
            "FF",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private native handleMouseEvent(IJIFFII)I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private native handleScrollEvent(JIFFFF)I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private native nativeSetIsLongpressEnabled(Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "SetIsLongpressEnabled"
    .end annotation
.end method

.method private setAttached(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 375
    if-eqz p1, :cond_0

    .line 376
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->-$$Nest$fputmAttached(Lorg/mozilla/geckoview/PanZoomController;Z)V

    .line 377
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    invoke-static {p1}, Lorg/mozilla/geckoview/PanZoomController;->-$$Nest$mflushEventQueue(Lorg/mozilla/geckoview/PanZoomController;)V

    goto :goto_0

    .line 378
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    invoke-static {p1}, Lorg/mozilla/geckoview/PanZoomController;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/PanZoomController;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 379
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->-$$Nest$fputmAttached(Lorg/mozilla/geckoview/PanZoomController;Z)V

    .line 380
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    invoke-static {p1}, Lorg/mozilla/geckoview/PanZoomController;->-$$Nest$menableEventQueue(Lorg/mozilla/geckoview/PanZoomController;)V

    .line 382
    :cond_1
    :goto_0
    return-void
.end method

.method private synthesizeNativeMouseEvent(IIII)V
    .locals 10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 362
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v1, 0x2002

    const v2, 0x186a0

    move v3, p1

    move v4, p2

    move v5, p3

    move v9, p4

    invoke-static/range {v0 .. v9}, Lorg/mozilla/geckoview/PanZoomController;->-$$Nest$msynthesizeNativePointer(Lorg/mozilla/geckoview/PanZoomController;IIIIIDII)V

    .line 371
    return-void
.end method

.method private synthesizeNativeTouchPoint(IIIIDI)V
    .locals 11
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 345
    const v0, 0x186a0

    move v3, p1

    if-eq v3, v0, :cond_0

    .line 348
    move-object v0, p0

    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->this$0:Lorg/mozilla/geckoview/PanZoomController;

    const/16 v2, 0x1002

    const/4 v10, 0x0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-wide/from16 v7, p5

    move/from16 v9, p7

    invoke-static/range {v1 .. v10}, Lorg/mozilla/geckoview/PanZoomController;->-$$Nest$msynthesizeNativePointer(Lorg/mozilla/geckoview/PanZoomController;IIIIIDII)V

    .line 357
    return-void

    .line 346
    :cond_0
    move-object v0, p0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Pointer ID reserved for mouse"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method protected disposeNative()V
    .locals 1

    .line 312
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
