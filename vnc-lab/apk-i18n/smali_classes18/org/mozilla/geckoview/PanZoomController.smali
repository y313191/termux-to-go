.class public Lorg/mozilla/geckoview/PanZoomController;
.super Ljava/lang/Object;
.source "PanZoomController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;,
        Lorg/mozilla/geckoview/PanZoomController$MotionEventData;,
        Lorg/mozilla/geckoview/PanZoomController$NativeProvider;,
        Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;,
        Lorg/mozilla/geckoview/PanZoomController$PointerInfo;,
        Lorg/mozilla/geckoview/PanZoomController$OverscrollDirections;,
        Lorg/mozilla/geckoview/PanZoomController$ScrollableDirections;,
        Lorg/mozilla/geckoview/PanZoomController$InputResult;,
        Lorg/mozilla/geckoview/PanZoomController$ScrollBehaviorType;
    }
.end annotation


# static fields
.field private static final EVENT_SOURCE_MOTION:I = 0x1

.field private static final EVENT_SOURCE_MOUSE:I = 0x2

.field private static final EVENT_SOURCE_SCROLL:I = 0x0

.field public static final INPUT_RESULT_HANDLED:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_HANDLED_CONTENT:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_IGNORED:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final INPUT_RESULT_UNHANDLED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoNPZC"

.field public static final OVERSCROLL_FLAG_HORIZONTAL:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final OVERSCROLL_FLAG_NONE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final OVERSCROLL_FLAG_VERTICAL:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_BOTTOM:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_LEFT:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_NONE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_RIGHT:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLLABLE_FLAG_TOP:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field public static final SCROLL_BEHAVIOR_AUTO:I = 0x1

.field public static final SCROLL_BEHAVIOR_SMOOTH:I

.field private static sTreatMouseAsTouch:Ljava/lang/Boolean;


# instance fields
.field private mAttached:Z

.field private mLastDownTime:J

.field final mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

.field private mPointerScrollFactor:F

.field private mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

.field private mQueuedEvents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroid/view/MotionEvent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mSynthesizedEvent:Z

.field private final mTempRect:Landroid/graphics/Rect;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAttached(Lorg/mozilla/geckoview/PanZoomController;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmAttached(Lorg/mozilla/geckoview/PanZoomController;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$menableEventQueue(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->enableEventQueue()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mflushEventQueue(Lorg/mozilla/geckoview/PanZoomController;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->flushEventQueue()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msynthesizeNativePointer(Lorg/mozilla/geckoview/PanZoomController;IIIIIDII)V
    .locals 0

    invoke-direct/range {p0 .. p9}, Lorg/mozilla/geckoview/PanZoomController;->synthesizeNativePointer(IIIIIDII)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 44
    const/4 v0, 0x0

    sput-object v0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 492
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    .line 49
    const/high16 v0, 0x42800000    # 64.0f

    iput v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    .line 219
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 385
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;-><init>(Lorg/mozilla/geckoview/PanZoomController;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 493
    iput-object p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 494
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->enableEventQueue()V

    .line 495
    return-void
.end method

.method private buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 4

    .line 1013
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 1014
    const-string v1, "widthValue"

    invoke-virtual {p1}, Lorg/mozilla/geckoview/ScreenLength;->getValue()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putDouble(Ljava/lang/String;D)V

    .line 1015
    const-string v1, "widthType"

    invoke-virtual {p1}, Lorg/mozilla/geckoview/ScreenLength;->getType()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 1016
    const-string p1, "heightValue"

    invoke-virtual {p2}, Lorg/mozilla/geckoview/ScreenLength;->getValue()D

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putDouble(Ljava/lang/String;D)V

    .line 1017
    const-string p1, "heightType"

    invoke-virtual {p2}, Lorg/mozilla/geckoview/ScreenLength;->getType()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 1018
    const-string p1, "behavior"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 1019
    return-object v0
.end method

.method private enableEventQueue()V
    .locals 2

    .line 667
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 670
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 671
    return-void

    .line 668
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already have an event queue"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private flushEventQueue()V
    .locals 3

    .line 674
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 675
    return-void

    .line 678
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 679
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    .line 680
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 681
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 689
    :pswitch_0
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    goto :goto_1

    .line 683
    :pswitch_1
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    .line 684
    goto :goto_1

    .line 686
    :pswitch_2
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/PanZoomController;->handleScrollEvent(Landroid/view/MotionEvent;)I

    .line 687
    nop

    .line 692
    :goto_1
    goto :goto_0

    .line 693
    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleMotionEvent(Landroid/view/MotionEvent;)V
    .locals 1

    .line 388
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 389
    return-void
.end method

.method private handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;)V"
        }
    .end annotation

    .line 393
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 394
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/Pair;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v4, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 395
    if-eqz p2, :cond_0

    .line 396
    new-instance p1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    invoke-direct {p1, v3, v1, v1}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 400
    :cond_0
    return-void

    .line 403
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 405
    if-nez v0, :cond_2

    .line 406
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    goto :goto_0

    .line 407
    :cond_2
    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_4

    .line 408
    if-eqz p2, :cond_3

    .line 409
    new-instance p1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    invoke-direct {p1, v1, v1, v1}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 413
    :cond_3
    return-void

    .line 416
    :cond_4
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 417
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    .line 422
    iget-boolean v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    if-nez v2, :cond_5

    .line 423
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    float-to-int v3, v0

    float-to-int v4, v1

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSession;->onScreenOriginChanged(II)V

    .line 426
    :cond_5
    new-instance v2, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;

    invoke-direct {v2, p1}, Lorg/mozilla/geckoview/PanZoomController$MotionEventData;-><init>(Landroid/view/MotionEvent;)V

    .line 427
    iget-object p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-static {p1, v2, v0, v1, p2}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleMotionEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Lorg/mozilla/geckoview/PanZoomController$MotionEventData;FFLorg/mozilla/geckoview/GeckoResult;)V

    .line 428
    return-void
.end method

.method private handleMouseEvent(Landroid/view/MotionEvent;)I
    .locals 13

    .line 458
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 459
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/Pair;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 460
    return v1

    .line 463
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 465
    if-gtz v0, :cond_1

    .line 466
    return v1

    .line 469
    :cond_1
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 470
    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 473
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 474
    iget v2, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    sub-float v9, v2, v3

    .line 475
    iget v0, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    sub-float v10, v0, v2

    .line 477
    iget-object v4, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 478
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v5

    .line 479
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v6

    .line 480
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v8

    .line 483
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v11

    .line 484
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v12

    .line 477
    invoke-static/range {v4 .. v12}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleMouseEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJIFFII)I

    move-result p1

    return p1
.end method

.method private handleScrollEvent(Landroid/view/MotionEvent;)I
    .locals 11

    .line 431
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 432
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mQueuedEvents:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/Pair;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v2, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 433
    const/4 p1, 0x1

    return p1

    .line 436
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 438
    if-gtz v0, :cond_1

    .line 439
    return v1

    .line 442
    :cond_1
    new-instance v0, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v0}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 443
    invoke-virtual {p1, v1, v0}, Landroid/view/MotionEvent;->getPointerCoords(ILandroid/view/MotionEvent$PointerCoords;)V

    .line 446
    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 447
    iget v1, v0, Landroid/view/MotionEvent$PointerCoords;->x:F

    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float v7, v1, v2

    .line 448
    iget v0, v0, Landroid/view/MotionEvent$PointerCoords;->y:F

    iget-object v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    sub-float v8, v0, v1

    .line 450
    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    mul-float v9, v0, v1

    .line 451
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    iget v1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    mul-float v10, v0, v1

    .line 453
    iget-object v3, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 454
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v6

    .line 453
    invoke-static/range {v3 .. v10}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleScrollEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;JIFFFF)I

    move-result p1

    return p1
.end method

.method private mayTouchpadScroll(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 538
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 539
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    .line 541
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    const/4 p1, 0x2

    if-eq v0, p1, :cond_0

    if-eq v0, v1, :cond_0

    const/4 p1, 0x3

    if-ne v0, p1, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 539
    :goto_0
    return v1
.end method

.method private synthesizeNativePointer(IIIIIDII)V
    .locals 24

    .line 821
    move-object/from16 v0, p0

    move/from16 v15, p1

    move/from16 v1, p2

    iget-object v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    if-nez v2, :cond_0

    .line 822
    new-instance v2, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-direct {v2}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;-><init>()V

    iput-object v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 826
    :cond_0
    iget-object v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerIndex(I)I

    move-result v2

    .line 829
    nop

    .line 830
    const-string v3, "GeckoNPZC"

    const/4 v4, 0x2

    const/4 v14, 0x0

    const/4 v13, 0x1

    packed-switch p3, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 868
    :pswitch_1
    if-gez v2, :cond_1

    .line 873
    iget-object v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-virtual {v2, v1, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->addPointer(II)I

    move-result v2

    move/from16 v12, p3

    move v11, v2

    goto :goto_1

    .line 876
    :cond_1
    move v11, v2

    move v12, v4

    goto :goto_1

    .line 832
    :pswitch_2
    if-gez v2, :cond_2

    .line 833
    const-string v1, "Pointer-up for invalid pointer"

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 834
    return-void

    .line 836
    :cond_2
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v13, :cond_6

    .line 838
    move v11, v2

    move v12, v13

    goto :goto_1

    .line 850
    :pswitch_3
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v3

    .line 851
    if-eqz v3, :cond_3

    .line 852
    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    .line 854
    :cond_3
    if-gez v2, :cond_5

    .line 856
    iget-object v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-virtual {v2, v1, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->addPointer(II)I

    move-result v2

    .line 857
    if-nez v2, :cond_4

    .line 859
    nop

    .line 860
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->downTime:J

    move v11, v2

    move v12, v14

    goto :goto_1

    .line 857
    :cond_4
    move/from16 v12, p3

    move v11, v2

    goto :goto_1

    .line 864
    :cond_5
    nop

    .line 866
    move v11, v2

    move v12, v4

    goto :goto_1

    .line 842
    :pswitch_4
    if-gez v2, :cond_6

    .line 843
    const-string v1, "Pointer-cancel for invalid pointer"

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    return-void

    .line 882
    :cond_6
    :goto_0
    move/from16 v12, p3

    move v11, v2

    :goto_1
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 883
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    add-int v1, p4, v1

    .line 884
    iget-object v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mTempRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int v2, p5, v2

    .line 887
    iget-object v3, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-object v3, v3, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;

    .line 888
    iput v1, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceX:I

    .line 889
    iput v2, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->surfaceY:I

    .line 890
    move-wide/from16 v1, p6

    iput-wide v1, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->pressure:D

    .line 891
    move/from16 v1, p8

    iput v1, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->orientation:I

    .line 892
    const/16 v1, 0x2002

    if-ne v15, v1, :cond_9

    .line 893
    if-eqz v12, :cond_8

    if-ne v12, v4, :cond_7

    goto :goto_2

    .line 895
    :cond_7
    if-ne v12, v13, :cond_9

    .line 896
    iget v1, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    and-int v1, v1, p9

    iput v1, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    goto :goto_3

    .line 894
    :cond_8
    :goto_2
    iget v1, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    or-int v1, v1, p9

    iput v1, v3, Lorg/mozilla/geckoview/PanZoomController$PointerInfo;->buttonState:I

    .line 901
    :cond_9
    :goto_3
    nop

    .line 902
    const/4 v1, 0x5

    const/4 v10, 0x6

    if-eq v12, v1, :cond_b

    if-ne v12, v10, :cond_a

    goto :goto_4

    :cond_a
    move v1, v14

    goto :goto_5

    .line 906
    :cond_b
    :goto_4
    shl-int/lit8 v1, v11, 0x8

    .line 907
    const v2, 0xff00

    and-int/2addr v1, v2

    .line 909
    :goto_5
    and-int/lit16 v2, v12, 0xff

    or-int v5, v1, v2

    .line 910
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-wide v1, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->downTime:J

    .line 913
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-object v6, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 915
    invoke-virtual {v6, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCount(I)I

    move-result v6

    iget-object v7, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 916
    invoke-virtual {v7, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerProperties(I)[Landroid/view/MotionEvent$PointerProperties;

    move-result-object v7

    iget-object v8, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 917
    invoke-virtual {v8, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerCoords(I)[Landroid/view/MotionEvent$PointerCoords;

    move-result-object v8

    iget-object v9, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    .line 919
    invoke-virtual {v9, v15}, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->getPointerButtonState(I)I

    move-result v16

    .line 911
    const/4 v9, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v10, v16

    move/from16 v22, v11

    move/from16 v11, v17

    move/from16 v23, v12

    move/from16 v12, v18

    move/from16 v13, v19

    move/from16 v14, v20

    move/from16 v15, p1

    move/from16 v16, v21

    invoke-static/range {v1 .. v16}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v1

    .line 927
    const/4 v2, 0x1

    iput-boolean v2, v0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 928
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 929
    const/4 v1, 0x0

    iput-boolean v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mSynthesizedEvent:Z

    .line 932
    move/from16 v4, v23

    const/4 v1, 0x6

    if-eq v4, v1, :cond_c

    if-eq v4, v2, :cond_c

    const/4 v1, 0x3

    if-eq v4, v1, :cond_c

    const/4 v1, 0x7

    if-ne v4, v1, :cond_d

    .line 936
    :cond_c
    iget-object v1, v0, Lorg/mozilla/geckoview/PanZoomController;->mPointerState:Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;

    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController$SynthesizedEventState;->pointers:Ljava/util/ArrayList;

    move/from16 v2, v22

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 938
    :cond_d
    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private treatMouseAsTouch()Z
    .locals 3

    .line 498
    sget-object v0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    if-nez v0, :cond_2

    .line 499
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 500
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 502
    return v1

    .line 504
    :cond_0
    const-string v2, "uimode"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/UiModeManager;

    .line 506
    invoke-virtual {v0}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    .line 509
    :cond_2
    sget-object v0, Lorg/mozilla/geckoview/PanZoomController;->sTreatMouseAsTouch:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected finalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 610
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$msetAttached(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V

    .line 611
    return-void
.end method

.method public getScrollFactor()F
    .locals 1

    .line 529
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 530
    iget v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    return v0
.end method

.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 9

    .line 646
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 648
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 650
    return v1

    .line 653
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->onDragEvent(Landroid/view/DragEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 654
    return v1

    .line 657
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    .line 658
    invoke-virtual {p1}, Landroid/view/DragEvent;->getAction()I

    move-result v3

    .line 659
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 660
    invoke-static {}, Lorg/mozilla/gecko/GeckoDragAndDrop;->getLocationX()F

    move-result v6

    .line 661
    invoke-static {}, Lorg/mozilla/gecko/GeckoDragAndDrop;->getLocationY()F

    move-result v7

    .line 662
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->createDropData(Landroid/view/DragEvent;)Lorg/mozilla/gecko/GeckoDragAndDrop$DropData;

    move-result-object v8

    .line 657
    invoke-static/range {v2 .. v8}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mhandleDragEvent(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;IJFFLorg/mozilla/gecko/GeckoDragAndDrop$DropData;)V

    .line 663
    const/4 p1, 0x1

    return p1
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 4

    .line 620
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 622
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 623
    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    .line 624
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 625
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mLastDownTime:J

    goto :goto_0

    .line 626
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v0

    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 627
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v0

    invoke-static {v0}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/InputDevice;->getSources()I

    move-result v0

    const v1, 0x100008

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_1

    .line 629
    return-void

    .line 631
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleScrollEvent(Landroid/view/MotionEvent;)I

    goto :goto_1

    .line 632
    :cond_2
    const/4 v1, 0x7

    if-eq v0, v1, :cond_3

    const/16 v1, 0x9

    if-eq v0, v1, :cond_3

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    .line 635
    :cond_3
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    .line 637
    :cond_4
    :goto_1
    return-void
.end method

.method public onMouseEvent(Landroid/view/MotionEvent;)V
    .locals 2

    .line 600
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 602
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 603
    return-void

    .line 605
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    .line 606
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 2

    .line 554
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 556
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->treatMouseAsTouch()Z

    move-result v0

    if-nez v0, :cond_0

    .line 557
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 558
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->mayTouchpadScroll(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 559
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    .line 560
    return-void

    .line 562
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;)V

    .line 563
    return-void
.end method

.method public onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;"
        }
    .end annotation

    .line 578
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 580
    invoke-direct {p0}, Lorg/mozilla/geckoview/PanZoomController;->treatMouseAsTouch()Z

    move-result v0

    if-nez v0, :cond_0

    .line 581
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 582
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->mayTouchpadScroll(Landroid/view/MotionEvent;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 583
    new-instance v1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    .line 585
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PanZoomController;->handleMouseEvent(Landroid/view/MotionEvent;)I

    move-result p1

    invoke-direct {v1, p1, v0, v0}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    .line 583
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 588
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 589
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/PanZoomController;->handleMotionEvent(Landroid/view/MotionEvent;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 590
    return-object v0
.end method

.method public scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V
    .locals 1

    .line 949
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 950
    return-void
.end method

.method public scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V
    .locals 0

    .line 965
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PanZoomController;->buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 966
    iget-object p2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string p3, "GeckoView:ScrollBy"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 967
    return-void
.end method

.method public scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;)V
    .locals 1

    .line 977
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 978
    return-void
.end method

.method public scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V
    .locals 0

    .line 993
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PanZoomController;->buildScrollMessage(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 994
    iget-object p2, p0, Lorg/mozilla/geckoview/PanZoomController;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p2

    const-string p3, "GeckoView:ScrollTo"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 995
    return-void
.end method

.method public scrollToBottom()V
    .locals 3

    .line 1006
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v0

    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->bottom()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 1007
    return-void
.end method

.method public scrollToTop()V
    .locals 3

    .line 1000
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v0

    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->top()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/geckoview/PanZoomController;->scrollTo(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 1001
    return-void
.end method

.method public setIsLongpressEnabled(Z)V
    .locals 1

    .line 701
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 703
    iget-boolean v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mAttached:Z

    if-eqz v0, :cond_0

    .line 704
    iget-object v0, p0, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/PanZoomController$NativeProvider;->-$$Nest$mnativeSetIsLongpressEnabled(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;Z)V

    .line 706
    :cond_0
    return-void
.end method

.method public setScrollFactor(F)V
    .locals 0

    .line 519
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 520
    iput p1, p0, Lorg/mozilla/geckoview/PanZoomController;->mPointerScrollFactor:F

    .line 521
    return-void
.end method
