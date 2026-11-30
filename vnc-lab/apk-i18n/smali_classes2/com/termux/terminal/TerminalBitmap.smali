.class public Lcom/termux/terminal/TerminalBitmap;
.super Ljava/lang/Object;
.source "TerminalBitmap.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "TerminalBitmap"

.field public static final MAX_BITMAP_SIZE:I


# instance fields
.field protected mBitmap:Landroid/graphics/Bitmap;

.field protected mBitmapNum:I

.field protected mCellHeight:I

.field protected mCellWidth:I

.field protected final mClient:Lcom/termux/terminal/TerminalSessionClient;

.field protected mCursorDelta:[I

.field protected mScrollLines:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 105
    invoke-static {}, Lcom/termux/terminal/TerminalBitmap;->initMaxBitmapSize()I

    move-result v0

    sput v0, Lcom/termux/terminal/TerminalBitmap;->MAX_BITMAP_SIZE:I

    return-void
.end method

.method protected constructor <init>(Lcom/termux/terminal/TerminalSessionClient;ILandroid/graphics/Bitmap;III[I)V
    .locals 0
    .param p1, "client"    # Lcom/termux/terminal/TerminalSessionClient;
    .param p2, "bitmapNum"    # I
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "cellWidth"    # I
    .param p5, "cellHeight"    # I
    .param p6, "scrollLines"    # I
    .param p7, "cursorDelta"    # [I

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    iput-object p1, p0, Lcom/termux/terminal/TerminalBitmap;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    .line 148
    iput p2, p0, Lcom/termux/terminal/TerminalBitmap;->mBitmapNum:I

    .line 149
    iput-object p3, p0, Lcom/termux/terminal/TerminalBitmap;->mBitmap:Landroid/graphics/Bitmap;

    .line 151
    iput p4, p0, Lcom/termux/terminal/TerminalBitmap;->mCellWidth:I

    .line 152
    iput p5, p0, Lcom/termux/terminal/TerminalBitmap;->mCellHeight:I

    .line 154
    iput p6, p0, Lcom/termux/terminal/TerminalBitmap;->mScrollLines:I

    .line 155
    iput-object p7, p0, Lcom/termux/terminal/TerminalBitmap;->mCursorDelta:[I

    .line 156
    return-void
.end method

.method public static build(Lcom/termux/terminal/TerminalBuffer;ILandroid/graphics/Bitmap;IIII)Lcom/termux/terminal/TerminalBitmap;
    .locals 4
    .param p0, "terminalBuffer"    # Lcom/termux/terminal/TerminalBuffer;
    .param p1, "bitmapNum"    # I
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "cellWidth"    # I
    .param p6, "cellHeight"    # I

    .line 345
    :try_start_0
    invoke-static/range {p0 .. p6}, Lcom/termux/terminal/TerminalBitmap;->buildOrThrow(Lcom/termux/terminal/TerminalBuffer;ILandroid/graphics/Bitmap;IIII)Lcom/termux/terminal/TerminalBitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 346
    :catchall_0
    move-exception v0

    .line 347
    .local v0, "t":Ljava/lang/Throwable;
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 348
    :cond_0
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Create terminal bitmap "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " from bitmap failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 349
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 348
    const-string v3, "TerminalBitmap"

    invoke-static {v1, v3, v2}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    const/4 v1, 0x0

    return-object v1
.end method

.method public static build(Lcom/termux/terminal/TerminalBuffer;ILcom/termux/terminal/TerminalSixel;IIII)Lcom/termux/terminal/TerminalBitmap;
    .locals 20
    .param p0, "terminalBuffer"    # Lcom/termux/terminal/TerminalBuffer;
    .param p1, "bitmapNum"    # I
    .param p2, "terminalSixel"    # Lcom/termux/terminal/TerminalSixel;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "cellWidth"    # I
    .param p6, "cellHeight"    # I

    .line 164
    move/from16 v2, p1

    const-string v8, "Create terminal bitmap "

    const-string v9, "TerminalBitmap"

    const/4 v10, 0x0

    :try_start_0
    invoke-virtual/range {p2 .. p2}, Lcom/termux/terminal/TerminalSixel;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v14, v0

    .line 165
    .local v14, "bitmap":Landroid/graphics/Bitmap;
    const-string v11, "TerminalBitmap"

    const-string v12, "sixel"

    invoke-virtual/range {p0 .. p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v13

    .line 166
    invoke-virtual/range {p2 .. p2}, Lcom/termux/terminal/TerminalSixel;->getWidth()I

    move-result v15

    invoke-virtual/range {p2 .. p2}, Lcom/termux/terminal/TerminalSixel;->getHeight()I

    move-result v16

    move-object/from16 v1, p0

    iget v0, v1, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    sub-int v19, v0, p3

    .line 165
    move/from16 v17, p5

    move/from16 v18, p6

    invoke-static/range {v11 .. v19}, Lcom/termux/terminal/TerminalBitmap;->resizeBitmapConstrained(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;IIIII)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 168
    .end local v14    # "bitmap":Landroid/graphics/Bitmap;
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    if-nez v3, :cond_0

    .line 169
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " from terminal sixel failed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v9, v4}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    return-object v10

    .line 174
    :cond_0
    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    invoke-static/range {v1 .. v7}, Lcom/termux/terminal/TerminalBitmap;->buildOrThrow(Lcom/termux/terminal/TerminalBuffer;ILandroid/graphics/Bitmap;IIII)Lcom/termux/terminal/TerminalBitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 176
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v0

    .line 177
    .local v0, "t":Ljava/lang/Throwable;
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_1

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 178
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " from terminal sixel failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 179
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 178
    invoke-static {v1, v9, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    return-object v10
.end method

.method public static build(Lcom/termux/terminal/TerminalBuffer;I[BIIIIIIZ)Lcom/termux/terminal/TerminalBitmap;
    .locals 32
    .param p0, "terminalBuffer"    # Lcom/termux/terminal/TerminalBuffer;
    .param p1, "bitmapNum"    # I
    .param p2, "image"    # [B
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "cellWidth"    # I
    .param p6, "cellHeight"    # I
    .param p7, "width"    # I
    .param p8, "height"    # I
    .param p9, "shouldPreserveAspectRatio"    # Z

    .line 193
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v8, p2

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v3, p7

    .line 194
    .local v3, "newWidth":I
    move/from16 v4, p8

    .line 196
    .local v4, "newHeight":I
    const/4 v11, 0x0

    const-string v12, "Create terminal bitmap "

    const-string v13, "TerminalBitmap"

    if-nez v8, :cond_0

    .line 197
    :try_start_0
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " from image byte array failed: Image data not set"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v13, v5}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    return-object v11

    .line 332
    .end local v3    # "newWidth":I
    .end local v4    # "newHeight":I
    :catchall_0
    move-exception v0

    move-object/from16 v16, v11

    goto/16 :goto_d

    .line 203
    .restart local v3    # "newWidth":I
    .restart local v4    # "newHeight":I
    :cond_0
    const/4 v14, 0x1

    const/4 v5, 0x0

    if-gtz v10, :cond_3

    if-lez v9, :cond_1

    goto :goto_0

    .line 302
    :cond_1
    :try_start_1
    array-length v0, v8

    invoke-static {v8, v5, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 309
    .local v0, "newBitmap":Landroid/graphics/Bitmap;
    move-object/from16 v16, v11

    move-object/from16 v26, v0

    move v0, v3

    move v11, v4

    goto/16 :goto_b

    .line 303
    .end local v0    # "newBitmap":Landroid/graphics/Bitmap;
    :catchall_1
    move-exception v0

    .line 304
    .local v0, "t":Ljava/lang/Throwable;
    :try_start_2
    instance-of v5, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v5, :cond_2

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 305
    :cond_2
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " from image byte array failed: Create full bitmap failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 307
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 305
    invoke-static {v5, v13, v6}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    return-object v11

    .line 205
    .end local v0    # "t":Ljava/lang/Throwable;
    :cond_3
    :goto_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v6, v0

    .line 206
    .local v6, "options":Landroid/graphics/BitmapFactory$Options;
    iput-boolean v14, v6, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 208
    :try_start_3
    array-length v0, v8

    invoke-static {v8, v5, v0, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 214
    move-object/from16 v16, v11

    goto :goto_1

    .line 209
    :catchall_2
    move-exception v0

    .line 210
    .restart local v0    # "t":Ljava/lang/Throwable;
    :try_start_4
    instance-of v7, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v7, :cond_4

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 211
    :cond_4
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v7

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v16, v11

    :try_start_5
    const-string v11, "Decode bitmap failed while creating terminal bitmap "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, " from image byte array: "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 213
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 211
    invoke-static {v7, v13, v11}, Lcom/termux/terminal/Logger;->logWarn(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_1
    iget v0, v6, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    move v7, v0

    .line 218
    .local v7, "imageHeight":I
    iget v0, v6, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    move v11, v0

    .line 219
    .local v11, "imageWidth":I
    if-eqz p9, :cond_7

    .line 220
    const-wide v17, 0x40c3878000000000L    # 9999.0

    .line 221
    .local v17, "wFactor":D
    const-wide v19, 0x40c3878000000000L    # 9999.0

    .line 222
    .local v19, "hFactor":D
    if-lez v9, :cond_5

    .line 223
    move-object/from16 v21, v6

    .end local v6    # "options":Landroid/graphics/BitmapFactory$Options;
    .local v21, "options":Landroid/graphics/BitmapFactory$Options;
    int-to-double v5, v9

    int-to-double v14, v11

    div-double v17, v5, v14

    move-wide/from16 v5, v17

    goto :goto_2

    .line 222
    .end local v21    # "options":Landroid/graphics/BitmapFactory$Options;
    .restart local v6    # "options":Landroid/graphics/BitmapFactory$Options;
    :cond_5
    move-object/from16 v21, v6

    .end local v6    # "options":Landroid/graphics/BitmapFactory$Options;
    .restart local v21    # "options":Landroid/graphics/BitmapFactory$Options;
    move-wide/from16 v5, v17

    .line 225
    .end local v17    # "wFactor":D
    .local v5, "wFactor":D
    :goto_2
    if-lez v10, :cond_6

    .line 226
    int-to-double v14, v10

    move/from16 v17, v3

    move/from16 v18, v4

    .end local v3    # "newWidth":I
    .end local v4    # "newHeight":I
    .local v17, "newWidth":I
    .local v18, "newHeight":I
    int-to-double v3, v7

    div-double v19, v14, v3

    move-wide/from16 v3, v19

    goto :goto_3

    .line 225
    .end local v17    # "newWidth":I
    .end local v18    # "newHeight":I
    .restart local v3    # "newWidth":I
    .restart local v4    # "newHeight":I
    :cond_6
    move/from16 v17, v3

    move/from16 v18, v4

    .end local v3    # "newWidth":I
    .end local v4    # "newHeight":I
    .restart local v17    # "newWidth":I
    .restart local v18    # "newHeight":I
    move-wide/from16 v3, v19

    .line 228
    .end local v19    # "hFactor":D
    .local v3, "hFactor":D
    :goto_3
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 229
    .local v14, "factor":D
    move-wide/from16 v19, v3

    .end local v3    # "hFactor":D
    .restart local v19    # "hFactor":D
    int-to-double v3, v11

    mul-double v3, v3, v14

    double-to-int v3, v3

    .line 230
    .end local v17    # "newWidth":I
    .local v3, "newWidth":I
    move v0, v3

    .end local v3    # "newWidth":I
    .local v0, "newWidth":I
    int-to-double v3, v7

    mul-double v3, v3, v14

    double-to-int v3, v3

    .line 231
    .end local v5    # "wFactor":D
    .end local v14    # "factor":D
    .end local v18    # "newHeight":I
    .end local v19    # "hFactor":D
    .local v3, "newHeight":I
    move v4, v3

    move v3, v0

    goto :goto_5

    .line 232
    .end local v0    # "newWidth":I
    .end local v21    # "options":Landroid/graphics/BitmapFactory$Options;
    .local v3, "newWidth":I
    .restart local v4    # "newHeight":I
    .restart local v6    # "options":Landroid/graphics/BitmapFactory$Options;
    :cond_7
    move/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v21, v6

    .end local v3    # "newWidth":I
    .end local v4    # "newHeight":I
    .end local v6    # "options":Landroid/graphics/BitmapFactory$Options;
    .restart local v17    # "newWidth":I
    .restart local v18    # "newHeight":I
    .restart local v21    # "options":Landroid/graphics/BitmapFactory$Options;
    if-gtz v10, :cond_8

    .line 233
    move v4, v7

    .end local v18    # "newHeight":I
    .restart local v4    # "newHeight":I
    goto :goto_4

    .line 232
    .end local v4    # "newHeight":I
    .restart local v18    # "newHeight":I
    :cond_8
    move/from16 v4, v18

    .line 235
    .end local v18    # "newHeight":I
    .restart local v4    # "newHeight":I
    :goto_4
    if-gtz v9, :cond_9

    .line 236
    move v3, v11

    .end local v17    # "newWidth":I
    .restart local v3    # "newWidth":I
    goto :goto_5

    .line 235
    .end local v3    # "newWidth":I
    .restart local v17    # "newWidth":I
    :cond_9
    move/from16 v3, v17

    .line 240
    .end local v17    # "newWidth":I
    .restart local v3    # "newWidth":I
    :goto_5
    const/4 v0, 0x1

    move v5, v0

    .line 241
    .local v5, "scaleFactor":I
    :goto_6
    mul-int/lit8 v0, v4, 0x2

    mul-int v0, v0, v5

    if-lt v7, v0, :cond_a

    mul-int/lit8 v0, v3, 0x2

    mul-int v0, v0, v5

    if-lt v11, v0, :cond_a

    .line 242
    mul-int/lit8 v5, v5, 0x2

    goto :goto_6

    .line 248
    :cond_a
    const/4 v6, 0x1

    if-le v5, v6, :cond_b

    .line 250
    :try_start_6
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 251
    .local v0, "scaleOptions":Landroid/graphics/BitmapFactory$Options;
    iput v5, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 252
    array-length v6, v8

    const/4 v15, 0x0

    invoke-static {v8, v15, v6, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 253
    .end local v0    # "scaleOptions":Landroid/graphics/BitmapFactory$Options;
    .local v6, "newBitmap":Landroid/graphics/Bitmap;
    goto :goto_7

    .line 256
    .end local v6    # "newBitmap":Landroid/graphics/Bitmap;
    :catchall_3
    move-exception v0

    move/from16 v17, v3

    goto/16 :goto_c

    .line 254
    :cond_b
    :try_start_7
    array-length v0, v8

    const/4 v15, 0x0

    invoke-static {v8, v15, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    move-object v6, v0

    .line 262
    .restart local v6    # "newBitmap":Landroid/graphics/Bitmap;
    :goto_7
    nop

    .line 263
    if-nez v6, :cond_c

    .line 264
    :try_start_8
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v0

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " from image byte array failed: Decoded scaled bitmap not set for scale factor "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v13, v14}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    return-object v16

    .line 272
    :cond_c
    iget v0, v1, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    sub-int v0, v0, p3

    mul-int v14, v0, p5

    .line 273
    .local v14, "maxWidth":I
    if-le v3, v14, :cond_d

    .line 274
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    mul-int v0, v0, v14

    div-int/2addr v0, v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    move/from16 v17, v0

    .line 276
    .local v17, "cropWidth":I
    :try_start_9
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move/from16 v15, v17

    move/from16 v17, v3

    const/4 v3, 0x0

    .end local v3    # "newWidth":I
    .local v15, "cropWidth":I
    .local v17, "newWidth":I
    :try_start_a
    invoke-static {v6, v3, v3, v15, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    move-object v6, v0

    .line 277
    move v0, v14

    .line 285
    .end local v17    # "newWidth":I
    .local v0, "newWidth":I
    move v3, v0

    goto :goto_a

    .line 278
    .end local v0    # "newWidth":I
    .restart local v17    # "newWidth":I
    :catchall_4
    move-exception v0

    goto :goto_8

    .end local v15    # "cropWidth":I
    .restart local v3    # "newWidth":I
    .local v17, "cropWidth":I
    :catchall_5
    move-exception v0

    move/from16 v15, v17

    move/from16 v17, v3

    .line 279
    .end local v3    # "newWidth":I
    .local v0, "t":Ljava/lang/Throwable;
    .restart local v15    # "cropWidth":I
    .local v17, "newWidth":I
    :goto_8
    :try_start_b
    instance-of v3, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v3, :cond_e

    .line 282
    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto :goto_9

    .line 273
    .end local v0    # "t":Ljava/lang/Throwable;
    .end local v15    # "cropWidth":I
    .end local v17    # "newWidth":I
    .restart local v3    # "newWidth":I
    :cond_d
    move/from16 v17, v3

    .line 291
    .end local v3    # "newWidth":I
    .restart local v17    # "newWidth":I
    :cond_e
    :goto_9
    move/from16 v3, v17

    .end local v17    # "newWidth":I
    .restart local v3    # "newWidth":I
    :goto_a
    const/4 v15, 0x1

    :try_start_c
    invoke-static {v6, v3, v4, v15}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 298
    .end local v6    # "newBitmap":Landroid/graphics/Bitmap;
    .local v0, "newBitmap":Landroid/graphics/Bitmap;
    nop

    .line 299
    .end local v5    # "scaleFactor":I
    .end local v14    # "maxWidth":I
    .end local v21    # "options":Landroid/graphics/BitmapFactory$Options;
    move-object/from16 v26, v0

    move v0, v3

    move v11, v4

    .line 312
    .end local v3    # "newWidth":I
    .end local v4    # "newHeight":I
    .end local v7    # "imageHeight":I
    .local v0, "newWidth":I
    .local v11, "newHeight":I
    .local v26, "newBitmap":Landroid/graphics/Bitmap;
    :goto_b
    if-nez v26, :cond_f

    .line 313
    :try_start_d
    invoke-virtual {v1}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " from image byte array failed: New bitmap not set"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v13, v4}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    return-object v16

    .line 319
    :cond_f
    const-string v23, "TerminalBitmap"

    const-string v24, "image byte array"

    invoke-virtual {v1}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v25

    .line 320
    invoke-virtual/range {v26 .. v26}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v27

    invoke-virtual/range {v26 .. v26}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v28

    iget v3, v1, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    sub-int v31, v3, p3

    .line 319
    move/from16 v29, p5

    move/from16 v30, p6

    invoke-static/range {v23 .. v31}, Lcom/termux/terminal/TerminalBitmap;->resizeBitmapConstrained(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;IIIII)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 322
    .end local v26    # "newBitmap":Landroid/graphics/Bitmap;
    .local v3, "newBitmap":Landroid/graphics/Bitmap;
    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    invoke-static/range {v1 .. v7}, Lcom/termux/terminal/TerminalBitmap;->build(Lcom/termux/terminal/TerminalBuffer;ILandroid/graphics/Bitmap;IIII)Lcom/termux/terminal/TerminalBitmap;

    move-result-object v14

    .line 323
    .local v14, "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    if-nez v14, :cond_10

    .line 324
    return-object v14

    .line 327
    :cond_10
    nop

    .line 328
    invoke-virtual {v14}, Lcom/termux/terminal/TerminalBitmap;->getScrollLines()I

    move-result v1

    .line 329
    invoke-virtual {v14}, Lcom/termux/terminal/TerminalBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    add-int v4, v4, p5

    const/16 v22, 0x1

    add-int/lit8 v4, v4, -0x1

    div-int v4, v4, p5

    filled-new-array {v1, v4}, [I

    move-result-object v1

    .line 327
    invoke-virtual {v14, v1}, Lcom/termux/terminal/TerminalBitmap;->setCursorDelta([I)V

    .line 331
    return-object v14

    .line 332
    .end local v0    # "newWidth":I
    .end local v3    # "newBitmap":Landroid/graphics/Bitmap;
    .end local v11    # "newHeight":I
    .end local v14    # "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    :catchall_6
    move-exception v0

    goto :goto_d

    .line 292
    .local v3, "newWidth":I
    .restart local v4    # "newHeight":I
    .restart local v5    # "scaleFactor":I
    .restart local v6    # "newBitmap":Landroid/graphics/Bitmap;
    .restart local v7    # "imageHeight":I
    .local v11, "imageWidth":I
    .local v14, "maxWidth":I
    .restart local v21    # "options":Landroid/graphics/BitmapFactory$Options;
    :catchall_7
    move-exception v0

    .line 293
    .local v0, "t":Ljava/lang/Throwable;
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_11

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 294
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v1

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v17, v0

    .end local v0    # "t":Ljava/lang/Throwable;
    .local v17, "t":Ljava/lang/Throwable;
    const-string v0, " from image byte array failed: Create scaled bitmap failed: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 296
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 294
    invoke-static {v1, v13, v0}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    return-object v16

    .line 256
    .end local v6    # "newBitmap":Landroid/graphics/Bitmap;
    .end local v14    # "maxWidth":I
    .end local v17    # "t":Ljava/lang/Throwable;
    :catchall_8
    move-exception v0

    move/from16 v17, v3

    .line 257
    .end local v3    # "newWidth":I
    .restart local v0    # "t":Ljava/lang/Throwable;
    .local v17, "newWidth":I
    :goto_c
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_12

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 258
    :cond_12
    invoke-virtual/range {p0 .. p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " from image byte array failed: Decode scaled bitmap for scale factor "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " failed: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 260
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 258
    invoke-static {v1, v13, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 261
    return-object v16

    .line 333
    .end local v4    # "newHeight":I
    .end local v5    # "scaleFactor":I
    .end local v7    # "imageHeight":I
    .end local v11    # "imageWidth":I
    .end local v17    # "newWidth":I
    .end local v21    # "options":Landroid/graphics/BitmapFactory$Options;
    :goto_d
    instance-of v1, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v1, :cond_13

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 334
    :cond_13
    invoke-virtual/range {p0 .. p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " from image byte array failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 335
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 334
    invoke-static {v1, v13, v3}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    return-object v16
.end method

.method public static buildOrThrow(Lcom/termux/terminal/TerminalBuffer;ILandroid/graphics/Bitmap;IIII)Lcom/termux/terminal/TerminalBitmap;
    .locals 22
    .param p0, "terminalBuffer"    # Lcom/termux/terminal/TerminalBuffer;
    .param p1, "bitmapNum"    # I
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "cellWidth"    # I
    .param p6, "cellHeight"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 357
    move-object/from16 v0, p0

    move-object/from16 v6, p2

    if-eqz v6, :cond_4

    .line 361
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    .line 362
    .local v7, "bitmapWidth":I
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 363
    .local v8, "bitmapHeight":I
    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    sub-int v1, v1, p3

    add-int v2, v7, p5

    add-int/lit8 v2, v2, -0x1

    div-int v2, v2, p5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 364
    .local v9, "width":I
    add-int v1, v8, p6

    add-int/lit8 v1, v1, -0x1

    div-int v10, v1, p6

    .line 365
    .local v10, "height":I
    const/4 v1, 0x0

    .line 367
    .local v1, "s":I
    const/4 v2, 0x0

    move v11, v2

    .local v11, "i":I
    :goto_0
    const/4 v2, 0x0

    if-ge v11, v10, :cond_2

    .line 368
    add-int v3, p4, v11

    sub-int/2addr v3, v1

    iget v4, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-ne v3, v4, :cond_0

    .line 369
    iget v3, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    sget-wide v4, Lcom/termux/terminal/TextStyle;->NORMAL:J

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/termux/terminal/TerminalBuffer;->scrollDownOneLine(IIJ)V

    .line 370
    add-int/lit8 v1, v1, 0x1

    move v12, v1

    goto :goto_1

    .line 368
    :cond_0
    move v12, v1

    .line 372
    .end local v1    # "s":I
    .local v12, "s":I
    :goto_1
    const/4 v1, 0x0

    move v13, v1

    .local v13, "j":I
    :goto_2
    if-ge v13, v9, :cond_1

    .line 373
    add-int v1, p3, v13

    add-int v2, p4, v11

    sub-int/2addr v2, v12

    const/16 v3, 0x2b

    move/from16 v14, p1

    invoke-static {v14, v13, v11}, Lcom/termux/terminal/TextStyle;->encodeTerminalBitmap(III)J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Lcom/termux/terminal/TerminalBuffer;->setChar(IIIJ)V

    .line 372
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    goto :goto_2

    :cond_1
    move/from16 v14, p1

    .line 367
    .end local v13    # "j":I
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move v1, v12

    goto :goto_0

    .end local v12    # "s":I
    .restart local v1    # "s":I
    :cond_2
    move/from16 v14, p1

    .line 377
    .end local v11    # "i":I
    mul-int v0, v9, p5

    if-ge v0, v7, :cond_3

    .line 378
    mul-int v0, v9, p5

    invoke-static {v6, v2, v2, v0, v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object/from16 v17, v0

    .end local p2    # "bitmap":Landroid/graphics/Bitmap;
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    goto :goto_3

    .line 377
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .restart local p2    # "bitmap":Landroid/graphics/Bitmap;
    :cond_3
    move-object/from16 v17, v6

    .line 381
    .end local p2    # "bitmap":Landroid/graphics/Bitmap;
    .local v17, "bitmap":Landroid/graphics/Bitmap;
    :goto_3
    sub-int v20, v10, v1

    .line 383
    .local v20, "scrollLines":I
    new-instance v14, Lcom/termux/terminal/TerminalBitmap;

    invoke-virtual/range {p0 .. p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v15

    const/16 v21, 0x0

    move/from16 v16, p1

    move/from16 v18, p5

    move/from16 v19, p6

    invoke-direct/range {v14 .. v21}, Lcom/termux/terminal/TerminalBitmap;-><init>(Lcom/termux/terminal/TerminalSessionClient;ILandroid/graphics/Bitmap;III[I)V

    return-object v14

    .line 358
    .end local v1    # "s":I
    .end local v7    # "bitmapWidth":I
    .end local v8    # "bitmapHeight":I
    .end local v9    # "width":I
    .end local v10    # "height":I
    .end local v17    # "bitmap":Landroid/graphics/Bitmap;
    .end local v20    # "scrollLines":I
    .restart local p2    # "bitmap":Landroid/graphics/Bitmap;
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot create terminal bitmap from an unset bitmap"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static initMaxBitmapSize()I
    .locals 5

    .line 110
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    .line 111
    const/high16 v0, 0x9600000

    goto :goto_0

    .line 112
    :cond_0
    const/high16 v0, 0x6400000

    :goto_0
    nop

    .line 114
    .local v0, "defaultSize":I
    const-string v1, "TerminalBitmap"

    invoke-static {v1}, Lcom/termux/terminal/AndroidUtils;->getSystemProperties(Ljava/lang/String;)Ljava/util/Properties;

    move-result-object v1

    .line 115
    .local v1, "systemProperties":Ljava/util/Properties;
    const-string v2, "ro.hwui.max_texture_allocation_size"

    invoke-virtual {v1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    .local v2, "maxTextureSizeString":Ljava/lang/String;
    if-nez v2, :cond_1

    return v0

    .line 120
    :cond_1
    :try_start_0
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    .local v3, "maxTextureSize":I
    if-lez v3, :cond_2

    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v0

    :goto_1
    return v4

    .line 123
    .end local v3    # "maxTextureSize":I
    :catch_0
    move-exception v3

    .line 124
    .local v3, "e":Ljava/lang/Exception;
    return v0
.end method

.method public static resizeBitmap(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 17
    .param p0, "logTag"    # Ljava/lang/String;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "client"    # Lcom/termux/terminal/TerminalSessionClient;
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "bitmapWidth"    # I
    .param p5, "bitmapHeight"    # I

    .line 434
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v5, p5

    mul-int v0, v4, v5

    mul-int/lit8 v0, v0, 0x4

    .line 435
    .local v0, "newBitmapSize":I
    const/4 v6, 0x0

    const-string v7, " and height "

    if-ltz v0, :cond_1

    :try_start_0
    sget v8, Lcom/termux/terminal/TerminalBitmap;->MAX_BITMAP_SIZE:I

    if-le v0, v8, :cond_0

    goto :goto_0

    .line 442
    :cond_0
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result v8

    new-array v8, v8, [I

    move-object v10, v8

    .line 443
    .local v10, "pixels":[I
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v16

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v9, p3

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 445
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 447
    .local v9, "newBitmap":Landroid/graphics/Bitmap;
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 448
    .local v15, "newWidth":I
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 449
    .local v16, "newHeight":I
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 450
    return-object v9

    .line 436
    .end local v9    # "newBitmap":Landroid/graphics/Bitmap;
    .end local v10    # "pixels":[I
    .end local v15    # "newWidth":I
    .end local v16    # "newHeight":I
    :cond_1
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "The new "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " bitmap after resize with width "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " has size "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " greater than max bitmap size "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget v9, Lcom/termux/terminal/TerminalBitmap;->MAX_BITMAP_SIZE:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v1, v8}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 439
    return-object v6

    .line 451
    .end local v0    # "newBitmapSize":I
    :catchall_0
    move-exception v0

    .line 452
    .local v0, "t":Ljava/lang/Throwable;
    instance-of v8, v0, Ljava/lang/OutOfMemoryError;

    if-eqz v8, :cond_2

    invoke-static {}, Ljava/lang/System;->gc()V

    .line 453
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Resize "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " bitmap to width "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " failed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 454
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 453
    invoke-static {v3, v1, v7}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    return-object v6
.end method

.method public static resizeBitmapConstrained(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;IIIII)Landroid/graphics/Bitmap;
    .locals 6
    .param p0, "logTag"    # Ljava/lang/String;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "client"    # Lcom/termux/terminal/TerminalSessionClient;
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "bitmapWidth"    # I
    .param p5, "bitmapHeight"    # I
    .param p6, "cellWidth"    # I
    .param p7, "cellHeight"    # I
    .param p8, "columns"    # I

    .line 464
    move-object v3, p3

    .line 465
    .local v3, "originalBitmap":Landroid/graphics/Bitmap;
    mul-int v0, p6, p8

    if-gt p4, v0, :cond_1

    rem-int v0, p4, p6

    if-nez v0, :cond_1

    rem-int v0, p5, p7

    if-eqz v0, :cond_0

    goto :goto_0

    .line 472
    :cond_0
    return-object v3

    .line 466
    :cond_1
    :goto_0
    mul-int v0, p6, p8

    add-int/lit8 v1, p4, -0x1

    div-int/2addr v1, p6

    mul-int v1, v1, p6

    add-int/2addr v1, p6

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 467
    .local v4, "newBitmapWidth":I
    add-int/lit8 v0, p5, -0x1

    div-int/2addr v0, p7

    mul-int v0, v0, p7

    add-int v5, v0, p7

    .line 468
    .local v5, "newBitmapHeight":I
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .end local p0    # "logTag":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "client":Lcom/termux/terminal/TerminalSessionClient;
    .local v0, "logTag":Ljava/lang/String;
    .local v1, "label":Ljava/lang/String;
    .local v2, "client":Lcom/termux/terminal/TerminalSessionClient;
    invoke-static/range {v0 .. v5}, Lcom/termux/terminal/TerminalBitmap;->resizeBitmap(Ljava/lang/String;Ljava/lang/String;Lcom/termux/terminal/TerminalSessionClient;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 470
    .end local p3    # "bitmap":Landroid/graphics/Bitmap;
    .local p0, "bitmap":Landroid/graphics/Bitmap;
    if-eqz p0, :cond_2

    move-object p1, p0

    goto :goto_1

    :cond_2
    move-object p1, v3

    :goto_1
    return-object p1
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/termux/terminal/TerminalBitmap;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getBitmapNum()I
    .locals 1

    .line 395
    iget v0, p0, Lcom/termux/terminal/TerminalBitmap;->mBitmapNum:I

    return v0
.end method

.method public getCellHeight()I
    .locals 1

    .line 408
    iget v0, p0, Lcom/termux/terminal/TerminalBitmap;->mCellHeight:I

    return v0
.end method

.method public getCellWidth()I
    .locals 1

    .line 404
    iget v0, p0, Lcom/termux/terminal/TerminalBitmap;->mCellWidth:I

    return v0
.end method

.method public getClient()Lcom/termux/terminal/TerminalSessionClient;
    .locals 1

    .line 390
    iget-object v0, p0, Lcom/termux/terminal/TerminalBitmap;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    return-object v0
.end method

.method public getCursorDelta()[I
    .locals 1

    .line 418
    iget-object v0, p0, Lcom/termux/terminal/TerminalBitmap;->mCursorDelta:[I

    return-object v0
.end method

.method public getScrollLines()I
    .locals 1

    .line 413
    iget v0, p0, Lcom/termux/terminal/TerminalBitmap;->mScrollLines:I

    return v0
.end method

.method public setCursorDelta([I)V
    .locals 0
    .param p1, "cursorDelta"    # [I

    .line 422
    iput-object p1, p0, Lcom/termux/terminal/TerminalBitmap;->mCursorDelta:[I

    .line 423
    return-void
.end method
