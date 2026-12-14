.class final Lcom/termux/app/ux/UxFilesView$Glyph;
.super Landroid/view/View;
.source "UxFilesView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFilesView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Glyph"
.end annotation


# static fields
.field static final CHEVRON:I = 0x1

.field static final CLOSE:I = 0x6

.field static final FILE:I = 0x8

.field static final FOLDER:I = 0x7

.field static final MORE:I = 0x4

.field static final REFRESH:I = 0x3

.field static final SEARCH:I = 0x0

.field static final SORT:I = 0x2

.field static final UP:I = 0x5


# instance fields
.field private color:I

.field private final fillPaint:Landroid/graphics/Paint;

.field private inset:I

.field private kind:I

.field private final path:Landroid/graphics/Path;

.field private final strokePaint:Landroid/graphics/Paint;

.field private vector:Landroid/graphics/drawable/Drawable;


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 2121
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2111
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    .line 2112
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    .line 2113
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    .line 2122
    iput p2, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->kind:I

    .line 2123
    iput p3, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->color:I

    .line 2124
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2125
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 2126
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 2127
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2128
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2129
    iget-object p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2130
    return-void
.end method

.method private drawGlyph(Landroid/graphics/Canvas;F)V
    .locals 18

    .line 2205
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v7, p2

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 2206
    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    const v4, 0x3fb33333    # 1.4f

    mul-float/2addr v2, v4

    const v5, 0x3d7df3b6    # 0.062f

    mul-float/2addr v5, v7

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2207
    iget v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->kind:I

    const v3, 0x3e8f5c29    # 0.28f

    const v6, 0x3e851eb8    # 0.26f

    const v8, 0x3f3d70a4    # 0.74f

    const v9, 0x3e99999a    # 0.3f

    const v10, 0x3e75c28f    # 0.24f

    const v11, 0x3f23d70a    # 0.64f

    const v12, 0x3ee147ae    # 0.44f

    const v13, 0x3f19999a    # 0.6f

    const v14, 0x3f428f5c    # 0.76f

    const v15, 0x3ecccccd    # 0.4f

    const/high16 v16, 0x3f000000    # 0.5f

    const v17, 0x3f5c28f6    # 0.86f

    packed-switch v2, :pswitch_data_0

    .line 2273
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2274
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v3, v7, v9

    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v7

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2275
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v5, v7, v13

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2276
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v6, v7, v14

    const v8, 0x3e9eb852    # 0.31f

    mul-float/2addr v8, v7

    invoke-virtual {v2, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2277
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v7, v7, v17

    invoke-virtual {v2, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2278
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2279
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 2280
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2281
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2282
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2283
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v5, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2284
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2285
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 2262
    :pswitch_0
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2263
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v7

    const v4, 0x3f47ae14    # 0.78f

    mul-float/2addr v4, v7

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2264
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v5, v7, v6

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2265
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v3, v7, v15

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2266
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v3, v7, v16

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, v7

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2267
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v3, v7, v17

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2268
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2269
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 2270
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2271
    goto/16 :goto_0

    .line 2258
    :pswitch_1
    mul-float v2, v7, v3

    const v3, 0x3f3851ec    # 0.72f

    mul-float v4, v7, v3

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    move v3, v2

    move v5, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2259
    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    move v2, v4

    move v4, v3

    move v5, v2

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2260
    goto/16 :goto_0

    .line 2220
    :pswitch_2
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2221
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v3, v7, v10

    mul-float v4, v7, v13

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2222
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v3, v7, v16

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v7

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2223
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v5, v7, v14

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2224
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2225
    move v2, v3

    mul-float v3, v7, v15

    const v4, 0x3f51eb85    # 0.82f

    mul-float v5, v7, v4

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2226
    goto/16 :goto_0

    .line 2252
    :pswitch_3
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2253
    mul-float v2, v7, v6

    mul-float v3, v7, v16

    const v4, 0x3dae147b    # 0.085f

    mul-float/2addr v4, v7

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2254
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v3, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2255
    mul-float v2, v7, v8

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2256
    goto/16 :goto_0

    .line 2235
    :pswitch_4
    const-string v2, "ux_ic_reload"

    invoke-direct {v0, v1, v7, v2}, Lcom/termux/app/ux/UxFilesView$Glyph;->drawVector(Landroid/graphics/Canvas;FLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2236
    goto/16 :goto_0

    .line 2238
    :cond_0
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2239
    mul-float v2, v7, v3

    .line 2240
    new-instance v3, Landroid/graphics/RectF;

    mul-float v4, v7, v16

    sub-float v5, v4, v2

    add-float v6, v4, v2

    invoke-direct {v3, v5, v5, v6, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2242
    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    const/high16 v6, -0x3d900000    # -60.0f

    const/high16 v7, 0x438c0000    # 280.0f

    invoke-virtual {v5, v3, v6, v7}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 2243
    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2245
    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 2246
    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v17, v17, v2

    add-float v5, v4, v17

    sub-float v6, v4, v17

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2247
    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    const v5, 0x3fab851f    # 1.34f

    mul-float/2addr v5, v2

    add-float/2addr v5, v4

    mul-float/2addr v13, v2

    sub-float v6, v4, v13

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2248
    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    const v5, 0x3fae147b    # 1.36f

    mul-float/2addr v5, v2

    add-float/2addr v5, v4

    const v6, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, v6

    sub-float/2addr v4, v2

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2249
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2250
    goto/16 :goto_0

    .line 2228
    :pswitch_5
    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 2229
    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    mul-float/2addr v2, v4

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2230
    const v2, 0x3e3851ec    # 0.18f

    mul-float/2addr v2, v7

    mul-float v3, v7, v9

    mul-float v4, v7, v17

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2231
    const v1, 0x3f051eb8    # 0.52f

    mul-float v3, v7, v1

    mul-float v4, v7, v11

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    move v5, v3

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2232
    mul-float v3, v7, v8

    mul-float v4, v7, v12

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2233
    goto :goto_0

    .line 2213
    :pswitch_6
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 2214
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v3, v7, v15

    mul-float v4, v7, v10

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 2215
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    const v4, 0x3f28f5c3    # 0.66f

    mul-float/2addr v4, v7

    mul-float v5, v7, v16

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2216
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    mul-float v4, v7, v14

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 2217
    iget-object v2, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 2218
    goto :goto_0

    .line 2209
    :pswitch_7
    mul-float v2, v7, v12

    const v3, 0x3e8a3d71    # 0.27f

    mul-float/2addr v3, v7

    iget-object v4, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2210
    mul-float v2, v7, v11

    mul-float v4, v7, v17

    iget-object v6, v0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    move v3, v2

    move v5, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 2211
    nop

    .line 2288
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private drawVector(Landroid/graphics/Canvas;FLjava/lang/String;)Z
    .locals 4

    .line 2173
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->vector:Landroid/graphics/drawable/Drawable;

    .line 2174
    if-nez v0, :cond_2

    .line 2176
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    .line 2177
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 2176
    invoke-virtual {v1, p3, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    .line 2178
    if-nez p3, :cond_0

    .line 2179
    return v0

    .line 2181
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {v1, p3, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 2182
    if-nez p3, :cond_1

    .line 2183
    return v0

    .line 2185
    :cond_1
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 2186
    iput-object p3, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->vector:Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2189
    move-object v0, p3

    goto :goto_0

    .line 2187
    :catchall_0
    move-exception p1

    .line 2188
    return v0

    .line 2192
    :cond_2
    :goto_0
    :try_start_1
    iget p3, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->color:I

    invoke-virtual {v0, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2194
    goto :goto_1

    .line 2193
    :catchall_1
    move-exception p3

    .line 2197
    :goto_1
    const p3, 0x3f70a3d7    # 0.94f

    mul-float/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/4 v1, 0x1

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 2198
    int-to-float v2, p3

    sub-float/2addr p2, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 2199
    add-int/2addr p3, p2

    invoke-virtual {v0, p2, p2, p3, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 2200
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 2201
    return v1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 2152
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->inset:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 2153
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->inset:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    .line 2154
    if-lez v0, :cond_1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 2157
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 2158
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 2159
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v0

    div-float/2addr v3, v2

    .line 2160
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 2161
    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2162
    invoke-direct {p0, p1, v0}, Lcom/termux/app/ux/UxFilesView$Glyph;->drawGlyph(Landroid/graphics/Canvas;F)V

    .line 2163
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 2164
    return-void

    .line 2155
    :cond_1
    :goto_0
    return-void
.end method

.method setGlyphColor(I)V
    .locals 1

    .line 2144
    iput p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->color:I

    .line 2145
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2146
    iget-object v0, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 2147
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->invalidate()V

    .line 2148
    return-void
.end method

.method setInset(I)V
    .locals 0

    .line 2139
    iput p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->inset:I

    .line 2140
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->invalidate()V

    .line 2141
    return-void
.end method

.method setKind(I)V
    .locals 0

    .line 2133
    iput p1, p0, Lcom/termux/app/ux/UxFilesView$Glyph;->kind:I

    .line 2134
    invoke-virtual {p0}, Lcom/termux/app/ux/UxFilesView$Glyph;->invalidate()V

    .line 2135
    return-void
.end method
