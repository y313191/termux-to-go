.class public Lcom/termux/terminal/TerminalSixel;
.super Ljava/lang/Object;
.source "TerminalSixel.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "TerminalSixel"

.field public static final SIXEL__BITMAP_RESIZE_EXTRA_DIMENSION:I = 0x64

.field public static final SIXEL__INITIAL_COLOR_MAP:[I

.field public static final SIXEL__LINE_LEN:I = 0x6

.field public static final SIXEL__MAX_REPEAT:I = 0x2000


# instance fields
.field protected mBitmap:Landroid/graphics/Bitmap;

.field protected final mClient:Lcom/termux/terminal/TerminalSessionClient;

.field protected mColor:I

.field protected final mColorMap:[I

.field protected mCurX:I

.field protected mCurY:I

.field protected mHeight:I

.field protected mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/termux/terminal/TerminalSixel;->SIXEL__INITIAL_COLOR_MAP:[I

    return-void

    :array_0
    .array-data 4
        -0x1000000
        -0xcccc34
        -0x33dcdd
        -0xcc33cd
        -0x33cc34
        -0xcc3334
        -0x3333cd
        -0x888889
        -0xbbbbbc
        -0xa9a967
        -0x66bbbc
        -0xa966aa
        -0x66a967
        -0xa96667
        -0x6666aa
        -0x333334
    .end array-data
.end method

.method protected constructor <init>(Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;)V
    .locals 4
    .param p1, "client"    # Lcom/termux/terminal/TerminalSessionClient;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    .line 66
    iput-object p2, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    .line 68
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/terminal/TerminalSixel;->mWidth:I

    .line 69
    iput v0, p0, Lcom/termux/terminal/TerminalSixel;->mHeight:I

    .line 71
    iput v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    .line 72
    iput v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    .line 74
    const/16 v1, 0x100

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    .line 75
    sget-object v1, Lcom/termux/terminal/TerminalSixel;->SIXEL__INITIAL_COLOR_MAP:[I

    iget-object v2, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    const/16 v3, 0x10

    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 76
    iget-object v1, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    aget v0, v1, v0

    iput v0, p0, Lcom/termux/terminal/TerminalSixel;->mColor:I

    .line 77
    return-void
.end method

.method public static build(Lcom/termux/terminal/TerminalSessionClient;II)Lcom/termux/terminal/TerminalSixel;
    .locals 3
    .param p0, "client"    # Lcom/termux/terminal/TerminalSessionClient;
    .param p1, "bitmapWidth"    # I
    .param p2, "bitmapHeight"    # I

    .line 84
    :try_start_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 85
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 87
    new-instance v1, Lcom/termux/terminal/TerminalSixel;

    invoke-direct {v1, p0, v0}, Lcom/termux/terminal/TerminalSixel;-><init>(Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 88
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v0

    .line 89
    .local v0, "t":Ljava/lang/Throwable;
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 90
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Create sixel bitmap for width "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " with height "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 91
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 90
    const-string v2, "TerminalSixel"

    invoke-static {p0, v2, v1}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getClient()Lcom/termux/terminal/TerminalSessionClient;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    return-object v0
.end method

.method public getColor()I
    .locals 1

    .line 131
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mColor:I

    return v0
.end method

.method public getColorMap()[I
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    return-object v0
.end method

.method public getCurX()I
    .locals 1

    .line 118
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    return v0
.end method

.method public getCurY()I
    .locals 1

    .line 122
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 113
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mHeight:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mWidth:I

    return v0
.end method

.method public readData(II)Z
    .locals 13
    .param p1, "codePoint"    # I
    .param p2, "repeat"    # I

    .line 137
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 138
    return v1

    .line 141
    :cond_0
    const/16 v0, 0x2000

    const-string v2, "TerminalSixel"

    if-le p2, v0, :cond_1

    .line 142
    iget-object v3, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The sixel repeat value "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " is greater than max repeat value "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v2, v0}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    return v1

    .line 150
    :cond_1
    const/16 v0, 0x24

    const/4 v3, 0x1

    if-ne p1, v0, :cond_2

    .line 151
    iput v1, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    .line 152
    return v3

    .line 159
    :cond_2
    const/16 v0, 0x2d

    const/4 v4, 0x6

    if-ne p1, v0, :cond_3

    .line 160
    iput v1, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    .line 161
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    .line 162
    return v3

    .line 165
    :cond_3
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v5, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    add-int/2addr v5, p2

    const/16 v6, 0x64

    if-ge v0, v5, :cond_5

    .line 166
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    add-int/2addr v0, p2

    add-int/lit8 v11, v0, 0x64

    .line 168
    .local v11, "newBitmapWidth":I
    if-gez v11, :cond_4

    .line 169
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The new sixel bitmap width overflowed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (cursor x) + "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (repeat) + "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    return v1

    .line 174
    :cond_4
    iget-object v9, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    iget-object v10, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    const-string v7, "TerminalSixel"

    const-string v8, "sixel"

    invoke-static/range {v7 .. v12}, Lcom/termux/terminal/TerminalBitmap;->resizeBitmap(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    .line 175
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_5

    .line 176
    return v1

    .line 180
    .end local v11    # "newBitmapWidth":I
    :cond_5
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iget v5, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    add-int/2addr v5, v4

    if-ge v0, v5, :cond_7

    .line 182
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    add-int/lit8 v12, v0, 0x64

    .line 184
    .local v12, "newBitmapHeight":I
    if-gez v12, :cond_6

    .line 185
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The new sixel bitmap height overflowed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (cursor y) + "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    return v1

    .line 190
    :cond_6
    iget-object v9, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    iget-object v10, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    const-string v7, "TerminalSixel"

    const-string v8, "sixel"

    invoke-static/range {v7 .. v12}, Lcom/termux/terminal/TerminalBitmap;->resizeBitmap(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    .line 191
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_7

    .line 192
    return v1

    .line 196
    .end local v12    # "newBitmapHeight":I
    :cond_7
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    add-int/2addr v0, p2

    iget-object v5, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    if-le v0, v5, :cond_8

    .line 197
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget v5, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    sub-int p2, v0, v5

    .line 200
    :cond_8
    iget v0, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    add-int/2addr v0, v4

    iget-object v5, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-le v0, v5, :cond_9

    .line 201
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The sixel curson y position "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is greater than bitmap height "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    .line 202
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 201
    invoke-static {v0, v2, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    return v1

    .line 210
    :cond_9
    if-lez p2, :cond_f

    const/16 v0, 0x3f

    if-lt p1, v0, :cond_f

    const/16 v0, 0x7e

    if-gt p1, v0, :cond_f

    .line 211
    add-int/lit8 v0, p1, -0x3f

    .line 212
    .local v0, "b":I
    iget v1, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    add-int/2addr v1, v4

    iget v2, p0, Lcom/termux/terminal/TerminalSixel;->mHeight:I

    if-le v1, v2, :cond_a

    .line 213
    iget v1, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    add-int/2addr v1, v4

    iput v1, p0, Lcom/termux/terminal/TerminalSixel;->mHeight:I

    .line 216
    :cond_a
    :goto_0
    add-int/lit8 v1, p2, -0x1

    .end local p2    # "repeat":I
    .local v1, "repeat":I
    if-lez p2, :cond_e

    .line 217
    const/4 p2, 0x0

    .local p2, "i":I
    :goto_1
    if-ge p2, v4, :cond_c

    .line 218
    shl-int v2, v3, p2

    and-int/2addr v2, v0

    if-eqz v2, :cond_b

    .line 219
    iget-object v2, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    iget v5, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    iget v6, p0, Lcom/termux/terminal/TerminalSixel;->mCurY:I

    add-int/2addr v6, p2

    iget v7, p0, Lcom/termux/terminal/TerminalSixel;->mColor:I

    invoke-virtual {v2, v5, v6, v7}, Landroid/graphics/Bitmap;->setPixel(III)V

    .line 217
    :cond_b
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 223
    .end local p2    # "i":I
    :cond_c
    iget p2, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    add-int/2addr p2, v3

    iput p2, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    .line 224
    iget p2, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    iget v2, p0, Lcom/termux/terminal/TerminalSixel;->mWidth:I

    if-le p2, v2, :cond_d

    .line 225
    iget p2, p0, Lcom/termux/terminal/TerminalSixel;->mCurX:I

    iput p2, p0, Lcom/termux/terminal/TerminalSixel;->mWidth:I

    .line 216
    :cond_d
    move p2, v1

    goto :goto_0

    :cond_e
    move p2, v1

    .line 230
    .end local v0    # "b":I
    .end local v1    # "repeat":I
    .local p2, "repeat":I
    :cond_f
    return v3
.end method

.method public resize(II)Z
    .locals 10
    .param p1, "sixelWidth"    # I
    .param p2, "sixelHeight"    # I

    .line 234
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 235
    return v1

    .line 238
    :cond_0
    const/4 v0, 0x1

    if-lt p1, v0, :cond_5

    if-ge p2, v0, :cond_1

    goto :goto_1

    .line 241
    :cond_1
    iget-object v2, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 242
    .local v2, "bitmapWidth":I
    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 244
    .local v7, "newBitmapWidth":I
    iget-object v3, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 245
    .local v9, "bitmapHeight":I
    invoke-static {p2, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 247
    .local v8, "newBitmapHeight":I
    if-lt v2, v7, :cond_3

    if-ge v9, v8, :cond_2

    goto :goto_0

    .line 252
    :cond_2
    return v0

    .line 248
    :cond_3
    :goto_0
    iget-object v5, p0, Lcom/termux/terminal/TerminalSixel;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    iget-object v6, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    const-string v3, "TerminalSixel"

    const-string v4, "sixel"

    invoke-static/range {v3 .. v8}, Lcom/termux/terminal/TerminalBitmap;->resizeBitmap(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    .line 249
    iget-object v3, p0, Lcom/termux/terminal/TerminalSixel;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1

    .line 239
    .end local v2    # "bitmapWidth":I
    .end local v7    # "newBitmapWidth":I
    .end local v8    # "newBitmapHeight":I
    .end local v9    # "bitmapHeight":I
    :cond_5
    :goto_1
    return v1
.end method

.method public setColor(I)V
    .locals 1
    .param p1, "color"    # I

    .line 256
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    aget v0, v0, p1

    iput v0, p0, Lcom/termux/terminal/TerminalSixel;->mColor:I

    .line 259
    :cond_0
    return-void
.end method

.method public setRGBColor(IIII)V
    .locals 5
    .param p1, "color"    # I
    .param p2, "r"    # I
    .param p3, "g"    # I
    .param p4, "b"    # I

    .line 262
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 263
    mul-int/lit16 v0, p2, 0xff

    div-int/lit8 v0, v0, 0x64

    const/16 v1, 0xff

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 264
    .local v0, "red":I
    mul-int/lit16 v2, p3, 0xff

    div-int/lit8 v2, v2, 0x64

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 265
    .local v2, "green":I
    mul-int/lit16 v3, p4, 0xff

    div-int/lit8 v3, v3, 0x64

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 266
    .local v1, "blue":I
    shl-int/lit8 v3, v0, 0x10

    const/high16 v4, -0x1000000

    add-int/2addr v3, v4

    shl-int/lit8 v4, v2, 0x8

    add-int/2addr v3, v4

    add-int/2addr v3, v1

    iput v3, p0, Lcom/termux/terminal/TerminalSixel;->mColor:I

    .line 267
    iget-object v3, p0, Lcom/termux/terminal/TerminalSixel;->mColorMap:[I

    iget v4, p0, Lcom/termux/terminal/TerminalSixel;->mColor:I

    aput v4, v3, p1

    .line 269
    .end local v0    # "red":I
    .end local v1    # "blue":I
    .end local v2    # "green":I
    :cond_0
    return-void
.end method
