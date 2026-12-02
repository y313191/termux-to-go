.class public Lcom/termux/app/ux/UxQinglongIcon;
.super Landroid/view/View;
.source "UxQinglongIcon.java"


# static fields
.field private static final COLOR_BOTTOM:I = -0xf4a0ae

.field private static final COLOR_TEXT:I = -0x1

.field private static final COLOR_TOP:I = -0xee7f96


# instance fields
.field private final bgPaint:Landroid/graphics/Paint;

.field private final box:Landroid/graphics/RectF;

.field private final clip:Landroid/graphics/Path;

.field private final textPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxQinglongIcon;->bgPaint:Landroid/graphics/Paint;

    .line 27
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxQinglongIcon;->textPaint:Landroid/graphics/Paint;

    .line 28
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxQinglongIcon;->clip:Landroid/graphics/Path;

    .line 29
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxQinglongIcon;->box:Landroid/graphics/RectF;

    .line 33
    iget-object p1, p0, Lcom/termux/app/ux/UxQinglongIcon;->textPaint:Landroid/graphics/Paint;

    const-string v1, "sans-serif-medium"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 34
    iget-object p1, p0, Lcom/termux/app/ux/UxQinglongIcon;->textPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 35
    iget-object p1, p0, Lcom/termux/app/ux/UxQinglongIcon;->textPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 40
    invoke-virtual {p0}, Lcom/termux/app/ux/UxQinglongIcon;->getWidth()I

    move-result v0

    int-to-float v4, v0

    .line 41
    invoke-virtual {p0}, Lcom/termux/app/ux/UxQinglongIcon;->getHeight()I

    move-result v0

    int-to-float v5, v0

    .line 42
    const/4 v0, 0x0

    cmpg-float v1, v4, v0

    if-lez v1, :cond_1

    cmpg-float v1, v5, v0

    if-gtz v1, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3e6147ae    # 0.22f

    mul-float v1, v1, v2

    .line 47
    iget-object v2, p0, Lcom/termux/app/ux/UxQinglongIcon;->box:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v0, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 48
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 49
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->clip:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/termux/app/ux/UxQinglongIcon;->box:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v1, v1, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 50
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 51
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 53
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->bgPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const v7, -0xf4a0ae

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v6, -0xee7f96

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 54
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/termux/app/ux/UxQinglongIcon;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 55
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->bgPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 57
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->textPaint:Landroid/graphics/Paint;

    const v1, 0x3f1eb852    # 0.62f

    mul-float v1, v1, v5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 58
    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 59
    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v5, v1

    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, v0

    div-float/2addr v2, v1

    sub-float/2addr v5, v2

    .line 60
    div-float/2addr v4, v1

    iget-object v0, p0, Lcom/termux/app/ux/UxQinglongIcon;->textPaint:Landroid/graphics/Paint;

    const-string v1, "\u9752"

    invoke-virtual {p1, v1, v4, v5, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 62
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 63
    return-void

    .line 43
    :cond_1
    :goto_0
    return-void
.end method
