.class Lcom/termux/app/ux/UxClickOverlay$GridIconView;
.super Landroid/view/View;
.source "UxClickOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxClickOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GridIconView"
.end annotation


# instance fields
.field private final rect:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/termux/app/ux/UxClickOverlay;

.field private final tilePaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lcom/termux/app/ux/UxClickOverlay;Landroid/content/Context;)V
    .locals 2

    .line 857
    iput-object p1, p0, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->this$0:Lcom/termux/app/ux/UxClickOverlay;

    .line 858
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 854
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->tilePaint:Landroid/graphics/Paint;

    .line 855
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->rect:Landroid/graphics/RectF;

    .line 859
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 860
    const v0, -0x8000001

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 861
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$200(Lcom/termux/app/ux/UxClickOverlay;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 862
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/termux/app/ux/UxClickOverlay;->access$200(Lcom/termux/app/ux/UxClickOverlay;F)I

    move-result v0

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {p2, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 863
    invoke-virtual {p0, p2}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 864
    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p1, p2}, Lcom/termux/app/ux/UxClickOverlay;->access$200(Lcom/termux/app/ux/UxClickOverlay;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->setElevation(F)V

    .line 865
    return-void
.end method

.method private tile(Landroid/graphics/Canvas;FFFFIF)V
    .locals 1

    .line 896
    iget-object v0, p0, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 897
    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->tilePaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 898
    iget-object p2, p0, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->rect:Landroid/graphics/RectF;

    iget-object p3, p0, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->tilePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p7, p7, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 899
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 869
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 870
    invoke-virtual/range {p0 .. p0}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 871
    invoke-virtual/range {p0 .. p0}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 876
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 877
    const v3, 0x3e0f5c29    # 0.14f

    mul-float/2addr v3, v2

    .line 878
    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v2

    .line 879
    const/high16 v5, 0x40000000    # 2.0f

    mul-float v6, v3, v5

    sub-float v6, v2, v6

    sub-float/2addr v6, v4

    div-float/2addr v6, v5

    .line 880
    const v7, 0x3e8f5c29    # 0.28f

    mul-float v15, v6, v7

    .line 881
    sub-float/2addr v0, v2

    div-float/2addr v0, v5

    add-float v10, v0, v3

    .line 882
    sub-float/2addr v1, v2

    div-float/2addr v1, v5

    add-float v11, v1, v3

    .line 883
    add-float v12, v10, v6

    .line 884
    add-float v13, v11, v6

    .line 888
    sget v14, Lcom/termux/app/ux/UxTokens;->INK_2:I

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-direct/range {v8 .. v15}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->tile(Landroid/graphics/Canvas;FFFFIF)V

    .line 889
    move v0, v10

    move v1, v12

    add-float v10, v1, v4

    add-float v12, v10, v6

    sget v14, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct/range {v8 .. v15}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->tile(Landroid/graphics/Canvas;FFFFIF)V

    .line 890
    move v2, v10

    move v3, v12

    add-float v11, v13, v4

    add-float v13, v11, v6

    const v14, -0x363637

    move v10, v0

    move v12, v1

    invoke-direct/range {v8 .. v15}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->tile(Landroid/graphics/Canvas;FFFFIF)V

    .line 891
    sget v14, Lcom/termux/app/ux/UxTokens;->INK:I

    move v10, v2

    move v12, v3

    invoke-direct/range {v8 .. v15}, Lcom/termux/app/ux/UxClickOverlay$GridIconView;->tile(Landroid/graphics/Canvas;FFFFIF)V

    .line 892
    return-void
.end method
