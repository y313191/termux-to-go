.class public final Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
.super Ljava/lang/Object;
.source "GeckoDisplay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoDisplay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenshotBuilder"
.end annotation


# static fields
.field private static final ASPECT:I = 0x2

.field private static final FULL:I = 0x3

.field private static final NONE:I = 0x0

.field private static final RECYCLE:I = 0x4

.field private static final SCALE:I = 0x1


# instance fields
.field private mAspectPreservingWidth:I

.field private mOffsetX:I

.field private mOffsetY:I

.field private mOutHeight:I

.field private mOutWidth:I

.field private mRecycle:Landroid/graphics/Bitmap;

.field private mScale:F

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mSizeType:I

.field private mSrcHeight:I

.field private mSrcWidth:I


# direct methods
.method public static synthetic $r8$lambda$qpYZ9QZshy8NgPi21_vQ6y-Abkw(Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->lambda$captureFullPage$0(Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 361
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 362
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    .line 363
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 364
    return-void
.end method

.method private checkAndSetSizeType(I)V
    .locals 1

    .line 401
    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    if-nez v0, :cond_0

    .line 404
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    .line 405
    return-void

    .line 402
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Size has already been set."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private synthetic lambda$captureFullPage$0(Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 565
    iget v0, p1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->devicePixelRatio:F

    .line 574
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    if-eqz v1, :cond_1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    if-nez v1, :cond_0

    goto :goto_0

    .line 582
    :cond_0
    iget p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    int-to-float p1, p1

    div-float/2addr p1, v0

    float-to-int p1, p1

    .line 583
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    int-to-float v1, v1

    div-float/2addr v1, v0

    float-to-int v1, v1

    .line 584
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    int-to-float v2, v2

    div-float/2addr v2, v0

    float-to-int v2, v2

    .line 585
    iget v3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    int-to-float v3, v3

    div-float/2addr v3, v0

    float-to-int v3, v3

    .line 586
    iget v4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 587
    iget v5, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    move v9, p1

    move v10, v1

    move v11, v2

    move v12, v3

    goto :goto_1

    .line 575
    :cond_1
    :goto_0
    nop

    .line 576
    nop

    .line 577
    iget v2, p1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->width:I

    .line 578
    iget v3, p1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->height:I

    .line 579
    iget v1, p1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->width:I

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v4, v1

    .line 580
    iget p1, p1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;->height:I

    int-to-float p1, p1

    mul-float/2addr p1, v0

    float-to-int v5, p1

    const/4 p1, 0x0

    move v9, p1

    move v10, v9

    move v11, v2

    move v12, v3

    .line 590
    :goto_1
    iget p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 591
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 592
    nop

    .line 594
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    const/high16 v3, 0x7fc00000    # Float.NaN

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    move v4, p1

    move v5, v1

    move v0, v3

    goto :goto_2

    .line 609
    :pswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    if-nez p1, :cond_2

    .line 610
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Bitmap to recycle is null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 613
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    .line 614
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    move v0, v3

    goto :goto_2

    .line 605
    :pswitch_2
    iget p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    .line 606
    int-to-double v0, v5

    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    int-to-double v5, v2

    int-to-double v7, v4

    div-double/2addr v5, v7

    mul-double/2addr v0, v5

    double-to-int v5, v0

    .line 607
    move v4, p1

    move v0, v3

    goto :goto_2

    .line 601
    :pswitch_3
    int-to-float p1, v4

    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    mul-float/2addr p1, v0

    float-to-int v4, p1

    .line 602
    int-to-float p1, v5

    iget v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    mul-float/2addr p1, v0

    float-to-int v5, p1

    .line 603
    move v0, v3

    goto :goto_2

    .line 596
    :pswitch_4
    nop

    .line 597
    nop

    .line 598
    nop

    .line 599
    nop

    .line 619
    :goto_2
    if-lez v4, :cond_9

    if-lez v5, :cond_9

    if-lez v11, :cond_9

    if-gtz v12, :cond_3

    goto/16 :goto_6

    .line 623
    :cond_3
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 627
    int-to-float p1, v4

    int-to-float v0, v11

    div-float/2addr p1, v0

    int-to-float v0, v5

    int-to-float v1, v12

    div-float/2addr v0, v1

    .line 628
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    move v13, p1

    goto :goto_3

    .line 623
    :cond_4
    move v13, v0

    .line 632
    :goto_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    if-nez p1, :cond_7

    .line 634
    :try_start_0
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 641
    move-object v8, p1

    goto :goto_5

    .line 635
    :catchall_0
    move-exception p1

    .line 636
    instance-of v0, p1, Ljava/lang/NullPointerException;

    if-nez v0, :cond_6

    instance-of v0, p1, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_5

    goto :goto_4

    .line 640
    :cond_5
    new-instance v0, Ljava/lang/Throwable;

    const-string v1, "Failed to create bitmap"

    invoke-direct {v0, v1, p1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 637
    :cond_6
    :goto_4
    new-instance p1, Ljava/lang/OutOfMemoryError;

    const-string v0, "Not enough memory to allocate for bitmap"

    invoke-direct {p1, v0}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 643
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    move-object v8, p1

    .line 649
    :goto_5
    const/4 p1, -0x1

    invoke-virtual {v8, p1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 651
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-nez p1, :cond_8

    .line 652
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Session closed before screenshot could be taken"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 656
    :cond_8
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 657
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v7, p1

    invoke-virtual/range {v6 .. v13}, Lorg/mozilla/geckoview/GeckoSession$Window;->requestFullScreenshot(Lorg/mozilla/geckoview/GeckoResult;Landroid/graphics/Bitmap;IIIIF)V

    .line 665
    return-object p1

    .line 620
    :cond_9
    :goto_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid dimensions"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public aspectPreservingSize(I)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 418
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 419
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    .line 420
    return-object p0
.end method

.method public bitmap(Landroid/graphics/Bitmap;)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 465
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 466
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    .line 467
    return-object p0
.end method

.method public capture()Lorg/mozilla/geckoview/GeckoResult;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 482
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 483
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 484
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Compositor must be ready before pixels can be captured"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 488
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 490
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 492
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    if-eqz v2, :cond_1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    if-nez v2, :cond_2

    .line 494
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 495
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 496
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 499
    :cond_2
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSizeType:I

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 515
    :pswitch_1
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 516
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    goto :goto_0

    .line 510
    :pswitch_2
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 511
    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 512
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-double v2, v2

    iget v4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mAspectPreservingWidth:I

    int-to-double v4, v4

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-double v6, v1

    div-double/2addr v4, v6

    mul-double/2addr v2, v4

    double-to-int v1, v2

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 513
    goto :goto_0

    .line 505
    :pswitch_3
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 506
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 507
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 508
    goto :goto_0

    .line 501
    :pswitch_4
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 502
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    iput v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 503
    nop

    .line 521
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    if-nez v1, :cond_5

    .line 523
    :try_start_0
    iget v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 530
    move-object v3, v1

    goto :goto_2

    .line 524
    :catchall_0
    move-exception v0

    .line 525
    instance-of v1, v0, Ljava/lang/NullPointerException;

    if-nez v1, :cond_4

    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_3

    goto :goto_1

    .line 529
    :cond_3
    new-instance v1, Ljava/lang/Throwable;

    const-string v2, "Failed to create bitmap"

    invoke-direct {v1, v2, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 526
    :cond_4
    :goto_1
    new-instance v0, Ljava/lang/OutOfMemoryError;

    const-string v1, "Not enough memory to allocate for bitmap"

    invoke-direct {v0, v1}, Ljava/lang/OutOfMemoryError;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 532
    :cond_5
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mRecycle:Landroid/graphics/Bitmap;

    move-object v3, v1

    .line 535
    :goto_2
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, v1, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    iget v5, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    iget v6, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    iget v7, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    iget v8, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    iget v9, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    move-object v2, v0

    invoke-virtual/range {v1 .. v9}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->requestScreenPixels(Lorg/mozilla/geckoview/GeckoResult;Landroid/graphics/Bitmap;IIIIII)V

    .line 538
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public captureFullPage()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 553
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 554
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 555
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Session must be open before a screenshot can be captured"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 559
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 560
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;-><init>()V

    .line 561
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, v2, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Window;->requestContentMetrics(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)V

    .line 563
    new-instance v1, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public scale(F)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 434
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 435
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mScale:F

    .line 436
    return-object p0
.end method

.method public size(II)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 450
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->checkAndSetSizeType(I)V

    .line 451
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutWidth:I

    .line 452
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOutHeight:I

    .line 453
    return-object p0
.end method

.method public source(IIII)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 0

    .line 378
    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    .line 379
    iput p2, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    .line 380
    iput p3, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 381
    iput p4, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 382
    return-object p0
.end method

.method public source(Landroid/graphics/Rect;)Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;
    .locals 1

    .line 393
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetX:I

    .line 394
    iget v0, p1, Landroid/graphics/Rect;->top:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mOffsetY:I

    .line 395
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcWidth:I

    .line 396
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->mSrcHeight:I

    .line 397
    return-object p0
.end method
