.class public Lcom/termux/app/ux/UxDrawerHandle;
.super Landroid/view/View;
.source "UxDrawerHandle.java"


# static fields
.field private static final IDLE_ALPHA:F = 0.5f

.field private static final IDLE_MS:J = 0x9c4L

.field private static final KEY_FRAC:Ljava/lang/String; = "y_frac"

.field private static final PREFS:Ljava/lang/String; = "ux_drawer_handle"


# instance fields
.field private final chevron:Landroid/graphics/Path;

.field private corner:F

.field private final dot:Landroid/graphics/Paint;

.field private downRawY:F

.field private dragging:Z

.field private final fadeOut:Ljava/lang/Runnable;

.field private final fill:Landroid/graphics/Paint;

.field private frac:F

.field private fracLoaded:Z

.field private final glyph:Landroid/graphics/Paint;

.field private hair:F

.field private laying:Z

.field private final rect:Landroid/graphics/RectF;

.field private startTrans:F

.field private final stroke:Landroid/graphics/Paint;

.field private touchSlop:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 71
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/termux/app/ux/UxDrawerHandle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 72
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 75
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->fill:Landroid/graphics/Paint;

    .line 40
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    .line 41
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    .line 42
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->dot:Landroid/graphics/Paint;

    .line 43
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    .line 44
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    .line 51
    new-instance p2, Lcom/termux/app/ux/UxDrawerHandle$1;

    invoke-direct {p2, p0}, Lcom/termux/app/ux/UxDrawerHandle$1;-><init>(Lcom/termux/app/ux/UxDrawerHandle;)V

    iput-object p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    .line 66
    const/high16 p2, 0x3f000000    # 0.5f

    iput p2, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F

    .line 76
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 77
    const/high16 v1, 0x41600000    # 14.0f

    mul-float v1, v1, p2

    iput v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    .line 78
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    .line 79
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->touchSlop:I

    .line 81
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    iget v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 83
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 84
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    const v1, 0x3ff33333    # 1.9f

    mul-float p2, p2, v1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 85
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 86
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 87
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->dot:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 89
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->setClickable(Z)V

    .line 90
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxDrawerHandle;->setFocusable(Z)V

    .line 91
    const-string p1, "\u6253\u5f00\u81ea\u52a8\u5316\u9762\u677f\uff0c\u53ef\u4e0a\u4e0b\u62d6\u52a8\u8c03\u6574\u4f4d\u7f6e"

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxDrawerHandle;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 92
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->resolveTheme()V

    .line 93
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxDrawerHandle;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->applyFraction()V

    return-void
.end method

.method private applyFraction()V
    .locals 3

    .line 172
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->baseTravel()F

    move-result v0

    .line 173
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    .line 174
    return-void

    .line 176
    :cond_0
    neg-float v0, v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->travel()F

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->setTranslationY(F)V

    .line 177
    return-void
.end method

.method private baseTravel()F
    .locals 3

    .line 152
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 153
    instance-of v1, v0, Landroid/view/View;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 154
    return v2

    .line 156
    :cond_0
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 157
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getHeight()I

    move-result v1

    .line 158
    if-lez v0, :cond_2

    if-gtz v1, :cond_1

    goto :goto_0

    .line 163
    :cond_1
    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 159
    :cond_2
    :goto_0
    return v2
.end method

.method private captureFraction()V
    .locals 4

    .line 181
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->baseTravel()F

    move-result v0

    .line 182
    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_0

    .line 183
    return-void

    .line 185
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getTranslationY()F

    move-result v2

    add-float/2addr v2, v0

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v0, v0, v3

    div-float/2addr v2, v0

    .line 186
    cmpg-float v0, v2, v1

    if-gez v0, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v2, v1

    if-lez v0, :cond_2

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_1
    iput v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F

    .line 187
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->saveFraction()V

    .line 188
    return-void
.end method

.method private findDrawerLayout()Landroid/view/View;
    .locals 3

    .line 340
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 341
    :goto_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 342
    check-cast v0, Landroid/view/View;

    .line 343
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawerlayout.widget.DrawerLayout"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 344
    return-object v0

    .line 346
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 347
    goto :goto_0

    .line 348
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private findLeftDrawer()Landroid/view/View;
    .locals 4

    .line 353
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "left_drawer"

    const-string v2, "id"

    .line 354
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 353
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 355
    if-eqz v0, :cond_0

    .line 356
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 359
    :cond_0
    goto :goto_0

    .line 358
    :catchall_0
    move-exception v0

    .line 360
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private loadFraction()V
    .locals 4

    .line 128
    iget-boolean v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fracLoaded:Z

    if-eqz v0, :cond_0

    .line 129
    return-void

    .line 131
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fracLoaded:Z

    .line 133
    const/high16 v0, 0x3f000000    # 0.5f

    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "ux_drawer_handle"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "y_frac"

    .line 134
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    goto :goto_0

    .line 135
    :catchall_0
    move-exception v1

    .line 137
    :goto_0
    iget v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_1

    iget v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 138
    :cond_1
    iput v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F

    .line 140
    :cond_2
    return-void
.end method

.method private openDrawer()V
    .locals 8

    .line 322
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->findDrawerLayout()Landroid/view/View;

    move-result-object v0

    .line 323
    if-nez v0, :cond_0

    .line 324
    return-void

    .line 327
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->findLeftDrawer()Landroid/view/View;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    const-string v2, "openDrawer"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 329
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

    .line 330
    return-void

    .line 332
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    invoke-virtual {v1, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 333
    const v2, 0x800003

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v3

    invoke-virtual {v1, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 336
    goto :goto_0

    .line 334
    :catchall_0
    move-exception v0

    .line 337
    :goto_0
    return-void
.end method

.method private resolveTheme()V
    .locals 5

    .line 197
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

    .line 199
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

    .line 200
    if-eqz v0, :cond_2

    const v2, -0xd9d4cd

    goto :goto_2

    :cond_2
    const v2, -0x191714

    :goto_2
    const-string v3, "uxDivider"

    invoke-direct {p0, v3, v2}, Lcom/termux/app/ux/UxDrawerHandle;->themeColor(Ljava/lang/String;I)I

    move-result v2

    .line 201
    if-eqz v0, :cond_3

    const v0, -0x675d4d

    goto :goto_3

    :cond_3
    const v0, -0x948d80

    :goto_3
    const-string v3, "uxTextSecondary"

    invoke-direct {p0, v3, v0}, Lcom/termux/app/ux/UxDrawerHandle;->themeColor(Ljava/lang/String;I)I

    move-result v0

    .line 202
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->fill:Landroid/graphics/Paint;

    const/16 v4, 0xf2

    invoke-static {v1, v4}, Lcom/termux/app/ux/UxDrawerHandle;->withAlpha(II)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 203
    iget-object v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 204
    iget-object v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    iget-object v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->dot:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 206
    return-void
.end method

.method private saveFraction()V
    .locals 3

    .line 144
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "ux_drawer_handle"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "y_frac"

    iget v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->frac:F

    .line 145
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 147
    goto :goto_0

    .line 146
    :catchall_0
    move-exception v0

    .line 148
    :goto_0
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 210
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    .line 211
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 210
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 212
    if-nez p1, :cond_0

    .line 213
    return p2

    .line 215
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 216
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 217
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 219
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 221
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 222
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

    .line 226
    :cond_2
    goto :goto_0

    .line 225
    :catchall_0
    move-exception p1

    .line 227
    :goto_0
    return p2
.end method

.method private travel()F
    .locals 2

    .line 167
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->baseTravel()F

    move-result v0

    .line 168
    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    return v0
.end method

.method static withAlpha(II)I
    .locals 1

    .line 231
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

    .line 97
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 98
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->loadFraction()V

    .line 100
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 101
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    const-wide/16 v1, 0x9c4

    invoke-virtual {p0, v0, v1, v2}, Lcom/termux/app/ux/UxDrawerHandle;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 102
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 117
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 119
    new-instance p1, Lcom/termux/app/ux/UxDrawerHandle$2;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxDrawerHandle$2;-><init>(Lcom/termux/app/ux/UxDrawerHandle;)V

    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxDrawerHandle;->post(Ljava/lang/Runnable;)Z

    .line 125
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 193
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 194
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 236
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 237
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 240
    iget-object v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    neg-float v3, v3

    iget v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    iget v5, p0, Lcom/termux/app/ux/UxDrawerHandle;->hair:F

    sub-float v5, v1, v5

    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 241
    iget-object v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget-object v5, p0, Lcom/termux/app/ux/UxDrawerHandle;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 242
    iget-object v2, p0, Lcom/termux/app/ux/UxDrawerHandle;->rect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->corner:F

    iget-object v5, p0, Lcom/termux/app/ux/UxDrawerHandle;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 244
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v0, v0, v2

    .line 245
    mul-float v2, v2, v1

    .line 246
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

    .line 247
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 248
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    const v4, 0x3f0ccccd    # 0.55f

    mul-float v4, v4, v1

    sub-float v5, v0, v4

    sub-float v6, v2, v1

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 249
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    add-float/2addr v4, v0

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 250
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    add-float v4, v2, v1

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 251
    iget-object v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->chevron:Landroid/graphics/Path;

    iget-object v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->glyph:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 254
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 255
    const v4, 0x3f933333    # 1.15f

    mul-float v4, v4, v3

    .line 256
    const/high16 v5, 0x41000000    # 8.0f

    mul-float v3, v3, v5

    add-float/2addr v1, v3

    .line 257
    sub-float v3, v2, v1

    iget-object v5, p0, Lcom/termux/app/ux/UxDrawerHandle;->dot:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 258
    add-float/2addr v2, v1

    iget-object v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->dot:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 259
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 106
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 107
    move-object p1, p0

    iget-boolean p2, p1, Lcom/termux/app/ux/UxDrawerHandle;->laying:Z

    if-nez p2, :cond_1

    iget-boolean p2, p1, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    if-eqz p2, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/termux/app/ux/UxDrawerHandle;->laying:Z

    .line 111
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->applyFraction()V

    .line 112
    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/termux/app/ux/UxDrawerHandle;->laying:Z

    .line 113
    return-void

    .line 108
    :cond_1
    :goto_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 263
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const-wide/16 v1, 0x9c4

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    .line 309
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 302
    :pswitch_0
    iget-boolean p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    if-eqz p1, :cond_0

    .line 303
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->captureFraction()V

    .line 305
    :cond_0
    iput-boolean v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    .line 306
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, p1, v1, v2}, Lcom/termux/app/ux/UxDrawerHandle;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 307
    return v4

    .line 273
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->downRawY:F

    sub-float/2addr p1, v0

    .line 274
    iget-boolean v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    if-nez v0, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->touchSlop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 275
    iput-boolean v4, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    .line 276
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->performHapticFeedback(I)Z

    .line 278
    :cond_1
    iget-boolean v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    if-eqz v0, :cond_4

    .line 279
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->baseTravel()F

    move-result v0

    .line 280
    iget v1, p0, Lcom/termux/app/ux/UxDrawerHandle;->startTrans:F

    add-float/2addr v1, p1

    .line 281
    neg-float p1, v0

    cmpg-float v2, v1, p1

    if-gez v2, :cond_2

    .line 282
    move v0, p1

    goto :goto_0

    .line 283
    :cond_2
    cmpl-float p1, v1, v0

    if-lez p1, :cond_3

    .line 284
    goto :goto_0

    .line 283
    :cond_3
    move v0, v1

    .line 286
    :goto_0
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->setTranslationY(F)V

    .line 288
    :cond_4
    return v4

    .line 291
    :pswitch_2
    iget-boolean p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    if-eqz p1, :cond_5

    .line 292
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->captureFraction()V

    goto :goto_1

    .line 296
    :cond_5
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->performClick()Z

    .line 298
    :goto_1
    iput-boolean v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    .line 299
    iget-object p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, p1, v1, v2}, Lcom/termux/app/ux/UxDrawerHandle;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 300
    return v4

    .line 265
    :pswitch_3
    iget-object v0, p0, Lcom/termux/app/ux/UxDrawerHandle;->fadeOut:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 266
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 267
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxDrawerHandle;->setAlpha(F)V

    .line 268
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->downRawY:F

    .line 269
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDrawerHandle;->getTranslationY()F

    move-result p1

    iput p1, p0, Lcom/termux/app/ux/UxDrawerHandle;->startTrans:F

    .line 270
    iput-boolean v3, p0, Lcom/termux/app/ux/UxDrawerHandle;->dragging:Z

    .line 271
    return v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public performClick()Z
    .locals 1

    .line 315
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    .line 316
    invoke-direct {p0}, Lcom/termux/app/ux/UxDrawerHandle;->openDrawer()V

    .line 317
    return v0
.end method
