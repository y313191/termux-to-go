.class public Lcom/termux/app/ux/UxDrawerHandle;
.super Landroid/view/View;
.source "UxDrawerHandle.java"


# static fields
.field private static final IDLE_ALPHA:F = 0.5f

.field private static final IDLE_MS:J = 0x9c4L


# instance fields
.field private final chevron:Landroid/graphics/Path;

.field private corner:F

.field private final fadeOut:Ljava/lang/Runnable;

.field private final fill:Landroid/graphics/Paint;

.field private final glyph:Landroid/graphics/Paint;

.field private hair:F

.field private final rect:Landroid/graphics/RectF;

.field private final stroke:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 51
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/termux/app/ux/UxDrawerHandle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 52
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 55
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->fill:Landroid/graphics/Paint;

    .line 32
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    .line 33
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    .line 34
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    .line 35
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    .line 40
    new-instance p1, Lcom/termux/app/ux/UxDrawerHandle$1;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxDrawerHandle$1;-><init>(Lcom/termux/app/ux/UxDrawerHandle;)V

    iput-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    .line 56
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 57
    const/high16 v0, 0x41600000    # 14.0f

    mul-float v0, v0, p1

    iput v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    .line 58
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    .line 60
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    iget v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 63
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    const v1, 0x3ff33333    # 1.9f

    mul-float p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 64
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 65
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 67
    invoke-virtual {p0, p2}, Lcom/termux/app/ux/UxDrawerHandle;->setClickable(Z)V

    .line 68
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxDrawerHandle;->setFocusable(Z)V

    .line 69
    const-string p1, "\u6253\u5f00\u81ea\u52a8\u5316\u9762\u677f"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxDrawerHandle;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->resolveTheme()V

    .line 71
    return-void
.end method

.method private findDrawerLayout()Landroid/view/View;
    .locals 3

    .line 184
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 185
    :goto_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 186
    check-cast v0, Landroid/view/View;

    .line 187
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawerlayout.widget.DrawerLayout"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 188
    return-object v0

    .line 190
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 191
    goto :goto_0

    .line 192
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private findLeftDrawer()Landroid/view/View;
    .locals 4

    .line 197
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "left_drawer"

    const-string v2, "id"

    .line 198
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 197
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 199
    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 203
    :cond_0
    goto :goto_0

    .line 202
    :catchall_0
    move-exception v0

    .line 204
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private openDrawer()V
    .locals 8

    .line 166
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->findDrawerLayout()Landroid/view/View;

    move-result-object v0

    .line 167
    if-nez v0, :cond_0

    .line 168
    return-void

    .line 171
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->findLeftDrawer()Landroid/view/View;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 172
    const-string v2, "openDrawer"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 173
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Class;

    const-class v7, Landroid/view/View;

    aput-object v7, v6, v3

    invoke-virtual {v5, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    return-void

    .line 176
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    invoke-virtual {v1, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 177
    const v2, 0x800003

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v3

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 180
    goto :goto_0

    .line 178
    :catchall_0
    move-exception v0

    .line 181
    :goto_0
    return-void
.end method

.method private resolveTheme()V
    .locals 5

    .line 88
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 90
    :goto_0
    if-eqz v0, :cond_1

    const v1, -0xe8e5e1

    goto :goto_1

    :cond_1
    const/4 v1, -0x1

    :goto_1
    const-string v2, "uxSurface"

    invoke-direct {p0, v2, v1}, Lcom/termux/app/ux/UxDrawerHandle;->themeColor(Ljava/lang/String;I)I

    move-result v1

    .line 91
    if-eqz v0, :cond_2

    const v2, -0xd9d4cd

    goto :goto_2

    :cond_2
    const v2, -0x191714

    :goto_2
    const-string v3, "uxDivider"

    invoke-direct {p0, v3, v2}, Lcom/termux/app/ux/UxDrawerHandle;->themeColor(Ljava/lang/String;I)I

    move-result v2

    .line 92
    if-eqz v0, :cond_3

    const v0, -0x675d4d

    goto :goto_3

    :cond_3
    const v0, -0x948d80

    :goto_3
    const-string v3, "uxTextSecondary"

    invoke-direct {p0, v3, v0}, Lcom/termux/app/ux/UxDrawerHandle;->themeColor(Ljava/lang/String;I)I

    move-result v0

    .line 93
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->fill:Landroid/graphics/Paint;

    const/16 v4, 0xf2

    invoke-static {v1, v4}, Lcom/termux/app/ux/UxDrawerHandle;->withAlpha(II)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 94
    iget-object v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    iget-object v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 96
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 100
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    .line 101
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 100
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 102
    if-nez p1, :cond_0

    .line 103
    return p2

    .line 105
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 106
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 107
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 109
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 111
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 112
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 116
    :cond_2
    goto :goto_0

    .line 115
    :catchall_0
    move-exception p1

    .line 117
    :goto_0
    return p2
.end method

.method static withAlpha(II)I
    .locals 1

    .line 121
    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .line 75
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 77
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 78
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    const-wide/16 v1, 0x9c4

    invoke-virtual {p0, v0, v1, v2}, Lcom/termux/app/ux/UxDrawerHandle;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 79
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 84
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 85
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 126
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 127
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 130
    iget-object v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    neg-float v3, v3

    iget v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    iget v5, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    sub-float v5, v1, v5

    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 131
    iget-object v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget-object v5, p0, Lcom/termux/app/ux/UxDrawerHandle;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 132
    iget-object v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget-object v5, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 134
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v0, v0, v2

    .line 135
    mul-float v2, v2, v1

    .line 136
    const v3, 0x3d8f5c29    # 0.07f

    mul-float v1, v1, v3

    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x40b00000    # 5.5f

    mul-float v3, v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 137
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 138
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    const v4, 0x3f0ccccd    # 0.55f

    mul-float v4, v4, v1

    sub-float v5, v0, v4

    sub-float v6, v2, v1

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 139
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    add-float/2addr v0, v4

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 140
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    add-float/2addr v2, v1

    invoke-virtual {v0, v5, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 141
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 142
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 146
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    .line 147
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 148
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 149
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->setAlpha(F)V

    goto :goto_0

    .line 150
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 151
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 152
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    const-wide/16 v1, 0x9c4

    invoke-virtual {p0, v0, v1, v2}, Lcom/termux/app/ux/UxDrawerHandle;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 154
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public performClick()Z
    .locals 1

    .line 159
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    .line 160
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->openDrawer()V

    .line 161
    return v0
.end method
