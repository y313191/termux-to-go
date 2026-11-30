.class final Lcom/termux/app/ux/UxFilesPage$Glyph;
.super Landroid/view/View;
.source "UxFilesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFilesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Glyph"
.end annotation


# static fields
.field static final CHEVRON:I = 0x1

.field static final SEARCH:I = 0x0

.field static final SORT:I = 0x2


# instance fields
.field private color:I

.field private kind:I

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 1503
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1498
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    .line 1504
    iput p2, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->kind:I

    .line 1505
    iput p3, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->color:I

    .line 1506
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1507
    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1508
    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1509
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1520
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesPage$Glyph;->getWidth()I

    move-result v1

    .line 1521
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesPage$Glyph;->getHeight()I

    move-result v2

    if-eqz v1, :cond_3

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 1525
    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v6, v3

    int-to-float v1, v1

    sub-float/2addr v1, v6

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    int-to-float v2, v2

    sub-float/2addr v2, v6

    div-float/2addr v2, v3

    .line 1528
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    const v4, 0x3de147ae    # 0.11f

    mul-float v4, v4, v6

    const v5, 0x3fb33333    # 1.4f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1529
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1530
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1531
    iget v1, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->kind:I

    if-nez v1, :cond_1

    const v1, 0x3ee147ae    # 0.44f

    mul-float v1, v1, v6

    const v2, 0x3e8f5c29    # 0.28f

    mul-float v2, v2, v6

    .line 1532
    iget-object v3, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v1, 0x3f266666    # 0.65f

    mul-float v1, v1, v6

    const v2, 0x3f6147ae    # 0.88f

    mul-float v3, v6, v2

    .line 1533
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    move v2, v1

    move v4, v3

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_1
    const/4 v2, 0x1

    const v7, 0x3f28f5c3    # 0.66f

    if-ne v1, v2, :cond_2

    .line 1535
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    const v2, 0x3ecccccd    # 0.4f

    mul-float v2, v2, v6

    const v3, 0x3e75c28f    # 0.24f

    mul-float v3, v3, v6

    .line 1536
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    mul-float v7, v7, v6

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v3, v3, v6

    .line 1537
    invoke-virtual {v1, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const v3, 0x3f428f5c    # 0.76f

    mul-float v6, v6, v3

    .line 1538
    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1539
    iget-object v2, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 1541
    :cond_2
    iget-object v1, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    const v2, 0x3deb851f    # 0.115f

    mul-float v2, v2, v6

    const v3, 0x3fcccccd    # 1.6f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3e3851ec    # 0.18f

    mul-float v1, v1, v6

    const v2, 0x3e99999a    # 0.3f

    mul-float v2, v2, v6

    const v3, 0x3f5c28f6    # 0.86f

    mul-float v3, v3, v6

    .line 1542
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f051eb8    # 0.52f

    mul-float v2, v6, v0

    mul-float v3, v6, v7

    .line 1543
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f3d70a4    # 0.74f

    mul-float v2, v6, v0

    const v0, 0x3eeb851f    # 0.46f

    mul-float v3, v6, v0

    .line 1544
    iget-object v5, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1546
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_3
    :goto_1
    return-void
.end method

.method setGlyphColor(I)V
    .locals 1

    .line 1513
    iput p1, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->color:I

    .line 1514
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesPage$Glyph;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1515
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesPage$Glyph;->invalidate()V

    return-void
.end method
