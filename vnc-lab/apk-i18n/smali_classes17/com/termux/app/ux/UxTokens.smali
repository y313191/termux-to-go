.class public final Lcom/termux/app/ux/UxTokens;
.super Ljava/lang/Object;
.source "UxTokens.java"


# static fields
.field public static BG:I = 0x0

.field public static BORDER:I = 0x0

.field public static final CARD_PAD:I = 0x12

.field public static final DANGER:I = -0x94cb

.field public static final FS_BODY:F = 14.0f

.field public static final FS_H1:F = 26.0f

.field public static final FS_H2:F = 17.0f

.field public static final FS_HERO:F = 40.0f

.field public static final FS_SMALL:F = 12.0f

.field public static final GAP:I = 0xe

.field public static INK:I = 0x0

.field public static INK_2:I = 0x0

.field public static MUTED:I = 0x0

.field public static ON_INK:I = 0x0

.field public static final PAGE_PAD:I = 0x14

.field public static PRESS:I = 0x0

.field public static final RADIUS_CARD:I = 0x10

.field public static final RADIUS_CTL:I = 0xa

.field public static final RADIUS_PILL:I = 0x3e7

.field public static SURFACE:I

.field public static SURFACE_2:I

.field public static TRACK:I

.field private static night:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 25
    const v0, -0xa0a0b

    sput v0, Lcom/termux/app/ux/UxTokens;->BG:I

    .line 27
    const/4 v0, -0x1

    sput v0, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    .line 29
    const v1, -0x111112

    sput v1, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    .line 31
    const v2, -0x1b1b19

    sput v2, Lcom/termux/app/ux/UxTokens;->BORDER:I

    .line 33
    const v2, -0xf5f5f6

    sput v2, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 35
    const v2, -0xe5e5e6

    sput v2, Lcom/termux/app/ux/UxTokens;->INK_2:I

    .line 37
    const v2, -0x757576

    sput v2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    .line 39
    sput v0, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    .line 82
    const v0, -0xf0f10

    sput v0, Lcom/termux/app/ux/UxTokens;->PRESS:I

    .line 84
    sput v1, Lcom/termux/app/ux/UxTokens;->TRACK:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    return-void
.end method

.method public static applyCard(Landroid/view/View;)V
    .locals 2

    .line 207
    if-nez p0, :cond_0

    .line 208
    return-void

    .line 210
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 211
    invoke-static {v0}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 213
    const/high16 v1, 0x3f800000    # 1.0f

    :try_start_0
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    .line 214
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setClipToOutline(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    goto :goto_0

    .line 215
    :catchall_0
    move-exception p0

    .line 217
    :goto_0
    return-void
.end method

.method public static applyNight(Z)V
    .locals 2

    .line 55
    sput-boolean p0, Lcom/termux/app/ux/UxTokens;->night:Z

    .line 56
    if-eqz p0, :cond_0

    .line 57
    const p0, -0xf0f0f0

    sput p0, Lcom/termux/app/ux/UxTokens;->BG:I

    .line 58
    const v0, -0xe5e5e4

    sput v0, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    .line 59
    const v0, -0xd9d9d6    # -2.2085E38f

    sput v0, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    .line 60
    const v1, -0xd1d1ce

    sput v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    .line 61
    const v1, -0xe0e0e

    sput v1, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 62
    const v1, -0x232322

    sput v1, Lcom/termux/app/ux/UxTokens;->INK_2:I

    .line 63
    const v1, -0x656561

    sput v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    .line 64
    sput p0, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    .line 65
    const p0, -0xddddda

    sput p0, Lcom/termux/app/ux/UxTokens;->PRESS:I

    .line 66
    sput v0, Lcom/termux/app/ux/UxTokens;->TRACK:I

    goto :goto_0

    .line 68
    :cond_0
    const p0, -0xa0a0b

    sput p0, Lcom/termux/app/ux/UxTokens;->BG:I

    .line 69
    const/4 p0, -0x1

    sput p0, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    .line 70
    const v0, -0x111112

    sput v0, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    .line 71
    const v1, -0x1b1b19

    sput v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    .line 72
    const v1, -0xf5f5f6

    sput v1, Lcom/termux/app/ux/UxTokens;->INK:I

    .line 73
    const v1, -0xe5e5e6

    sput v1, Lcom/termux/app/ux/UxTokens;->INK_2:I

    .line 74
    const v1, -0x757576

    sput v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    .line 75
    sput p0, Lcom/termux/app/ux/UxTokens;->ON_INK:I

    .line 76
    const p0, -0xf0f10

    sput p0, Lcom/termux/app/ux/UxTokens;->PRESS:I

    .line 77
    sput v0, Lcom/termux/app/ux/UxTokens;->TRACK:I

    .line 79
    :goto_0
    return-void
.end method

.method public static bodyFace()Landroid/graphics/Typeface;
    .locals 2

    .line 134
    :try_start_0
    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 135
    :catchall_0
    move-exception v0

    .line 136
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;
    .locals 1

    .line 178
    const/16 v0, 0x10

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static cardBg(Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;
    .locals 12

    .line 182
    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    .line 184
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 185
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 186
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 187
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 188
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 190
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 191
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 192
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 193
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr p1, v5

    const/4 v5, 0x0

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 194
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v5, 0x66ffffff

    invoke-virtual {v3, p1, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 196
    new-instance v6, Landroid/graphics/drawable/LayerDrawable;

    const/4 p1, 0x2

    new-array p1, p1, [Landroid/graphics/drawable/Drawable;

    aput-object v0, p1, v1

    aput-object v3, p1, v4

    invoke-direct {v6, p1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 197
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 198
    const/4 v7, 0x1

    move v9, v8

    move v10, v8

    move v11, v8

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 199
    return-object v6
.end method

.method public static dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 286
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 287
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 288
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 289
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 290
    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 113
    if-nez p0, :cond_0

    .line 114
    float-to-int p0, p1

    return p0

    .line 116
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static dp(Landroid/view/View;F)I
    .locals 0

    .line 120
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    :goto_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static field(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 7

    .line 266
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 267
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 268
    sget v2, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 269
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 270
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sget v6, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 272
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 273
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 274
    sget v6, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 275
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 276
    invoke-static {p0, v3}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sget v2, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-virtual {v4, p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 278
    new-instance p0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 279
    const v2, 0x101009c

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p0, v2, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 280
    new-array v1, v1, [I

    invoke-virtual {p0, v1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 281
    return-object p0
.end method

.method public static figureFace()Landroid/graphics/Typeface;
    .locals 2

    .line 143
    :try_start_0
    const-string v0, "sans-serif"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 144
    :catchall_0
    move-exception v0

    .line 145
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static isNight()Z
    .locals 1

    .line 47
    sget-boolean v0, Lcom/termux/app/ux/UxTokens;->night:Z

    return v0
.end method

.method public static outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 253
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 254
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 255
    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 256
    const/16 v1, 0x3e7

    if-lt p1, v1, :cond_0

    const p1, 0x4479c000    # 999.0f

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    :goto_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 257
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sget p1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 258
    return-object v0
.end method

.method public static pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 295
    if-eqz p1, :cond_0

    sget p1, Lcom/termux/app/ux/UxTokens;->INK:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    :goto_0
    const/16 v0, 0x3e7

    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static raise(Landroid/view/View;)V
    .locals 3

    .line 221
    if-nez p0, :cond_0

    .line 222
    return-void

    .line 225
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/view/View;F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 226
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/view/View;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 228
    goto :goto_0

    .line 227
    :catchall_0
    move-exception p0

    .line 229
    :goto_0
    return-void
.end method

.method public static settle(Landroid/view/View;)V
    .locals 3

    .line 232
    if-nez p0, :cond_0

    .line 233
    return-void

    .line 236
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 237
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/view/View;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    goto :goto_0

    .line 238
    :catchall_0
    move-exception p0

    .line 240
    :goto_0
    return-void
.end method

.method public static solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 244
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 245
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 246
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 247
    const/16 p1, 0x3e7

    if-lt p2, p1, :cond_0

    const p1, 0x4479c000    # 999.0f

    goto :goto_0

    :cond_0
    int-to-float p1, p2

    :goto_0
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 248
    return-object v0
.end method

.method public static tabular(Landroid/widget/TextView;)V
    .locals 1

    .line 151
    if-nez p0, :cond_0

    .line 152
    return-void

    .line 155
    :cond_0
    :try_start_0
    const-string v0, "tnum"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setFontFeatureSettings(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    goto :goto_0

    .line 156
    :catchall_0
    move-exception p0

    .line 158
    :goto_0
    return-void
.end method

.method public static titleFace()Landroid/graphics/Typeface;
    .locals 2

    .line 126
    :try_start_0
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 127
    :catchall_0
    move-exception v0

    .line 128
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static tracking(Landroid/widget/TextView;F)V
    .locals 0

    .line 162
    if-nez p0, :cond_0

    .line 163
    return-void

    .line 166
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    goto :goto_0

    .line 167
    :catchall_0
    move-exception p0

    .line 169
    :goto_0
    return-void
.end method
