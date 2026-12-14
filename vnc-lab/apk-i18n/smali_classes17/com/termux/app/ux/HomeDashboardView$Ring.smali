.class final Lcom/termux/app/ux/HomeDashboardView$Ring;
.super Landroid/view/View;
.source "HomeDashboardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/HomeDashboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Ring"
.end annotation


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private color:I

.field private fraction:F

.field private final oval:Landroid/graphics/RectF;

.field private final progPaint:Landroid/graphics/Paint;

.field private target:F

.field private textColor:I

.field private final textPaint:Landroid/graphics/Paint;

.field private trackColor:I

.field private final trackPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 606
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 593
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackPaint:Landroid/graphics/Paint;

    .line 594
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->progPaint:Landroid/graphics/Paint;

    .line 595
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    .line 596
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->oval:Landroid/graphics/RectF;

    .line 601
    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->color:I

    .line 602
    const/high16 p1, 0x33000000

    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackColor:I

    .line 603
    const/4 p1, -0x1

    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textColor:I

    .line 607
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 608
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 609
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->progPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 610
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->progPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 611
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 612
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 613
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/termux/app/ux/UxTokens;->figureFace()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 615
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    const-string v0, "tnum"

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFontFeatureSettings(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 617
    goto :goto_0

    .line 616
    :catchall_0
    move-exception p1

    .line 618
    :goto_0
    return-void
.end method

.method static synthetic access$402(Lcom/termux/app/ux/HomeDashboardView$Ring;F)F
    .locals 0

    .line 591
    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->fraction:F

    return p1
.end method


# virtual methods
.method cancelAnim()V
    .locals 1

    .line 668
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 669
    iget-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 670
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    .line 672
    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    .line 687
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 688
    if-gtz v1, :cond_0

    .line 689
    return-void

    .line 691
    :cond_0
    int-to-float v1, v1

    const v2, 0x3d9374bc    # 0.072f

    mul-float/2addr v2, v1

    .line 692
    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v4, v2, v3

    if-gez v4, :cond_1

    .line 693
    move v2, v3

    .line 695
    :cond_1
    iget-object v3, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 696
    iget-object v3, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->progPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 697
    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const v4, 0x3cf5c28f    # 0.03f

    mul-float/2addr v4, v1

    add-float/2addr v2, v4

    .line 698
    iget-object v4, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->oval:Landroid/graphics/RectF;

    sub-float v5, v1, v2

    invoke-virtual {v4, v2, v2, v5, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 700
    iget-object v7, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->oval:Landroid/graphics/RectF;

    const/4 v10, 0x0

    iget-object v11, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackPaint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    const/high16 v9, 0x43b40000    # 360.0f

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 701
    iget v2, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->fraction:F

    const v4, 0x3ba3d70a    # 0.005f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_2

    .line 702
    iget-object v13, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->oval:Landroid/graphics/RectF;

    const/high16 v2, 0x43b40000    # 360.0f

    iget v4, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->fraction:F

    mul-float v15, v4, v2

    const/16 v16, 0x0

    iget-object v2, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->progPaint:Landroid/graphics/Paint;

    const/high16 v14, -0x3d4c0000    # -90.0f

    move-object/from16 v12, p1

    move-object/from16 v17, v2

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 705
    :cond_2
    iget-object v2, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    const v4, 0x3e70a3d7    # 0.235f

    mul-float/2addr v4, v1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 707
    iget v2, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->fraction:F

    const v5, 0x3b9374bc    # 0.0045f

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_3

    iget v2, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->fraction:F

    const v5, 0x3c23d70a    # 0.01f

    cmpg-float v2, v2, v5

    if-gez v2, :cond_3

    .line 708
    const-string v2, "<1%"

    goto :goto_0

    .line 710
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->fraction:F

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "%"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 712
    :goto_0
    iget-object v5, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x4

    if-lt v6, v7, :cond_4

    const v4, 0x3e3d70a4    # 0.185f

    mul-float/2addr v4, v1

    :cond_4
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 713
    div-float/2addr v1, v3

    iget-object v4, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->descent()F

    move-result v4

    iget-object v5, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    div-float/2addr v4, v3

    sub-float v3, v1, v4

    .line 714
    iget-object v4, v0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual {v6, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 715
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 676
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 677
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 678
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 679
    if-gtz p1, :cond_0

    .line 680
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x42bc0000    # 94.0f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    .line 682
    :cond_0
    invoke-virtual {p0, p1, p1}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setMeasuredDimension(II)V

    .line 683
    return-void
.end method

.method setColors(III)V
    .locals 0

    .line 621
    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->color:I

    .line 622
    iput p2, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackColor:I

    .line 623
    iput p3, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textColor:I

    .line 624
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->trackColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 625
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->progPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->color:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 626
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->textColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 627
    invoke-virtual {p0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->invalidate()V

    .line 628
    return-void
.end method

.method setFraction(F)V
    .locals 1

    .line 631
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/termux/app/ux/HomeDashboardView$Ring;->setFraction(FZ)V

    .line 632
    return-void
.end method

.method setFraction(FZ)V
    .locals 2

    .line 639
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    .line 640
    move p1, v0

    .line 642
    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    .line 643
    move p1, v0

    .line 645
    :cond_1
    iget v0, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->target:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    if-eqz p2, :cond_2

    const p2, 0x3a51b717    # 8.0E-4f

    goto :goto_0

    :cond_2
    const p2, 0x3b03126f    # 0.002f

    :goto_0
    cmpg-float p2, v0, p2

    if-gez p2, :cond_3

    .line 646
    return-void

    .line 648
    :cond_3
    iput p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->target:F

    .line 649
    iget-object p2, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    if-eqz p2, :cond_4

    .line 650
    iget-object p2, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 652
    :cond_4
    iget p2, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->fraction:F

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    .line 653
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x26c

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 654
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const v0, 0x3fcccccd    # 1.6f

    invoke-direct {p2, v0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 655
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/termux/app/ux/HomeDashboardView$Ring$1;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/HomeDashboardView$Ring$1;-><init>(Lcom/termux/app/ux/HomeDashboardView$Ring;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 664
    iget-object p1, p0, Lcom/termux/app/ux/HomeDashboardView$Ring;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 665
    return-void
.end method
