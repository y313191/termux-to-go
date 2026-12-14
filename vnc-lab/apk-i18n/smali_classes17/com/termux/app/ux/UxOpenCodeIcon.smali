.class public Lcom/termux/app/ux/UxOpenCodeIcon;
.super Landroid/view/View;
.source "UxOpenCodeIcon.java"


# static fields
.field private static final COLOR_BG:I

.field private static final COLOR_FRAME:I

.field private static final COLOR_INNER:I


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private final frame:Landroid/graphics/Path;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    sget v0, Lcom/termux/app/ux/UxTokens;->INK:I

    sput v0, Lcom/termux/app/ux/UxOpenCodeIcon;->COLOR_BG:I

    .line 21
    sget v0, Lcom/termux/app/ux/UxTokens;->MUTED:I

    sput v0, Lcom/termux/app/ux/UxOpenCodeIcon;->COLOR_INNER:I

    .line 22
    sget v0, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    sput v0, Lcom/termux/app/ux/UxOpenCodeIcon;->COLOR_FRAME:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 30
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxOpenCodeIcon;->clip:Landroid/graphics/Path;

    .line 26
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxOpenCodeIcon;->frame:Landroid/graphics/Path;

    .line 27
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxOpenCodeIcon;->box:Landroid/graphics/RectF;

    .line 31
    iget-object p1, p0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    .line 37
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/termux/app/ux/UxOpenCodeIcon;->getWidth()I

    move-result v2

    int-to-float v2, v2

    .line 38
    invoke-virtual {v0}, Lcom/termux/app/ux/UxOpenCodeIcon;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 39
    const/4 v4, 0x0

    cmpg-float v5, v2, v4

    if-lez v5, :cond_1

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_0

    goto/16 :goto_0

    .line 42
    :cond_0
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 43
    sub-float/2addr v2, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v7, v2, v5

    .line 44
    sub-float/2addr v3, v4

    div-float v8, v3, v5

    .line 45
    const/high16 v2, 0x44000000    # 512.0f

    div-float v9, v4, v2

    .line 47
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->box:Landroid/graphics/RectF;

    add-float v3, v7, v4

    add-float v5, v8, v4

    invoke-virtual {v2, v7, v8, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 48
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->clip:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 49
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->clip:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->box:Landroid/graphics/RectF;

    const v5, 0x3e6147ae    # 0.22f

    mul-float/2addr v4, v5

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v3, v4, v4, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 51
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 52
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 54
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    sget v3, Lcom/termux/app/ux/UxOpenCodeIcon;->COLOR_BG:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 55
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->box:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 58
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    sget v3, Lcom/termux/app/ux/UxOpenCodeIcon;->COLOR_INNER:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    const/high16 v2, 0x43400000    # 192.0f

    mul-float/2addr v2, v9

    add-float/2addr v2, v7

    const/high16 v3, 0x43600000    # 224.0f

    mul-float/2addr v3, v9

    add-float/2addr v3, v8

    const/high16 v4, 0x43a00000    # 320.0f

    mul-float/2addr v4, v9

    add-float/2addr v4, v7

    const/high16 v5, 0x43b00000    # 352.0f

    mul-float/2addr v5, v9

    add-float v14, v8, v5

    iget-object v6, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    move v5, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 62
    iget-object v3, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->frame:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 63
    iget-object v3, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->frame:Landroid/graphics/Path;

    sget-object v5, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v3, v5}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 64
    iget-object v15, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->frame:Landroid/graphics/Path;

    const/high16 v3, 0x43000000    # 128.0f

    mul-float/2addr v3, v9

    add-float v16, v7, v3

    const/high16 v3, 0x42c00000    # 96.0f

    mul-float/2addr v3, v9

    add-float v17, v8, v3

    const/high16 v3, 0x43c00000    # 384.0f

    mul-float/2addr v3, v9

    add-float v18, v7, v3

    const/high16 v3, 0x43d00000    # 416.0f

    mul-float/2addr v3, v9

    add-float v19, v8, v3

    sget-object v20, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 65
    iget-object v10, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->frame:Landroid/graphics/Path;

    const/high16 v3, 0x43200000    # 160.0f

    mul-float/2addr v9, v3

    add-float v12, v8, v9

    sget-object v15, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move v11, v2

    move v13, v4

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 66
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    sget v3, Lcom/termux/app/ux/UxOpenCodeIcon;->COLOR_FRAME:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 67
    iget-object v2, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->frame:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxOpenCodeIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 69
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 70
    return-void

    .line 40
    :cond_1
    :goto_0
    return-void
.end method
