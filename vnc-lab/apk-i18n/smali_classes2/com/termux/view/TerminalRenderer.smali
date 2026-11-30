.class public final Lcom/termux/view/TerminalRenderer;
.super Ljava/lang/Object;
.source "TerminalRenderer.java"


# instance fields
.field private final asciiMeasures:[F

.field private final mFontAscent:I

.field final mFontLineSpacing:I

.field final mFontLineSpacingAndAscent:I

.field final mFontWidth:F

.field private final mTextPaint:Landroid/graphics/Paint;

.field final mTextSize:I

.field final mTypeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(ILandroid/graphics/Typeface;)V
    .locals 6
    .param p1, "textSize"    # I
    .param p2, "typeface"    # Landroid/graphics/Typeface;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    .line 38
    const/16 v0, 0x7f

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/termux/view/TerminalRenderer;->asciiMeasures:[F

    .line 41
    iput p1, p0, Lcom/termux/view/TerminalRenderer;->mTextSize:I

    .line 42
    iput-object p2, p0, Lcom/termux/view/TerminalRenderer;->mTypeface:Landroid/graphics/Typeface;

    .line 44
    iget-object v0, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 45
    iget-object v0, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 46
    iget-object v0, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    int-to-float v2, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 48
    iget-object v0, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontSpacing()F

    move-result v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    iput v0, p0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    .line 49
    iget-object v0, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    iput v0, p0, Lcom/termux/view/TerminalRenderer;->mFontAscent:I

    .line 50
    iget v0, p0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    iget v2, p0, Lcom/termux/view/TerminalRenderer;->mFontAscent:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    .line 51
    iget-object v0, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    const-string v2, "X"

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/termux/view/TerminalRenderer;->asciiMeasures:[F

    array-length v3, v3

    if-ge v2, v3, :cond_0

    .line 55
    int-to-char v3, v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 56
    iget-object v3, p0, Lcom/termux/view/TerminalRenderer;->asciiMeasures:[F

    iget-object v5, p0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v0, v4, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v4

    aput v4, v3, v2

    .line 54
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 58
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method private drawTextRun(Landroid/graphics/Canvas;[C[IFIIIIFIIJZ)V
    .locals 32
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "text"    # [C
    .param p3, "palette"    # [I
    .param p4, "y"    # F
    .param p5, "startColumn"    # I
    .param p6, "runWidthColumns"    # I
    .param p7, "startCharIndex"    # I
    .param p8, "runWidthChars"    # I
    .param p9, "mes"    # F
    .param p10, "cursor"    # I
    .param p11, "cursorStyle"    # I
    .param p12, "textStyle"    # J
    .param p14, "reverseVideo"    # Z

    .line 185
    move-object/from16 v0, p0

    move/from16 v1, p6

    move/from16 v2, p10

    move/from16 v3, p11

    invoke-static/range {p12 .. p13}, Lcom/termux/terminal/TextStyle;->decodeForeColor(J)I

    move-result v4

    .line 186
    .local v4, "foreColor":I
    invoke-static/range {p12 .. p13}, Lcom/termux/terminal/TextStyle;->decodeEffect(J)I

    move-result v5

    .line 187
    .local v5, "effect":I
    invoke-static/range {p12 .. p13}, Lcom/termux/terminal/TextStyle;->decodeBackColor(J)I

    move-result v6

    .line 188
    .local v6, "backColor":I
    and-int/lit8 v7, v5, 0x9

    const/4 v8, 0x0

    if-eqz v7, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    .line 189
    .local v7, "bold":Z
    :goto_0
    and-int/lit8 v10, v5, 0x4

    if-eqz v10, :cond_1

    const/4 v10, 0x1

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    .line 190
    .local v10, "underline":Z
    :goto_1
    and-int/lit8 v11, v5, 0x2

    if-eqz v11, :cond_2

    const/4 v11, 0x1

    goto :goto_2

    :cond_2
    const/4 v11, 0x0

    .line 191
    .local v11, "italic":Z
    :goto_2
    and-int/lit8 v12, v5, 0x40

    if-eqz v12, :cond_3

    const/4 v12, 0x1

    goto :goto_3

    :cond_3
    const/4 v12, 0x0

    .line 192
    .local v12, "strikeThrough":Z
    :goto_3
    and-int/lit16 v13, v5, 0x100

    if-eqz v13, :cond_4

    const/4 v13, 0x1

    goto :goto_4

    :cond_4
    const/4 v13, 0x0

    .line 194
    .local v13, "dim":Z
    :goto_4
    const/high16 v14, -0x1000000

    and-int v15, v4, v14

    if-eq v15, v14, :cond_6

    .line 196
    if-eqz v7, :cond_5

    if-ltz v4, :cond_5

    const/16 v15, 0x8

    if-ge v4, v15, :cond_5

    add-int/lit8 v4, v4, 0x8

    .line 197
    :cond_5
    aget v4, p3, v4

    .line 200
    :cond_6
    and-int v15, v6, v14

    if-eq v15, v14, :cond_7

    .line 201
    aget v6, p3, v6

    .line 205
    :cond_7
    and-int/lit8 v15, v5, 0x10

    if-eqz v15, :cond_8

    const/4 v8, 0x1

    :cond_8
    xor-int v8, p14, v8

    .line 206
    .local v8, "reverseVideoHere":Z
    if-eqz v8, :cond_9

    .line 207
    move v15, v4

    .line 208
    .local v15, "tmp":I
    move v4, v6

    .line 209
    move v6, v15

    .line 212
    .end local v15    # "tmp":I
    :cond_9
    move/from16 v15, p5

    const/high16 v16, -0x1000000

    int-to-float v14, v15

    iget v9, v0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    mul-float v14, v14, v9

    .line 213
    .local v14, "left":F
    int-to-float v9, v1

    move/from16 v18, v5

    .end local v5    # "effect":I
    .local v18, "effect":I
    iget v5, v0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    mul-float v9, v9, v5

    add-float/2addr v9, v14

    .line 215
    .local v9, "right":F
    iget v5, v0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    div-float v5, p9, v5

    .line 216
    .end local p9    # "mes":F
    .local v5, "mes":F
    const/16 v19, 0x0

    .line 217
    .local v19, "savedMatrix":Z
    move/from16 p9, v5

    .end local v5    # "mes":F
    .restart local p9    # "mes":F
    int-to-float v5, v1

    sub-float v5, p9, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    move/from16 v20, v8

    move/from16 v21, v9

    .end local v8    # "reverseVideoHere":Z
    .end local v9    # "right":F
    .local v20, "reverseVideoHere":Z
    .local v21, "right":F
    float-to-double v8, v5

    const-wide v22, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v5, v8, v22

    if-lez v5, :cond_a

    .line 218
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 219
    int-to-float v5, v1

    div-float v5, v5, p9

    const/high16 v8, 0x3f800000    # 1.0f

    move-object/from16 v9, p1

    invoke-virtual {v9, v5, v8}, Landroid/graphics/Canvas;->scale(FF)V

    .line 220
    int-to-float v5, v1

    div-float v5, p9, v5

    mul-float v14, v14, v5

    .line 221
    int-to-float v5, v1

    div-float v5, p9, v5

    mul-float v5, v5, v21

    .line 222
    .end local v21    # "right":F
    .local v5, "right":F
    const/16 v19, 0x1

    move/from16 v25, v5

    move/from16 v23, v14

    goto :goto_5

    .line 217
    .end local v5    # "right":F
    .restart local v21    # "right":F
    :cond_a
    move-object/from16 v9, p1

    move/from16 v25, v21

    move/from16 v23, v14

    .line 225
    .end local v14    # "left":F
    .end local v21    # "right":F
    .local v23, "left":F
    .local v25, "right":F
    :goto_5
    const/16 v5, 0x101

    aget v5, p3, v5

    if-eq v6, v5, :cond_b

    .line 227
    iget-object v5, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 228
    iget v5, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    int-to-float v5, v5

    sub-float v5, p4, v5

    iget v8, v0, Lcom/termux/view/TerminalRenderer;->mFontAscent:I

    int-to-float v8, v8

    add-float v24, v5, v8

    iget-object v5, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    move/from16 v26, p4

    move-object/from16 v27, v5

    move-object/from16 v22, v9

    invoke-virtual/range {v22 .. v27}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 231
    :cond_b
    if-eqz v2, :cond_e

    .line 232
    iget-object v5, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 233
    iget v5, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    iget v8, v0, Lcom/termux/view/TerminalRenderer;->mFontAscent:I

    sub-int/2addr v5, v8

    int-to-float v5, v5

    .line 234
    .local v5, "cursorHeight":F
    const/high16 v8, 0x40800000    # 4.0f

    const/4 v9, 0x1

    if-ne v3, v9, :cond_c

    div-float/2addr v5, v8

    goto :goto_6

    .line 235
    :cond_c
    const/4 v9, 0x2

    if-ne v3, v9, :cond_d

    sub-float v9, v25, v23

    const/high16 v14, 0x40400000    # 3.0f

    mul-float v9, v9, v14

    div-float/2addr v9, v8

    sub-float v25, v25, v9

    .line 236
    :cond_d
    :goto_6
    sub-float v24, p4, v5

    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    move-object/from16 v22, p1

    move/from16 v26, p4

    move-object/from16 v27, v8

    invoke-virtual/range {v22 .. v27}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v5, v25

    goto :goto_7

    .line 231
    .end local v5    # "cursorHeight":F
    :cond_e
    move/from16 v5, v25

    .line 239
    .end local v25    # "right":F
    .local v5, "right":F
    :goto_7
    and-int/lit8 v8, v18, 0x20

    if-nez v8, :cond_12

    .line 240
    if-eqz v13, :cond_f

    .line 241
    shr-int/lit8 v8, v4, 0x10

    and-int/lit16 v8, v8, 0xff

    .line 242
    .local v8, "red":I
    shr-int/lit8 v9, v4, 0x8

    and-int/lit16 v9, v9, 0xff

    .line 243
    .local v9, "green":I
    and-int/lit16 v14, v4, 0xff

    .line 246
    .local v14, "blue":I
    mul-int/lit8 v17, v8, 0x2

    div-int/lit8 v17, v17, 0x3

    .line 247
    .end local v8    # "red":I
    .local v17, "red":I
    mul-int/lit8 v8, v9, 0x2

    div-int/lit8 v8, v8, 0x3

    .line 248
    .end local v9    # "green":I
    .local v8, "green":I
    mul-int/lit8 v9, v14, 0x2

    div-int/lit8 v9, v9, 0x3

    .line 249
    .end local v14    # "blue":I
    .local v9, "blue":I
    shl-int/lit8 v14, v17, 0x10

    add-int v14, v14, v16

    shl-int/lit8 v16, v8, 0x8

    add-int v14, v14, v16

    add-int v4, v14, v9

    .line 252
    .end local v8    # "green":I
    .end local v9    # "blue":I
    .end local v17    # "red":I
    :cond_f
    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 253
    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    .line 254
    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    if-eqz v11, :cond_10

    const v9, -0x414ccccd    # -0.35f

    goto :goto_8

    :cond_10
    const/4 v9, 0x0

    :goto_8
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setTextSkewX(F)V

    .line 255
    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setStrikeThruText(Z)V

    .line 256
    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 259
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x17

    if-lt v8, v9, :cond_11

    .line 260
    iget v8, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    int-to-float v8, v8

    sub-float v29, p4, v8

    const/16 v30, 0x0

    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    move/from16 v26, p7

    move/from16 v27, p8

    move-object/from16 v22, p1

    move/from16 v24, p7

    move/from16 v25, p8

    move-object/from16 v31, v8

    move/from16 v28, v23

    move-object/from16 v23, p2

    .end local v23    # "left":F
    .local v28, "left":F
    invoke-virtual/range {v22 .. v31}, Landroid/graphics/Canvas;->drawTextRun([CIIIIFFZLandroid/graphics/Paint;)V

    move/from16 v23, v28

    .end local v28    # "left":F
    .restart local v23    # "left":F
    goto :goto_9

    .line 262
    :cond_11
    iget v8, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    int-to-float v8, v8

    sub-float v27, p4, v8

    iget-object v8, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    move-object/from16 v22, p1

    move/from16 v24, p7

    move/from16 v25, p8

    move-object/from16 v28, v8

    move/from16 v26, v23

    move-object/from16 v23, p2

    .end local v23    # "left":F
    .local v26, "left":F
    invoke-virtual/range {v22 .. v28}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    move/from16 v23, v26

    .line 266
    .end local v26    # "left":F
    .restart local v23    # "left":F
    :cond_12
    :goto_9
    if-eqz v19, :cond_13

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 267
    :cond_13
    return-void
.end method


# virtual methods
.method public getFontLineSpacing()I
    .locals 1

    .line 274
    iget v0, p0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    return v0
.end method

.method public getFontWidth()F
    .locals 1

    .line 270
    iget v0, p0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    return v0
.end method

.method public final render(Lcom/termux/terminal/TerminalEmulator;Landroid/graphics/Canvas;IIIII)V
    .locals 52
    .param p1, "mEmulator"    # Lcom/termux/terminal/TerminalEmulator;
    .param p2, "canvas"    # Landroid/graphics/Canvas;
    .param p3, "topRow"    # I
    .param p4, "selectionY1"    # I
    .param p5, "selectionY2"    # I
    .param p6, "selectionX1"    # I
    .param p7, "selectionX2"    # I

    .line 63
    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move-object/from16 v1, p2

    move/from16 v2, p4

    move/from16 v3, p5

    invoke-virtual {v15}, Lcom/termux/terminal/TerminalEmulator;->isReverseVideo()Z

    move-result v16

    .line 64
    .local v16, "reverseVideo":Z
    iget v4, v15, Lcom/termux/terminal/TerminalEmulator;->mRows:I

    add-int v4, p3, v4

    .line 65
    .local v4, "endRow":I
    iget v5, v15, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    .line 66
    .local v5, "columns":I
    invoke-virtual {v15}, Lcom/termux/terminal/TerminalEmulator;->getCursorCol()I

    move-result v17

    .line 67
    .local v17, "cursorCol":I
    invoke-virtual {v15}, Lcom/termux/terminal/TerminalEmulator;->getCursorRow()I

    move-result v6

    .line 68
    .local v6, "cursorRow":I
    invoke-virtual {v15}, Lcom/termux/terminal/TerminalEmulator;->shouldCursorBeVisible()Z

    move-result v18

    .line 69
    .local v18, "cursorVisible":Z
    invoke-virtual {v15}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v7

    .line 70
    .local v7, "screen":Lcom/termux/terminal/TerminalBuffer;
    iget-object v8, v15, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    iget-object v8, v8, Lcom/termux/terminal/TerminalColors;->mCurrentColors:[I

    .line 71
    .local v8, "palette":[I
    invoke-virtual {v15}, Lcom/termux/terminal/TerminalEmulator;->getCursorStyle()I

    move-result v11

    .line 73
    .local v11, "cursorShape":I
    if-eqz v16, :cond_0

    .line 74
    const/16 v9, 0x100

    aget v9, v8, v9

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v9, v10}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 76
    :cond_0
    iget v9, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacingAndAscent:I

    int-to-float v9, v9

    .line 77
    .local v9, "heightOffset":F
    move/from16 v10, p3

    .local v10, "row":I
    :goto_0
    if-ge v10, v4, :cond_1f

    .line 78
    iget v12, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    int-to-float v12, v12

    add-float/2addr v9, v12

    .line 80
    if-ne v10, v6, :cond_1

    if-eqz v18, :cond_1

    move/from16 v12, v17

    goto :goto_1

    :cond_1
    const/4 v12, -0x1

    .line 81
    .local v12, "cursorX":I
    :goto_1
    const/4 v13, -0x1

    .local v13, "selx1":I
    const/4 v14, -0x1

    .line 82
    .local v14, "selx2":I
    if-lt v10, v2, :cond_4

    if-gt v10, v3, :cond_4

    .line 83
    if-ne v10, v2, :cond_2

    move/from16 v13, p6

    .line 84
    :cond_2
    if-ne v10, v3, :cond_3

    move/from16 v2, p7

    goto :goto_2

    :cond_3
    iget v2, v15, Lcom/termux/terminal/TerminalEmulator;->mColumns:I

    :goto_2
    move v14, v2

    move v2, v13

    move v13, v14

    goto :goto_3

    .line 87
    :cond_4
    move v2, v13

    move v13, v14

    .end local v14    # "selx2":I
    .local v2, "selx1":I
    .local v13, "selx2":I
    :goto_3
    invoke-virtual {v7, v10}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v14

    invoke-virtual {v7, v14}, Lcom/termux/terminal/TerminalBuffer;->allocateFullLineIfNecessary(I)Lcom/termux/terminal/TerminalRow;

    move-result-object v14

    .line 88
    .local v14, "lineObject":Lcom/termux/terminal/TerminalRow;
    iget-object v3, v14, Lcom/termux/terminal/TerminalRow;->mText:[C

    .line 89
    .local v3, "line":[C
    move/from16 v19, v4

    .end local v4    # "endRow":I
    .local v19, "endRow":I
    invoke-virtual {v14}, Lcom/termux/terminal/TerminalRow;->getSpaceUsed()I

    move-result v4

    .line 91
    .local v4, "charsUsedInLine":I
    const-wide/16 v20, 0x0

    .line 92
    .local v20, "lastRunStyle":J
    const/16 v22, 0x0

    .line 93
    .local v22, "lastRunInsideCursor":Z
    const/16 v23, 0x0

    .line 94
    .local v23, "lastRunInsideSelection":Z
    const/16 v24, -0x1

    .line 95
    .local v24, "lastRunStartColumn":I
    const/16 v25, 0x0

    .line 96
    .local v25, "lastRunStartIndex":I
    const/16 v26, 0x0

    .line 97
    .local v26, "lastRunFontWidthMismatch":Z
    const/16 v27, 0x0

    .line 98
    .local v27, "currentCharIndex":I
    const/16 v28, 0x0

    .line 100
    .local v28, "measuredWidthForRun":F
    const/16 v29, 0x0

    move/from16 v48, v22

    move/from16 v22, v4

    move/from16 v4, v48

    move/from16 v48, v23

    move/from16 v23, v6

    move/from16 v6, v48

    move/from16 v48, v24

    move-object/from16 v24, v7

    move/from16 v7, v48

    move/from16 v48, v27

    move-object/from16 v27, v8

    move/from16 v8, v48

    move/from16 v48, v29

    move/from16 v29, v9

    move/from16 v9, v48

    .local v4, "lastRunInsideCursor":Z
    .local v6, "lastRunInsideSelection":Z
    .local v7, "lastRunStartColumn":I
    .local v8, "currentCharIndex":I
    .local v9, "column":I
    .local v22, "charsUsedInLine":I
    .local v23, "cursorRow":I
    .local v24, "screen":Lcom/termux/terminal/TerminalBuffer;
    .local v27, "palette":[I
    .local v29, "heightOffset":F
    :goto_4
    const/16 v30, 0x102

    const/16 v31, 0x0

    const/16 v32, 0x1

    if-ge v9, v5, :cond_1a

    .line 101
    move/from16 v33, v5

    .end local v5    # "columns":I
    .local v33, "columns":I
    aget-char v5, v3, v8

    .line 102
    .local v5, "charAtIndex":C
    invoke-static {v5}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v34

    .line 103
    .local v34, "charIsHighsurrogate":Z
    move/from16 v35, v10

    .end local v10    # "row":I
    .local v35, "row":I
    if-eqz v34, :cond_5

    const/16 v36, 0x2

    goto :goto_5

    :cond_5
    const/16 v36, 0x1

    :goto_5
    move/from16 v37, v36

    .line 104
    .local v37, "charsForCodePoint":I
    if-eqz v34, :cond_6

    add-int/lit8 v36, v8, 0x1

    aget-char v10, v3, v36

    invoke-static {v5, v10}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v10

    goto :goto_6

    :cond_6
    move v10, v5

    .line 105
    .local v10, "codePoint":I
    :goto_6
    move/from16 v39, v5

    move/from16 v36, v6

    .end local v5    # "charAtIndex":C
    .end local v6    # "lastRunInsideSelection":Z
    .local v36, "lastRunInsideSelection":Z
    .local v39, "charAtIndex":C
    invoke-virtual {v14, v9}, Lcom/termux/terminal/TerminalRow;->getStyle(I)J

    move-result-wide v5

    .line 106
    .local v5, "style":J
    invoke-static {v5, v6}, Lcom/termux/terminal/TextStyle;->isTerminalBitmap(J)Z

    move-result v40

    if-eqz v40, :cond_8

    .line 107
    move/from16 v40, v11

    .end local v11    # "cursorShape":I
    .local v40, "cursorShape":I
    invoke-virtual {v15}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v11

    invoke-virtual {v11, v5, v6}, Lcom/termux/terminal/TerminalBuffer;->getSixelBitmap(J)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 108
    .local v11, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v11, :cond_7

    .line 109
    move-object/from16 v41, v14

    .end local v14    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .local v41, "lineObject":Lcom/termux/terminal/TerminalRow;
    int-to-float v14, v9

    move/from16 v30, v14

    iget v14, v0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    mul-float v14, v14, v30

    .line 110
    .local v14, "left":F
    iget v15, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    int-to-float v15, v15

    sub-float v15, v29, v15

    .line 111
    .local v15, "top":F
    move/from16 v42, v7

    .end local v7    # "lastRunStartColumn":I
    .local v42, "lastRunStartColumn":I
    invoke-virtual/range {p1 .. p1}, Lcom/termux/terminal/TerminalEmulator;->getScreen()Lcom/termux/terminal/TerminalBuffer;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Lcom/termux/terminal/TerminalBuffer;->getSixelRect(J)Landroid/graphics/Rect;

    move-result-object v7

    .line 112
    .local v7, "bitmapSrcRect":Landroid/graphics/Rect;
    move-wide/from16 v43, v5

    .end local v5    # "style":J
    .local v43, "style":J
    new-instance v5, Landroid/graphics/RectF;

    iget v6, v0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    add-float/2addr v6, v14

    move/from16 v45, v4

    .end local v4    # "lastRunInsideCursor":Z
    .local v45, "lastRunInsideCursor":Z
    iget v4, v0, Lcom/termux/view/TerminalRenderer;->mFontLineSpacing:I

    int-to-float v4, v4

    add-float/2addr v4, v15

    invoke-direct {v5, v14, v15, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 113
    .local v5, "bitmapDestRect":Landroid/graphics/RectF;
    const/4 v4, 0x0

    invoke-virtual {v1, v11, v7, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_7

    .line 108
    .end local v15    # "top":F
    .end local v41    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .end local v42    # "lastRunStartColumn":I
    .end local v43    # "style":J
    .end local v45    # "lastRunInsideCursor":Z
    .restart local v4    # "lastRunInsideCursor":Z
    .local v5, "style":J
    .local v7, "lastRunStartColumn":I
    .local v14, "lineObject":Lcom/termux/terminal/TerminalRow;
    :cond_7
    move/from16 v45, v4

    move-wide/from16 v43, v5

    move/from16 v42, v7

    move-object/from16 v41, v14

    .line 115
    .end local v4    # "lastRunInsideCursor":Z
    .end local v5    # "style":J
    .end local v7    # "lastRunStartColumn":I
    .end local v14    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .restart local v41    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .restart local v42    # "lastRunStartColumn":I
    .restart local v43    # "style":J
    .restart local v45    # "lastRunInsideCursor":Z
    :goto_7
    add-int/lit8 v9, v9, 0x1

    .line 116
    const/16 v28, 0x0

    .line 117
    const-wide/16 v20, 0x0

    .line 118
    const/4 v4, 0x0

    .line 119
    .end local v45    # "lastRunInsideCursor":Z
    .restart local v4    # "lastRunInsideCursor":Z
    add-int/lit8 v7, v9, 0x1

    .line 120
    .end local v42    # "lastRunStartColumn":I
    .restart local v7    # "lastRunStartColumn":I
    move/from16 v25, v8

    .line 121
    const/16 v26, 0x0

    .line 122
    add-int v8, v8, v37

    .line 123
    move-object/from16 v15, p1

    move/from16 v5, v33

    move/from16 v10, v35

    move/from16 v6, v36

    move/from16 v11, v40

    move-object/from16 v14, v41

    goto/16 :goto_4

    .line 125
    .end local v40    # "cursorShape":I
    .end local v41    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .end local v43    # "style":J
    .restart local v5    # "style":J
    .local v11, "cursorShape":I
    .restart local v14    # "lineObject":Lcom/termux/terminal/TerminalRow;
    :cond_8
    move/from16 v45, v4

    move-wide/from16 v43, v5

    move/from16 v42, v7

    move/from16 v40, v11

    move-object/from16 v41, v14

    .end local v4    # "lastRunInsideCursor":Z
    .end local v5    # "style":J
    .end local v7    # "lastRunStartColumn":I
    .end local v11    # "cursorShape":I
    .end local v14    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .restart local v40    # "cursorShape":I
    .restart local v41    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .restart local v42    # "lastRunStartColumn":I
    .restart local v43    # "style":J
    .restart local v45    # "lastRunInsideCursor":Z
    invoke-static {v10}, Lcom/termux/terminal/WcWidth;->width(I)I

    move-result v15

    .line 126
    .local v15, "codePointWcWidth":I
    if-eq v12, v9, :cond_a

    const/4 v4, 0x2

    if-ne v15, v4, :cond_9

    add-int/lit8 v5, v9, 0x1

    if-ne v12, v5, :cond_9

    goto :goto_8

    :cond_9
    const/4 v5, 0x0

    goto :goto_9

    :cond_a
    const/4 v4, 0x2

    :goto_8
    const/4 v5, 0x1

    .line 127
    .local v5, "insideCursor":Z
    :goto_9
    if-lt v9, v2, :cond_b

    if-gt v9, v13, :cond_b

    const/4 v6, 0x1

    goto :goto_a

    :cond_b
    const/4 v6, 0x0

    .line 133
    .local v6, "insideSelection":Z
    :goto_a
    iget-object v7, v0, Lcom/termux/view/TerminalRenderer;->asciiMeasures:[F

    array-length v7, v7

    if-ge v10, v7, :cond_c

    iget-object v7, v0, Lcom/termux/view/TerminalRenderer;->asciiMeasures:[F

    aget v7, v7, v10

    move/from16 v11, v37

    goto :goto_b

    :cond_c
    iget-object v7, v0, Lcom/termux/view/TerminalRenderer;->mTextPaint:Landroid/graphics/Paint;

    move/from16 v11, v37

    .end local v37    # "charsForCodePoint":I
    .local v11, "charsForCodePoint":I
    invoke-virtual {v7, v3, v8, v11}, Landroid/graphics/Paint;->measureText([CII)F

    move-result v7

    :goto_b
    move/from16 v37, v7

    .line 135
    .local v37, "measuredCodePointWidth":F
    iget v7, v0, Lcom/termux/view/TerminalRenderer;->mFontWidth:F

    div-float v7, v37, v7

    int-to-float v14, v15

    sub-float/2addr v7, v14

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    move v14, v5

    .end local v5    # "insideCursor":Z
    .local v14, "insideCursor":Z
    float-to-double v4, v7

    const-wide v46, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v7, v4, v46

    if-lez v7, :cond_d

    const/4 v4, 0x1

    goto :goto_c

    :cond_d
    const/4 v4, 0x0

    :goto_c
    move/from16 v46, v4

    .line 137
    .local v46, "fontWidthMismatch":Z
    cmp-long v4, v43, v20

    if-nez v4, :cond_10

    move/from16 v4, v45

    .end local v45    # "lastRunInsideCursor":Z
    .restart local v4    # "lastRunInsideCursor":Z
    if-ne v14, v4, :cond_f

    move/from16 v5, v36

    .end local v36    # "lastRunInsideSelection":Z
    .local v5, "lastRunInsideSelection":Z
    if-ne v6, v5, :cond_11

    if-nez v46, :cond_11

    if-eqz v26, :cond_e

    goto :goto_d

    :cond_e
    move v1, v4

    move/from16 v36, v11

    move/from16 v47, v13

    move/from16 v45, v15

    move/from16 v15, v22

    move/from16 v0, v28

    move/from16 v4, v29

    move/from16 v11, v40

    move/from16 v7, v42

    const/16 v38, 0x2

    move/from16 v40, v2

    move-object v2, v3

    move/from16 v28, v6

    move/from16 v42, v8

    move/from16 v29, v9

    move-wide/from16 v8, v20

    move-object/from16 v3, v27

    move v6, v5

    move/from16 v21, v10

    move/from16 v20, v12

    move/from16 v27, v14

    goto/16 :goto_10

    .end local v5    # "lastRunInsideSelection":Z
    .restart local v36    # "lastRunInsideSelection":Z
    :cond_f
    move/from16 v5, v36

    .end local v36    # "lastRunInsideSelection":Z
    .restart local v5    # "lastRunInsideSelection":Z
    goto :goto_d

    .end local v4    # "lastRunInsideCursor":Z
    .end local v5    # "lastRunInsideSelection":Z
    .restart local v36    # "lastRunInsideSelection":Z
    .restart local v45    # "lastRunInsideCursor":Z
    :cond_10
    move/from16 v5, v36

    move/from16 v4, v45

    .line 138
    .end local v36    # "lastRunInsideSelection":Z
    .end local v45    # "lastRunInsideCursor":Z
    .restart local v4    # "lastRunInsideCursor":Z
    .restart local v5    # "lastRunInsideSelection":Z
    :cond_11
    :goto_d
    if-eqz v9, :cond_17

    move/from16 v7, v42

    .end local v42    # "lastRunStartColumn":I
    .restart local v7    # "lastRunStartColumn":I
    if-ne v9, v7, :cond_12

    move/from16 v36, v25

    move/from16 v25, v5

    move v5, v7

    move/from16 v7, v36

    move/from16 v42, v8

    move/from16 v36, v11

    move/from16 v47, v13

    move/from16 v45, v15

    move/from16 v15, v22

    move/from16 v11, v40

    const/16 v38, 0x2

    move/from16 v40, v2

    move-object v2, v3

    move/from16 v22, v4

    move-object/from16 v3, v27

    move/from16 v4, v29

    move/from16 v29, v9

    move/from16 v27, v14

    move/from16 v9, v28

    move/from16 v28, v6

    move-wide/from16 v48, v20

    move/from16 v21, v10

    move/from16 v20, v12

    move-wide/from16 v12, v48

    goto/16 :goto_f

    .line 141
    :cond_12
    move/from16 v36, v6

    .end local v6    # "insideSelection":Z
    .local v36, "insideSelection":Z
    sub-int v6, v9, v7

    .line 142
    .local v6, "columnWidthSinceLastRun":I
    move/from16 v42, v8

    .end local v8    # "currentCharIndex":I
    .local v42, "currentCharIndex":I
    sub-int v8, v42, v25

    .line 143
    .local v8, "charsSinceLastRun":I
    if-eqz v4, :cond_13

    move/from16 v45, v15

    move-object/from16 v15, p1

    .end local v15    # "codePointWcWidth":I
    .local v45, "codePointWcWidth":I
    iget-object v0, v15, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    iget-object v0, v0, Lcom/termux/terminal/TerminalColors;->mCurrentColors:[I

    aget v0, v0, v30

    goto :goto_e

    .end local v45    # "codePointWcWidth":I
    .restart local v15    # "codePointWcWidth":I
    :cond_13
    move/from16 v45, v15

    move-object/from16 v15, p1

    .end local v15    # "codePointWcWidth":I
    .restart local v45    # "codePointWcWidth":I
    const/4 v0, 0x0

    .line 144
    .local v0, "cursorColor":I
    :goto_e
    const/16 v30, 0x0

    .line 145
    .local v30, "invertCursorTextColor":Z
    if-eqz v4, :cond_14

    if-nez v40, :cond_14

    .line 146
    const/16 v30, 0x1

    .line 148
    :cond_14
    if-nez v16, :cond_15

    if-nez v30, :cond_15

    if-eqz v5, :cond_16

    :cond_15
    const/16 v31, 0x1

    :cond_16
    move/from16 v15, v25

    move/from16 v25, v5

    move v5, v7

    move v7, v15

    move/from16 v47, v13

    move/from16 v15, v22

    const/16 v38, 0x2

    move/from16 v22, v4

    move/from16 v4, v29

    move/from16 v29, v9

    move/from16 v9, v28

    move/from16 v28, v36

    move/from16 v36, v11

    move/from16 v11, v40

    move/from16 v40, v2

    move-object v2, v3

    move-object/from16 v3, v27

    move/from16 v27, v14

    move/from16 v14, v31

    move/from16 v48, v0

    move-object/from16 v0, p0

    move/from16 v49, v10

    move/from16 v10, v48

    move-wide/from16 v50, v20

    move/from16 v21, v49

    move/from16 v20, v12

    move-wide/from16 v12, v50

    .end local v0    # "cursorColor":I
    .end local v13    # "selx2":I
    .end local v14    # "insideCursor":Z
    .local v2, "line":[C
    .local v3, "palette":[I
    .local v4, "heightOffset":F
    .local v5, "lastRunStartColumn":I
    .local v7, "lastRunStartIndex":I
    .local v9, "measuredWidthForRun":F
    .local v10, "cursorColor":I
    .local v11, "cursorShape":I
    .local v12, "lastRunStyle":J
    .local v15, "charsUsedInLine":I
    .local v20, "cursorX":I
    .local v21, "codePoint":I
    .local v22, "lastRunInsideCursor":Z
    .local v25, "lastRunInsideSelection":Z
    .local v27, "insideCursor":Z
    .local v28, "insideSelection":Z
    .local v29, "column":I
    .local v36, "charsForCodePoint":I
    .local v40, "selx1":I
    .local v47, "selx2":I
    invoke-direct/range {v0 .. v14}, Lcom/termux/view/TerminalRenderer;->drawTextRun(Landroid/graphics/Canvas;[C[IFIIIIFIIJZ)V

    goto :goto_f

    .line 138
    .end local v7    # "lastRunStartIndex":I
    .end local v21    # "codePoint":I
    .end local v30    # "invertCursorTextColor":Z
    .end local v36    # "charsForCodePoint":I
    .end local v45    # "codePointWcWidth":I
    .end local v47    # "selx2":I
    .local v2, "selx1":I
    .local v3, "line":[C
    .local v4, "lastRunInsideCursor":Z
    .local v5, "lastRunInsideSelection":Z
    .local v6, "insideSelection":Z
    .local v8, "currentCharIndex":I
    .local v9, "column":I
    .local v10, "codePoint":I
    .local v11, "charsForCodePoint":I
    .local v12, "cursorX":I
    .restart local v13    # "selx2":I
    .restart local v14    # "insideCursor":Z
    .local v15, "codePointWcWidth":I
    .local v20, "lastRunStyle":J
    .local v22, "charsUsedInLine":I
    .local v25, "lastRunStartIndex":I
    .local v27, "palette":[I
    .local v28, "measuredWidthForRun":F
    .local v29, "heightOffset":F
    .local v40, "cursorShape":I
    .local v42, "lastRunStartColumn":I
    :cond_17
    move/from16 v36, v11

    move/from16 v47, v13

    move/from16 v45, v15

    move/from16 v15, v22

    move/from16 v7, v25

    move/from16 v11, v40

    const/16 v38, 0x2

    move/from16 v40, v2

    move-object v2, v3

    move/from16 v22, v4

    move/from16 v25, v5

    move-object/from16 v3, v27

    move/from16 v4, v29

    move/from16 v5, v42

    move/from16 v42, v8

    move/from16 v29, v9

    move/from16 v27, v14

    move/from16 v9, v28

    move/from16 v28, v6

    move-wide/from16 v48, v20

    move/from16 v21, v10

    move/from16 v20, v12

    move-wide/from16 v12, v48

    .line 152
    .end local v6    # "insideSelection":Z
    .end local v8    # "currentCharIndex":I
    .end local v10    # "codePoint":I
    .end local v13    # "selx2":I
    .end local v14    # "insideCursor":Z
    .local v2, "line":[C
    .local v3, "palette":[I
    .local v4, "heightOffset":F
    .local v5, "lastRunStartColumn":I
    .restart local v7    # "lastRunStartIndex":I
    .local v9, "measuredWidthForRun":F
    .local v11, "cursorShape":I
    .local v12, "lastRunStyle":J
    .local v15, "charsUsedInLine":I
    .local v20, "cursorX":I
    .restart local v21    # "codePoint":I
    .local v22, "lastRunInsideCursor":Z
    .local v25, "lastRunInsideSelection":Z
    .local v27, "insideCursor":Z
    .local v28, "insideSelection":Z
    .local v29, "column":I
    .restart local v36    # "charsForCodePoint":I
    .local v40, "selx1":I
    .local v42, "currentCharIndex":I
    .restart local v45    # "codePointWcWidth":I
    .restart local v47    # "selx2":I
    :goto_f
    const/4 v0, 0x0

    .line 153
    .end local v9    # "measuredWidthForRun":F
    .local v0, "measuredWidthForRun":F
    move-wide/from16 v8, v43

    .line 154
    .end local v12    # "lastRunStyle":J
    .local v8, "lastRunStyle":J
    move/from16 v1, v27

    .line 155
    .end local v22    # "lastRunInsideCursor":Z
    .local v1, "lastRunInsideCursor":Z
    move/from16 v6, v28

    .line 156
    .end local v25    # "lastRunInsideSelection":Z
    .local v6, "lastRunInsideSelection":Z
    move/from16 v5, v29

    .line 157
    move/from16 v7, v42

    .line 158
    move/from16 v10, v46

    move/from16 v25, v7

    move/from16 v26, v10

    move v7, v5

    .line 160
    .end local v5    # "lastRunStartColumn":I
    .local v7, "lastRunStartColumn":I
    .local v25, "lastRunStartIndex":I
    :goto_10
    add-float v0, v0, v37

    .line 161
    add-int v5, v29, v45

    .line 162
    .end local v29    # "column":I
    .local v5, "column":I
    add-int v10, v42, v36

    .line 163
    .end local v42    # "currentCharIndex":I
    .local v10, "currentCharIndex":I
    :goto_11
    if-ge v10, v15, :cond_19

    invoke-static {v2, v10}, Lcom/termux/terminal/WcWidth;->width([CI)I

    move-result v12

    if-gtz v12, :cond_19

    .line 166
    aget-char v12, v2, v10

    invoke-static {v12}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v12

    if-eqz v12, :cond_18

    const/4 v12, 0x2

    goto :goto_12

    :cond_18
    const/4 v12, 0x1

    :goto_12
    add-int/2addr v10, v12

    goto :goto_11

    .line 168
    .end local v21    # "codePoint":I
    .end local v27    # "insideCursor":Z
    .end local v28    # "insideSelection":Z
    .end local v34    # "charIsHighsurrogate":Z
    .end local v36    # "charsForCodePoint":I
    .end local v37    # "measuredCodePointWidth":F
    .end local v39    # "charAtIndex":C
    .end local v43    # "style":J
    .end local v45    # "codePointWcWidth":I
    .end local v46    # "fontWidthMismatch":Z
    :cond_19
    move/from16 v28, v0

    move-object/from16 v27, v3

    move/from16 v29, v4

    move/from16 v22, v15

    move/from16 v12, v20

    move-object/from16 v14, v41

    move/from16 v13, v47

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move v4, v1

    move-object v3, v2

    move-wide/from16 v20, v8

    move v8, v10

    move/from16 v10, v35

    move/from16 v2, v40

    move-object/from16 v1, p2

    move v9, v5

    move/from16 v5, v33

    goto/16 :goto_4

    .line 100
    .end local v0    # "measuredWidthForRun":F
    .end local v1    # "lastRunInsideCursor":Z
    .end local v15    # "charsUsedInLine":I
    .end local v33    # "columns":I
    .end local v35    # "row":I
    .end local v40    # "selx1":I
    .end local v41    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .end local v47    # "selx2":I
    .local v2, "selx1":I
    .local v3, "line":[C
    .local v4, "lastRunInsideCursor":Z
    .local v5, "columns":I
    .local v8, "currentCharIndex":I
    .local v9, "column":I
    .local v10, "row":I
    .local v12, "cursorX":I
    .restart local v13    # "selx2":I
    .local v14, "lineObject":Lcom/termux/terminal/TerminalRow;
    .local v20, "lastRunStyle":J
    .local v22, "charsUsedInLine":I
    .local v27, "palette":[I
    .local v28, "measuredWidthForRun":F
    .local v29, "heightOffset":F
    :cond_1a
    move/from16 v40, v2

    move-object v2, v3

    move/from16 v33, v5

    move v5, v7

    move/from16 v42, v8

    move/from16 v35, v10

    move/from16 v47, v13

    move-object/from16 v41, v14

    move/from16 v15, v22

    move/from16 v7, v25

    move-object/from16 v3, v27

    move/from16 v22, v4

    move/from16 v25, v6

    move/from16 v4, v29

    move/from16 v29, v9

    move/from16 v9, v28

    move-wide/from16 v48, v20

    move/from16 v20, v12

    move-wide/from16 v12, v48

    .line 170
    .end local v6    # "lastRunInsideSelection":Z
    .end local v8    # "currentCharIndex":I
    .end local v10    # "row":I
    .end local v13    # "selx2":I
    .end local v14    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .end local v27    # "palette":[I
    .end local v28    # "measuredWidthForRun":F
    .end local v29    # "heightOffset":F
    .local v2, "line":[C
    .local v3, "palette":[I
    .local v4, "heightOffset":F
    .local v5, "lastRunStartColumn":I
    .local v7, "lastRunStartIndex":I
    .local v9, "measuredWidthForRun":F
    .local v12, "lastRunStyle":J
    .restart local v15    # "charsUsedInLine":I
    .local v20, "cursorX":I
    .local v22, "lastRunInsideCursor":Z
    .local v25, "lastRunInsideSelection":Z
    .restart local v33    # "columns":I
    .restart local v35    # "row":I
    .restart local v40    # "selx1":I
    .restart local v41    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .restart local v42    # "currentCharIndex":I
    .restart local v47    # "selx2":I
    sub-int v6, v33, v5

    .line 171
    .local v6, "columnWidthSinceLastRun":I
    sub-int v8, v42, v7

    .line 172
    .local v8, "charsSinceLastRun":I
    if-eqz v22, :cond_1b

    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    iget-object v1, v1, Lcom/termux/terminal/TerminalColors;->mCurrentColors:[I

    aget v1, v1, v30

    move v10, v1

    goto :goto_13

    :cond_1b
    move-object/from16 v0, p1

    const/4 v10, 0x0

    .line 173
    .local v10, "cursorColor":I
    :goto_13
    const/4 v1, 0x0

    .line 174
    .local v1, "invertCursorTextColor":Z
    if-eqz v22, :cond_1c

    if-nez v11, :cond_1c

    .line 175
    const/4 v1, 0x1

    move/from16 v21, v1

    goto :goto_14

    .line 177
    :cond_1c
    move/from16 v21, v1

    .end local v1    # "invertCursorTextColor":Z
    .local v21, "invertCursorTextColor":Z
    :goto_14
    if-nez v16, :cond_1e

    if-nez v21, :cond_1e

    if-eqz v25, :cond_1d

    goto :goto_15

    :cond_1d
    const/4 v14, 0x0

    goto :goto_16

    :cond_1e
    :goto_15
    const/4 v14, 0x1

    :goto_16
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v14}, Lcom/termux/view/TerminalRenderer;->drawTextRun(Landroid/graphics/Canvas;[C[IFIIIIFIIJZ)V

    .line 77
    .end local v2    # "line":[C
    .end local v5    # "lastRunStartColumn":I
    .end local v6    # "columnWidthSinceLastRun":I
    .end local v7    # "lastRunStartIndex":I
    .end local v8    # "charsSinceLastRun":I
    .end local v9    # "measuredWidthForRun":F
    .end local v10    # "cursorColor":I
    .end local v12    # "lastRunStyle":J
    .end local v15    # "charsUsedInLine":I
    .end local v20    # "cursorX":I
    .end local v21    # "invertCursorTextColor":Z
    .end local v22    # "lastRunInsideCursor":Z
    .end local v25    # "lastRunInsideSelection":Z
    .end local v26    # "lastRunFontWidthMismatch":Z
    .end local v40    # "selx1":I
    .end local v41    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .end local v42    # "currentCharIndex":I
    .end local v47    # "selx2":I
    add-int/lit8 v10, v35, 0x1

    move-object/from16 v15, p1

    move/from16 v2, p4

    move-object v8, v3

    move v9, v4

    move/from16 v4, v19

    move/from16 v6, v23

    move-object/from16 v7, v24

    move/from16 v5, v33

    move/from16 v3, p5

    .end local v35    # "row":I
    .local v10, "row":I
    goto/16 :goto_0

    .line 180
    .end local v3    # "palette":[I
    .end local v10    # "row":I
    .end local v19    # "endRow":I
    .end local v23    # "cursorRow":I
    .end local v24    # "screen":Lcom/termux/terminal/TerminalBuffer;
    .end local v33    # "columns":I
    .local v4, "endRow":I
    .local v5, "columns":I
    .local v6, "cursorRow":I
    .local v7, "screen":Lcom/termux/terminal/TerminalBuffer;
    .local v8, "palette":[I
    .local v9, "heightOffset":F
    :cond_1f
    return-void
.end method
