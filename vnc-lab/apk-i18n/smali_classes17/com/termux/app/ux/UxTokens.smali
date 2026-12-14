.class public final Lcom/termux/app/ux/UxTokens;
.super Ljava/lang/Object;
.source "UxTokens.java"


# static fields
.field public static final BG:I = -0xa0a0b

.field public static final BORDER:I = -0x1b1b19

.field public static final CARD_PAD:I = 0x12

.field public static final DANGER:I = -0x94cb

.field public static final FS_BODY:F = 14.0f

.field public static final FS_H1:F = 26.0f

.field public static final FS_H2:F = 17.0f

.field public static final FS_HERO:F = 40.0f

.field public static final FS_SMALL:F = 12.0f

.field public static final GAP:I = 0xe

.field public static final INK:I = -0xf5f5f6

.field public static final INK_2:I = -0xe5e5e6

.field public static final MUTED:I = -0x757576

.field public static final ON_INK:I = -0x1

.field public static final PAGE_PAD:I = 0x14

.field public static final PRESS:I = -0xf0f10

.field public static final RADIUS_CARD:I = 0x10

.field public static final RADIUS_CTL:I = 0xa

.field public static final RADIUS_PILL:I = 0x3e7

.field public static final SURFACE:I = -0x1

.field public static final SURFACE_2:I = -0x111112

.field public static final TRACK:I = -0x111112


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    return-void
.end method

.method public static applyCard(Landroid/view/View;)V
    .locals 2

    .line 169
    if-nez p0, :cond_0

    .line 170
    return-void

    .line 172
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 173
    invoke-static {v0}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 175
    const/high16 v1, 0x3f800000    # 1.0f

    :try_start_0
    invoke-static {v0, v1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    .line 176
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setClipToOutline(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    goto :goto_0

    .line 177
    :catchall_0
    move-exception p0

    .line 179
    :goto_0
    return-void
.end method

.method public static bodyFace()Landroid/graphics/Typeface;
    .locals 2

    .line 96
    :try_start_0
    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 97
    :catchall_0
    move-exception v0

    .line 98
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static cardBg(Landroid/content/Context;)Landroid/graphics/drawable/LayerDrawable;
    .locals 1

    .line 140
    const/16 v0, 0x10

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxTokens;->cardBg(Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static cardBg(Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;
    .locals 12

    .line 144
    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    .line 146
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 147
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 148
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 149
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 150
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v5, -0x1b1b19

    invoke-virtual {v0, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 152
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 153
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 154
    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 155
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr p1, v5

    const/4 v5, 0x0

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 156
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v5, 0x66ffffff

    invoke-virtual {v3, p1, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 158
    new-instance v6, Landroid/graphics/drawable/LayerDrawable;

    const/4 p1, 0x2

    new-array p1, p1, [Landroid/graphics/drawable/Drawable;

    aput-object v0, p1, v1

    aput-object v3, p1, v4

    invoke-direct {v6, p1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 159
    invoke-static {p0, v2}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 160
    const/4 v7, 0x1

    move v9, v8

    move v10, v8

    move v11, v8

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 161
    return-object v6
.end method

.method public static dot(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 248
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 249
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 250
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 251
    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 252
    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 75
    if-nez p0, :cond_0

    .line 76
    float-to-int p0, p1

    return p0

    .line 78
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

    .line 82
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
    .locals 8

    .line 228
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 229
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 230
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 231
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 232
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v4}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const v7, -0x1b1b19

    invoke-virtual {v0, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 234
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 235
    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 236
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 237
    invoke-static {p0, v3}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 238
    invoke-static {p0, v4}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {v6, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const v2, -0x757576

    invoke-virtual {v5, p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 240
    new-instance p0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 241
    const v2, 0x101009c

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p0, v2, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 242
    new-array v1, v1, [I

    invoke-virtual {p0, v1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 243
    return-object p0
.end method

.method public static figureFace()Landroid/graphics/Typeface;
    .locals 2

    .line 105
    :try_start_0
    const-string v0, "sans-serif"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 106
    :catchall_0
    move-exception v0

    .line 107
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static outline(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 215
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 216
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 217
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 218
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

    .line 219
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const p1, -0x1b1b19

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 220
    return-object v0
.end method

.method public static pill(Landroid/content/Context;Z)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 257
    if-eqz p1, :cond_0

    const p1, -0xf5f5f6

    goto :goto_0

    :cond_0
    const p1, -0x111112

    :goto_0
    const/16 v0, 0x3e7

    invoke-static {p0, p1, v0}, Lcom/termux/app/ux/UxTokens;->solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static raise(Landroid/view/View;)V
    .locals 3

    .line 183
    if-nez p0, :cond_0

    .line 184
    return-void

    .line 187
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

    .line 188
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/view/View;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    goto :goto_0

    .line 189
    :catchall_0
    move-exception p0

    .line 191
    :goto_0
    return-void
.end method

.method public static settle(Landroid/view/View;)V
    .locals 3

    .line 194
    if-nez p0, :cond_0

    .line 195
    return-void

    .line 198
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

    .line 199
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Lcom/termux/app/ux/UxTokens;->dp(Landroid/view/View;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    goto :goto_0

    .line 200
    :catchall_0
    move-exception p0

    .line 202
    :goto_0
    return-void
.end method

.method public static solid(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 206
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 207
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 208
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 209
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

    .line 210
    return-object v0
.end method

.method public static tabular(Landroid/widget/TextView;)V
    .locals 1

    .line 113
    if-nez p0, :cond_0

    .line 114
    return-void

    .line 117
    :cond_0
    :try_start_0
    const-string v0, "tnum"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setFontFeatureSettings(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    goto :goto_0

    .line 118
    :catchall_0
    move-exception p0

    .line 120
    :goto_0
    return-void
.end method

.method public static titleFace()Landroid/graphics/Typeface;
    .locals 2

    .line 88
    :try_start_0
    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 89
    :catchall_0
    move-exception v0

    .line 90
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static tracking(Landroid/widget/TextView;F)V
    .locals 0

    .line 124
    if-nez p0, :cond_0

    .line 125
    return-void

    .line 128
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    goto :goto_0

    .line 129
    :catchall_0
    move-exception p0

    .line 131
    :goto_0
    return-void
.end method
