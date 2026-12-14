.class Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;
.super Ljava/lang/Object;
.source "GeckoViewScrollCaptureCallback.java"

# interfaces
.implements Landroid/view/ScrollCaptureCallback;


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoViewScrollCapture"

.field static final OUTCOME_CANCELED:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final OUTCOME_COMPLETE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final OUTCOME_FAILED:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final OUTCOME_PARTIAL:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_CANCELED_BEFORE:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_CANCELED_INFLIGHT:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_EMPTY_RECT:I = 0x6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_INVALID_SURFACE:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_NO_METRICS:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_OUTSIDE_CONTENT:I = 0x5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_PAINT_ERROR:I = 0x7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final TILE_RESULT_SUCCESS:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field private mCaptureCancellations:I

.field private mCaptureFailures:I

.field private mCaptureGeneration:I

.field private mCapturePending:I

.field private mCaptureSuccesses:I

.field private mCaptureTiles:I

.field private mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

.field mLastCaptureOutcome:I

.field private final mSessionSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$QGiiZP1gOmol87BF9krEQ2EXCs0(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILjava/util/concurrent/atomic/AtomicBoolean;Lorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Landroid/graphics/Rect;Ljava/lang/Void;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->lambda$onScrollCaptureImageRequest$1(ILjava/util/concurrent/atomic/AtomicBoolean;Lorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Landroid/graphics/Rect;Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic $r8$lambda$egONe5vHtGvTimA4Xxkg0fxIJe0(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->lambda$onScrollCaptureStart$1(Ljava/lang/Runnable;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gdf8_nhvFTYJDdkwWdjSWPpxJzc(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->lambda$onScrollCaptureStart$0(Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w9KxMcGiKxT1Djkdz4XC1T48Eac(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->lambda$onScrollCaptureImageRequest$2(ILorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Ljava/lang/Throwable;)V

    return-void
.end method

.method constructor <init>(Ljava/util/function/Supplier;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;)V"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mLastCaptureOutcome:I

    .line 65
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mSessionSupplier:Ljava/util/function/Supplier;

    .line 66
    return-void
.end method

.method static synthetic lambda$onScrollCaptureImageRequest$0(Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 1

    .line 238
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private synthetic lambda$onScrollCaptureImageRequest$1(ILjava/util/concurrent/atomic/AtomicBoolean;Lorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Landroid/graphics/Rect;Ljava/lang/Void;)V
    .locals 0

    .line 246
    iget p6, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureGeneration:I

    if-ne p1, p6, :cond_0

    .line 247
    iget p6, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    add-int/lit8 p6, p6, -0x1

    iput p6, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    .line 249
    :cond_0
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    .line 250
    nop

    .line 253
    if-eqz p2, :cond_1

    const/4 p6, 0x2

    goto :goto_0

    :cond_1
    const/4 p6, 0x0

    .line 250
    :goto_0
    invoke-direct {p0, p3, p1, p6}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->recordTileResult(Lorg/mozilla/geckoview/GeckoSession;II)V

    .line 254
    if-eqz p2, :cond_2

    new-instance p5, Landroid/graphics/Rect;

    invoke-direct {p5}, Landroid/graphics/Rect;-><init>()V

    :cond_2
    invoke-interface {p4, p5}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 255
    return-void
.end method

.method private synthetic lambda$onScrollCaptureImageRequest$2(ILorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Ljava/lang/Throwable;)V
    .locals 0

    .line 257
    iget p4, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureGeneration:I

    if-ne p1, p4, :cond_0

    .line 258
    iget p4, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    add-int/lit8 p4, p4, -0x1

    iput p4, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    .line 260
    :cond_0
    const/4 p4, 0x7

    invoke-direct {p0, p2, p1, p4}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->recordTileResult(Lorg/mozilla/geckoview/GeckoSession;II)V

    .line 261
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    invoke-interface {p3, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 262
    return-void
.end method

.method private synthetic lambda$onScrollCaptureStart$0(Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)V
    .locals 0

    .line 294
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    .line 295
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 296
    return-void
.end method

.method private synthetic lambda$onScrollCaptureStart$1(Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    .locals 0

    .line 298
    const/4 p2, 0x0

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    .line 299
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 300
    return-void
.end method

.method private recordCaptureOutcome()V
    .locals 3

    .line 111
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureTiles:I

    if-nez v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    if-nez v0, :cond_0

    .line 112
    return-void

    .line 115
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    if-gtz v0, :cond_4

    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureCancellations:I

    if-lez v0, :cond_1

    goto :goto_0

    .line 119
    :cond_1
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureSuccesses:I

    if-lez v0, :cond_3

    .line 120
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureFailures:I

    if-lez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    .line 122
    :cond_3
    const/4 v0, 0x2

    goto :goto_1

    .line 118
    :cond_4
    :goto_0
    const/4 v0, 0x3

    .line 124
    :goto_1
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mLastCaptureOutcome:I

    .line 125
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mSessionSupplier:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoSession;

    .line 126
    if-eqz v1, :cond_5

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v2, :cond_5

    .line 127
    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->recordScrollCaptureOutcome(I)V

    .line 129
    :cond_5
    return-void
.end method

.method private recordTileResult(Lorg/mozilla/geckoview/GeckoSession;II)V
    .locals 1

    .line 71
    if-eqz p1, :cond_0

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_0

    .line 72
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {p1, p3}, Lorg/mozilla/geckoview/GeckoSession$Window;->recordScrollCaptureTileResult(I)V

    .line 76
    :cond_0
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureGeneration:I

    if-eq p2, p1, :cond_1

    .line 77
    return-void

    .line 79
    :cond_1
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureTiles:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureTiles:I

    .line 80
    packed-switch p3, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 91
    :pswitch_1
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureFailures:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureFailures:I

    .line 92
    goto :goto_0

    .line 86
    :pswitch_2
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureCancellations:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureCancellations:I

    .line 87
    goto :goto_0

    .line 82
    :pswitch_3
    iget p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureSuccesses:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureSuccesses:I

    .line 83
    nop

    .line 98
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private resetCaptureTally()V
    .locals 1

    .line 101
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureTiles:I

    .line 102
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureSuccesses:I

    .line 103
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureFailures:I

    .line 104
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureCancellations:I

    .line 105
    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    .line 106
    iget v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureGeneration:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureGeneration:I

    .line 107
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mLastCaptureOutcome:I

    .line 108
    return-void
.end method


# virtual methods
.method public onScrollCaptureEnd(Ljava/lang/Runnable;)V
    .locals 1

    .line 133
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->recordCaptureOutcome()V

    .line 134
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    .line 135
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 136
    return-void
.end method

.method public onScrollCaptureImageRequest(Landroid/view/ScrollCaptureSession;Landroid/os/CancellationSignal;Landroid/graphics/Rect;Ljava/util/function/Consumer;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ScrollCaptureSession;",
            "Landroid/os/CancellationSignal;",
            "Landroid/graphics/Rect;",
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Rect;",
            ">;)V"
        }
    .end annotation

    .line 144
    move-object/from16 v7, p0

    move-object/from16 v0, p3

    move-object/from16 v8, p4

    iget-object v1, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mSessionSupplier:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lorg/mozilla/geckoview/GeckoSession;

    .line 145
    iget v10, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCaptureGeneration:I

    .line 146
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScrollCaptureSession;->getSurface()Landroid/view/Surface;

    move-result-object v13

    .line 147
    iget-object v1, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    iget-object v1, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    iget v1, v1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->devicePixelRatio:F

    .line 148
    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result v3

    .line 149
    const-string v4, "GeckoViewScrollCapture"

    const/4 v6, 0x0

    if-nez v3, :cond_6

    iget-object v11, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    if-eqz v11, :cond_6

    if-eqz v9, :cond_6

    iget-object v11, v9, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v11, :cond_6

    if-eqz v13, :cond_6

    .line 154
    invoke-virtual {v13}, Landroid/view/Surface;->isValid()Z

    move-result v11

    if-eqz v11, :cond_5

    cmpg-float v11, v1, v2

    if-gtz v11, :cond_1

    move v5, v6

    const/4 v6, 0x1

    goto/16 :goto_2

    .line 179
    :cond_1
    iget-object v2, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    iget v2, v2, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->width:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 180
    iget-object v3, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    iget v3, v3, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->height:I

    int-to-float v3, v3

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 181
    iget-object v11, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    iget v11, v11, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->scrollX:F

    mul-float/2addr v11, v1

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 182
    iget-object v12, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    iget v12, v12, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->scrollY:F

    mul-float/2addr v12, v1

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 184
    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 185
    invoke-virtual {v14, v11, v12}, Landroid/graphics/Rect;->offset(II)V

    .line 186
    invoke-virtual {v14, v6, v6, v2, v3}, Landroid/graphics/Rect;->intersect(IIII)Z

    move-result v15

    const-string v5, "x"

    if-nez v15, :cond_2

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onScrollCaptureImageRequest declined: captureArea "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " maps outside content "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " at scroll ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    const/4 v0, 0x5

    invoke-direct {v7, v9, v10, v0}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->recordTileResult(Lorg/mozilla/geckoview/GeckoSession;II)V

    .line 201
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-interface {v8, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 202
    return-void

    .line 208
    :cond_2
    iget v0, v14, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    div-float/2addr v0, v1

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v0, v2

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 209
    iget v2, v14, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 210
    iget-object v2, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    iget v2, v2, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->width:I

    iget v3, v14, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    float-to-double v6, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 211
    move-object/from16 v7, p0

    iget-object v3, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    iget v3, v3, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->height:I

    iget v6, v14, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    div-float/2addr v6, v1

    move-object/from16 v18, v4

    move-object v14, v5

    float-to-double v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 212
    sub-int/2addr v2, v0

    .line 213
    sub-int/2addr v3, v15

    .line 214
    if-lez v2, :cond_4

    if-gtz v3, :cond_3

    goto/16 :goto_1

    .line 226
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/ScrollCaptureSession;->getScrollBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 227
    int-to-float v5, v0

    mul-float/2addr v5, v1

    float-to-int v5, v5

    sub-int/2addr v5, v11

    .line 228
    int-to-float v6, v15

    mul-float/2addr v6, v1

    float-to-int v6, v6

    sub-int/2addr v6, v12

    .line 229
    int-to-float v11, v2

    mul-float/2addr v11, v1

    float-to-int v11, v11

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 230
    int-to-float v12, v3

    mul-float/2addr v12, v1

    float-to-int v12, v12

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-static {v12, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 231
    new-instance v14, Landroid/graphics/Rect;

    add-int/2addr v11, v5

    add-int/2addr v4, v6

    invoke-direct {v14, v5, v6, v11, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 237
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 238
    new-instance v5, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    move-object/from16 v6, p2

    invoke-virtual {v6, v5}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 240
    iget v5, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    iput v5, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mCapturePending:I

    .line 241
    new-instance v6, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v6}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 242
    iget-object v11, v9, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v12, v6

    move-object/from16 v19, v14

    move v14, v0

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v1

    invoke-virtual/range {v11 .. v18}, Lorg/mozilla/geckoview/GeckoSession$Window;->requestRegionToSurface(Lorg/mozilla/geckoview/GeckoResult;Landroid/view/Surface;IIIIF)V

    .line 244
    new-instance v11, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;

    move-object v0, v11

    move-object/from16 v1, p0

    move v2, v10

    move-object v3, v4

    move-object v4, v9

    move-object/from16 v5, p4

    move-object/from16 v6, v19

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILjava/util/concurrent/atomic/AtomicBoolean;Lorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Landroid/graphics/Rect;)V

    new-instance v0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;

    invoke-direct {v0, v7, v10, v9, v8}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;)V

    invoke-virtual {v12, v11, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 263
    return-void

    .line 215
    :cond_4
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onScrollCaptureImageRequest declined: empty CSS rect "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object v1, v14

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v4, v18

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const/4 v0, 0x6

    invoke-direct {v7, v9, v10, v0}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->recordTileResult(Lorg/mozilla/geckoview/GeckoSession;II)V

    .line 219
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-interface {v8, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 220
    return-void

    .line 154
    :cond_5
    move v5, v6

    const/4 v6, 0x1

    goto :goto_2

    .line 149
    :cond_6
    move v5, v6

    const/4 v6, 0x1

    .line 156
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onScrollCaptureImageRequest declined: canceled="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " metrics="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v11, v7, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mContentMetrics:Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    if-eqz v11, :cond_7

    move v11, v6

    goto :goto_3

    :cond_7
    move v11, v5

    :goto_3
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " session="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v9, :cond_8

    move v11, v6

    goto :goto_4

    :cond_8
    move v11, v5

    :goto_4
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " window="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v9, :cond_9

    iget-object v11, v9, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v11, :cond_9

    move v11, v6

    goto :goto_5

    :cond_9
    move v11, v5

    :goto_5
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, " surfaceValid="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v13, :cond_a

    .line 167
    invoke-virtual {v13}, Landroid/view/Surface;->isValid()Z

    move-result v11

    if-eqz v11, :cond_a

    move v5, v6

    goto :goto_6

    :cond_a
    nop

    :goto_6
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " dpr="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 156
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    if-eqz v3, :cond_b

    .line 172
    move v5, v6

    goto :goto_7

    .line 173
    :cond_b
    cmpg-float v0, v1, v2

    if-gtz v0, :cond_c

    const/4 v5, 0x3

    goto :goto_7

    :cond_c
    const/4 v5, 0x4

    .line 174
    :goto_7
    invoke-direct {v7, v9, v10, v5}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->recordTileResult(Lorg/mozilla/geckoview/GeckoSession;II)V

    .line 175
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-interface {v8, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 176
    return-void
.end method

.method public onScrollCaptureSearch(Landroid/os/CancellationSignal;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/CancellationSignal;",
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Rect;",
            ">;)V"
        }
    .end annotation

    .line 269
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mSessionSupplier:Ljava/util/function/Supplier;

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    .line 271
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 272
    if-eqz p1, :cond_0

    .line 273
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 275
    :cond_0
    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 276
    return-void
.end method

.method public onScrollCaptureStart(Landroid/view/ScrollCaptureSession;Landroid/os/CancellationSignal;Ljava/lang/Runnable;)V
    .locals 1

    .line 283
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->resetCaptureTally()V

    .line 284
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->mSessionSupplier:Ljava/util/function/Supplier;

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    .line 285
    invoke-virtual {p2}, Landroid/os/CancellationSignal;->isCanceled()Z

    move-result p2

    if-nez p2, :cond_1

    if-eqz p1, :cond_1

    iget-object p2, p1, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-nez p2, :cond_0

    goto :goto_0

    .line 290
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p2}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 291
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;-><init>()V

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->requestContentMetrics(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)V

    .line 292
    new-instance p1, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0, p3}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;Ljava/lang/Runnable;)V

    new-instance v0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p3}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;Ljava/lang/Runnable;)V

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 301
    return-void

    .line 286
    :cond_1
    :goto_0
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 287
    return-void
.end method
