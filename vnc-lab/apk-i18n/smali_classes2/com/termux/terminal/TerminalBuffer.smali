.class public final Lcom/termux/terminal/TerminalBuffer;
.super Ljava/lang/Object;
.source "TerminalBuffer.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "TerminalBuffer"

.field public static final TERMINAL_BITMAP__NUM_END:I = 0x7fffffff

.field public static final TERMINAL_BITMAP__NUM_START:I


# instance fields
.field private mActiveTranscriptRows:I

.field private mClient:Lcom/termux/terminal/TerminalSessionClient;

.field mColumns:I

.field mLines:[Lcom/termux/terminal/TerminalRow;

.field private mScreenFirstRow:I

.field mScreenRows:I

.field private final mTerminalBitmaps:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/termux/terminal/TerminalBitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mTerminalBitmapsLastGC:J

.field private mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

.field mTotalRows:I


# direct methods
.method public constructor <init>(III)V
    .locals 1
    .param p1, "columns"    # I
    .param p2, "totalRows"    # I
    .param p3, "screenRows"    # I

    .line 73
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/termux/terminal/TerminalBuffer;-><init>(Lcom/termux/terminal/TerminalSessionClient;III)V

    .line 74
    return-void
.end method

.method public constructor <init>(Lcom/termux/terminal/TerminalSessionClient;III)V
    .locals 9
    .param p1, "client"    # Lcom/termux/terminal/TerminalSessionClient;
    .param p2, "columns"    # I
    .param p3, "totalRows"    # I
    .param p4, "screenRows"    # I

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    .line 35
    iput v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    .line 86
    iput-object p1, p0, Lcom/termux/terminal/TerminalBuffer;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    .line 88
    iput p2, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    .line 89
    iput p3, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    .line 90
    iput p4, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    .line 91
    new-array v0, p3, [Lcom/termux/terminal/TerminalRow;

    iput-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    .line 93
    const/16 v6, 0x20

    sget-wide v7, Lcom/termux/terminal/TextStyle;->NORMAL:J

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move v4, p2

    move v5, p4

    .end local p2    # "columns":I
    .end local p4    # "screenRows":I
    .local v4, "columns":I
    .local v5, "screenRows":I
    invoke-virtual/range {v1 .. v8}, Lcom/termux/terminal/TerminalBuffer;->blockSet(IIIIIJ)V

    .line 94
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, v1, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmapsLastGC:J

    .line 96
    return-void
.end method

.method private blockCopyLinesDown(II)V
    .locals 8
    .param p1, "srcInternal"    # I
    .param p2, "len"    # I

    .line 429
    if-nez p2, :cond_0

    return-void

    .line 430
    :cond_0
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    .line 432
    .local v0, "totalRows":I
    add-int/lit8 v1, p2, -0x1

    .line 434
    .local v1, "start":I
    iget-object v2, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    add-int v3, p1, v1

    add-int/lit8 v3, v3, 0x1

    rem-int/2addr v3, v0

    aget-object v2, v2, v3

    .line 436
    .local v2, "lineToBeOverWritten":Lcom/termux/terminal/TerminalRow;
    move v3, v1

    .local v3, "i":I
    :goto_0
    if-ltz v3, :cond_1

    .line 437
    iget-object v4, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    add-int v5, p1, v3

    add-int/lit8 v5, v5, 0x1

    rem-int/2addr v5, v0

    iget-object v6, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    add-int v7, p1, v3

    rem-int/2addr v7, v0

    aget-object v6, v6, v7

    aput-object v6, v4, v5

    .line 436
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 439
    .end local v3    # "i":I
    :cond_1
    iget-object v3, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    rem-int v4, p1, v0

    aput-object v2, v3, v4

    .line 440
    return-void
.end method

.method private declared-synchronized getFreeTerminalBitmapNum()I
    .locals 3

    monitor-enter p0

    .line 680
    const/4 v0, 0x0

    .line 681
    .local v0, "bitmapNum":I
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 682
    add-int/lit8 v0, v0, 0x1

    .line 683
    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    .line 684
    monitor-exit p0

    const/4 v1, -0x1

    return v1

    .line 687
    :cond_1
    monitor-exit p0

    return v0

    .line 679
    .end local v0    # "bitmapNum":I
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public declared-synchronized addTerminalBitmapForImage([BIIIIIIZ)[I
    .locals 12
    .param p1, "image"    # [B
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "cellW"    # I
    .param p5, "cellH"    # I
    .param p6, "width"    # I
    .param p7, "height"    # I
    .param p8, "shouldPreserveAspectRatio"    # Z

    monitor-enter p0

    .line 692
    :try_start_0
    invoke-direct {p0}, Lcom/termux/terminal/TerminalBuffer;->getFreeTerminalBitmapNum()I

    move-result v0

    move v2, v0

    .line 693
    .local v2, "bitmapNum":I
    const/4 v0, 0x0

    if-gez v2, :cond_0

    .line 694
    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v3, "TerminalBuffer"

    const-string v4, "Cannot create more than 2147483647 bitmaps"

    invoke-static {v1, v3, v4}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    filled-new-array {v0, v0}, [I

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 698
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    .restart local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :try_start_1
    invoke-static/range {v1 .. v10}, Lcom/termux/terminal/TerminalBitmap;->build(Lcom/termux/terminal/TerminalBuffer;I[BIIIIIIZ)Lcom/termux/terminal/TerminalBitmap;

    move-result-object v11

    .line 700
    .local v11, "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    if-eqz v11, :cond_2

    invoke-virtual {v11}, Lcom/termux/terminal/TerminalBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 703
    :cond_1
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 705
    const/16 v0, 0x7530

    invoke-virtual {p0, v0}, Lcom/termux/terminal/TerminalBuffer;->doTerminalBitmapsGC(I)V

    .line 706
    iget-object v0, v11, Lcom/termux/terminal/TerminalBitmap;->mCursorDelta:[I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 701
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_2
    :goto_0
    :try_start_2
    filled-new-array {v0, v0}, [I

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 691
    .end local v2    # "bitmapNum":I
    .end local v11    # "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    .end local p1    # "image":[B
    .end local p2    # "x":I
    .end local p3    # "y":I
    .end local p4    # "cellW":I
    .end local p5    # "cellH":I
    .end local p6    # "width":I
    .end local p7    # "height":I
    .end local p8    # "shouldPreserveAspectRatio":Z
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public allocateFullLineIfNecessary(I)Lcom/termux/terminal/TerminalRow;
    .locals 5
    .param p1, "row"    # I

    .line 521
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    new-instance v1, Lcom/termux/terminal/TerminalRow;

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    const-wide/16 v3, 0x0

    invoke-direct {v1, v2, v3, v4}, Lcom/termux/terminal/TerminalRow;-><init>(IJ)V

    aput-object v1, v0, p1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v1, v0, p1

    :goto_0
    return-object v1
.end method

.method public blockCopy(IIIIII)V
    .locals 6
    .param p1, "sx"    # I
    .param p2, "sy"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I
    .param p5, "dx"    # I
    .param p6, "dy"    # I

    .line 490
    if-nez p3, :cond_0

    return-void

    .line 491
    :cond_0
    if-ltz p1, :cond_4

    add-int v0, p1, p3

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-gt v0, v1, :cond_4

    if-ltz p2, :cond_4

    add-int v0, p2, p4

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-gt v0, v1, :cond_4

    if-ltz p5, :cond_4

    add-int v0, p5, p3

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-gt v0, v1, :cond_4

    if-ltz p6, :cond_4

    add-int v0, p6, p4

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-gt v0, v1, :cond_4

    .line 493
    if-le p2, p6, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 494
    .local v0, "copyingUp":Z
    :goto_0
    const/4 v1, 0x0

    .local v1, "y":I
    :goto_1
    if-ge v1, p4, :cond_3

    .line 495
    if-eqz v0, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v1, 0x1

    sub-int v2, p4, v2

    .line 496
    .local v2, "y2":I
    :goto_2
    add-int v3, p2, v2

    invoke-virtual {p0, v3}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/termux/terminal/TerminalBuffer;->allocateFullLineIfNecessary(I)Lcom/termux/terminal/TerminalRow;

    move-result-object v3

    .line 497
    .local v3, "sourceRow":Lcom/termux/terminal/TerminalRow;
    add-int v4, p6, v2

    invoke-virtual {p0, v4}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/termux/terminal/TerminalBuffer;->allocateFullLineIfNecessary(I)Lcom/termux/terminal/TerminalRow;

    move-result-object v4

    add-int v5, p1, p3

    invoke-virtual {v4, v3, p1, v5, p5}, Lcom/termux/terminal/TerminalRow;->copyInterval(Lcom/termux/terminal/TerminalRow;III)V

    .line 494
    .end local v2    # "y2":I
    .end local v3    # "sourceRow":Lcom/termux/terminal/TerminalRow;
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 499
    .end local v1    # "y":I
    :cond_3
    return-void

    .line 492
    .end local v0    # "copyingUp":Z
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public blockSet(IIIIIJ)V
    .locals 8
    .param p1, "sx"    # I
    .param p2, "sy"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I
    .param p5, "val"    # I
    .param p6, "style"    # J

    .line 507
    if-ltz p1, :cond_3

    add-int v0, p1, p3

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-gt v0, v1, :cond_3

    if-ltz p2, :cond_3

    add-int v0, p2, p4

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-gt v0, v1, :cond_3

    .line 511
    const/4 v0, 0x0

    .local v0, "y":I
    :goto_0
    if-ge v0, p4, :cond_2

    .line 512
    const/4 v1, 0x0

    .local v1, "x":I
    :goto_1
    if-ge v1, p3, :cond_0

    .line 513
    add-int v3, p1, v1

    add-int v4, p2, v0

    move-object v2, p0

    move v5, p5

    move-wide v6, p6

    .end local p5    # "val":I
    .end local p6    # "style":J
    .local v5, "val":I
    .local v6, "style":J
    invoke-virtual/range {v2 .. v7}, Lcom/termux/terminal/TerminalBuffer;->setChar(IIIJ)V

    .line 512
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .end local v5    # "val":I
    .end local v6    # "style":J
    .restart local p5    # "val":I
    .restart local p6    # "style":J
    :cond_0
    move-object v2, p0

    move v5, p5

    move-wide v6, p6

    .line 514
    .end local v1    # "x":I
    .end local p5    # "val":I
    .end local p6    # "style":J
    .restart local v5    # "val":I
    .restart local v6    # "style":J
    add-int p5, p1, p3

    iget p6, v2, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-ne p5, p6, :cond_1

    const/16 p5, 0x20

    if-ne v5, p5, :cond_1

    .line 515
    add-int p5, p2, v0

    invoke-virtual {p0, p5}, Lcom/termux/terminal/TerminalBuffer;->clearLineWrap(I)V

    .line 511
    :cond_1
    add-int/lit8 v0, v0, 0x1

    move p5, v5

    move-wide p6, v6

    goto :goto_0

    .line 518
    .end local v0    # "y":I
    .end local v5    # "val":I
    .end local v6    # "style":J
    .restart local p5    # "val":I
    .restart local p6    # "style":J
    :cond_2
    return-void

    .line 507
    :cond_3
    move-object v2, p0

    move v5, p5

    move-wide v6, p6

    .line 508
    .end local p5    # "val":I
    .end local p6    # "style":J
    .restart local v5    # "val":I
    .restart local v6    # "style":J
    new-instance p5, Ljava/lang/IllegalArgumentException;

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "Illegal arguments! blockSet("

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string p7, ", "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    iget v0, v2, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    iget p7, v2, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string p7, ")"

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-direct {p5, p6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p5
.end method

.method public clearLineWrap(I)V
    .locals 2
    .param p1, "row"    # I

    .line 257
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    invoke-virtual {p0, p1}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/termux/terminal/TerminalRow;->mLineWrap:Z

    .line 258
    return-void
.end method

.method public declared-synchronized clearTerminalBitmaps()V
    .locals 1

    monitor-enter p0

    .line 579
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 580
    monitor-exit p0

    return-void

    .line 578
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized clearTranscript()V
    .locals 5

    monitor-enter p0

    .line 561
    :try_start_0
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ge v0, v1, :cond_0

    .line 562
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    iget v4, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    add-int/2addr v1, v4

    iget v4, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    sub-int/2addr v1, v4

    iget v4, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    invoke-static {v0, v1, v4, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 563
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    invoke-static {v0, v2, v1, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_0

    .line 565
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    iget v4, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    sub-int/2addr v1, v4

    iget v4, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    invoke-static {v0, v1, v4, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 567
    :goto_0
    iput v2, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    .line 568
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->clearTerminalBitmaps()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 569
    monitor-exit p0

    return-void

    .line 560
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized doTerminalBitmapsGC(I)V
    .locals 7
    .param p1, "timeDelta"    # I

    monitor-enter p0

    .line 741
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget-wide v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmapsLastGC:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    goto :goto_3

    .line 745
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 747
    .local v0, "bitmapsToKeep":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "line":I
    :goto_0
    iget-object v2, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    .line 748
    iget-object v2, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v2, v2, v1

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v2, v2, v1

    iget-boolean v2, v2, Lcom/termux/terminal/TerminalRow;->mHasTerminalBitmap:Z

    if-eqz v2, :cond_2

    .line 749
    const/4 v2, 0x0

    .local v2, "column":I
    :goto_1
    iget v3, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-ge v2, v3, :cond_2

    .line 750
    iget-object v3, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v3, v3, v1

    invoke-virtual {v3, v2}, Lcom/termux/terminal/TerminalRow;->getStyle(I)J

    move-result-wide v3

    .line 751
    .local v3, "style":J
    invoke-static {v3, v4}, Lcom/termux/terminal/TextStyle;->getTerminalBitmapNum(J)I

    move-result v5

    .line 752
    .local v5, "bitmapNum":I
    if-ltz v5, :cond_1

    .line 753
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 749
    .end local v3    # "style":J
    .end local v5    # "bitmapNum":I
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 747
    .end local v2    # "column":I
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 759
    .end local v1    # "line":I
    :cond_3
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 760
    .local v1, "bitmapNums":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 761
    .local v3, "bitmapNum":Ljava/lang/Integer;
    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 762
    iget-object v4, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 764
    .end local v3    # "bitmapNum":Ljava/lang/Integer;
    :cond_4
    goto :goto_2

    .line 766
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmapsLastGC:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 767
    monitor-exit p0

    return-void

    .line 742
    .end local v0    # "bitmapsToKeep":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .end local v1    # "bitmapNums":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    :cond_6
    :goto_3
    monitor-exit p0

    return-void

    .line 740
    .end local p1    # "timeDelta":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public externalToInternalRow(I)I
    .locals 3
    .param p1, "externalRow"    # I

    .line 242
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    neg-int v0, v0

    if-lt p1, v0, :cond_1

    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-gt p1, v0, :cond_1

    .line 244
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    add-int/2addr v0, p1

    .line 245
    .local v0, "internalRow":I
    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    if-gez v0, :cond_0

    add-int/2addr v1, v0

    goto :goto_0

    :cond_0
    rem-int v1, v0, v1

    :goto_0
    return v1

    .line 243
    .end local v0    # "internalRow":I
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "extRow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mScreenRows="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mActiveTranscriptRows="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getActiveRows()I
    .locals 2

    .line 217
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getActiveTranscriptRows()I
    .locals 1

    .line 213
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    return v0
.end method

.method public getClient()Lcom/termux/terminal/TerminalSessionClient;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    return-object v0
.end method

.method public getLineWrap(I)Z
    .locals 2
    .param p1, "row"    # I

    .line 253
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    invoke-virtual {p0, p1}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v1

    aget-object v0, v0, v1

    iget-boolean v0, v0, Lcom/termux/terminal/TerminalRow;->mLineWrap:Z

    return v0
.end method

.method public getSelectedText(IIII)Ljava/lang/String;
    .locals 6
    .param p1, "selX1"    # I
    .param p2, "selY1"    # I
    .param p3, "selX2"    # I
    .param p4, "selY2"    # I

    .line 118
    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .end local p1    # "selX1":I
    .end local p2    # "selY1":I
    .end local p3    # "selX2":I
    .end local p4    # "selY2":I
    .local v1, "selX1":I
    .local v2, "selY1":I
    .local v3, "selX2":I
    .local v4, "selY2":I
    invoke-virtual/range {v0 .. v5}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIIIZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSelectedText(IIIIZ)Ljava/lang/String;
    .locals 7
    .param p1, "selX1"    # I
    .param p2, "selY1"    # I
    .param p3, "selX2"    # I
    .param p4, "selY2"    # I
    .param p5, "joinBackLines"    # Z

    .line 122
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .end local p1    # "selX1":I
    .end local p2    # "selY1":I
    .end local p3    # "selX2":I
    .end local p4    # "selY2":I
    .end local p5    # "joinBackLines":Z
    .local v1, "selX1":I
    .local v2, "selY1":I
    .local v3, "selX2":I
    .local v4, "selY2":I
    .local v5, "joinBackLines":Z
    invoke-virtual/range {v0 .. v6}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIIIZZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSelectedText(IIIIZZ)Ljava/lang/String;
    .locals 17
    .param p1, "selX1"    # I
    .param p2, "selY1"    # I
    .param p3, "selX2"    # I
    .param p4, "selY2"    # I
    .param p5, "joinBackLines"    # Z
    .param p6, "joinFullLines"    # Z

    .line 126
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 127
    .local v1, "builder":Ljava/lang/StringBuilder;
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    .line 129
    .local v2, "columns":I
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v3

    neg-int v3, v3

    move/from16 v4, p2

    if-ge v4, v3, :cond_0

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v3

    neg-int v3, v3

    .end local p2    # "selY1":I
    .local v3, "selY1":I
    goto :goto_0

    .end local v3    # "selY1":I
    .restart local p2    # "selY1":I
    :cond_0
    move v3, v4

    .line 130
    .end local p2    # "selY1":I
    .restart local v3    # "selY1":I
    :goto_0
    iget v4, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    const/4 v5, 0x1

    move/from16 v6, p4

    if-lt v6, v4, :cond_1

    iget v4, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    sub-int/2addr v4, v5

    .end local p4    # "selY2":I
    .local v4, "selY2":I
    goto :goto_1

    .end local v4    # "selY2":I
    .restart local p4    # "selY2":I
    :cond_1
    move v4, v6

    .line 132
    .end local p4    # "selY2":I
    .restart local v4    # "selY2":I
    :goto_1
    move v6, v3

    .local v6, "row":I
    :goto_2
    if-gt v6, v4, :cond_f

    .line 133
    if-ne v6, v3, :cond_2

    move/from16 v8, p1

    goto :goto_3

    :cond_2
    const/4 v8, 0x0

    .line 135
    .local v8, "x1":I
    :goto_3
    if-ne v6, v4, :cond_3

    .line 136
    add-int/lit8 v9, p3, 0x1

    .line 137
    .local v9, "x2":I
    if-le v9, v2, :cond_4

    move v9, v2

    goto :goto_4

    .line 139
    .end local v9    # "x2":I
    :cond_3
    move v9, v2

    .line 141
    .restart local v9    # "x2":I
    :cond_4
    :goto_4
    iget-object v10, v0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    invoke-virtual {v0, v6}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v11

    aget-object v10, v10, v11

    .line 142
    .local v10, "lineObject":Lcom/termux/terminal/TerminalRow;
    invoke-virtual {v10, v8}, Lcom/termux/terminal/TerminalRow;->findStartOfColumn(I)I

    move-result v11

    .line 143
    .local v11, "x1Index":I
    iget v12, v0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-ge v9, v12, :cond_5

    invoke-virtual {v10, v9}, Lcom/termux/terminal/TerminalRow;->findStartOfColumn(I)I

    move-result v12

    goto :goto_5

    :cond_5
    invoke-virtual {v10}, Lcom/termux/terminal/TerminalRow;->getSpaceUsed()I

    move-result v12

    .line 144
    .local v12, "x2Index":I
    :goto_5
    if-ne v12, v11, :cond_6

    .line 146
    add-int/lit8 v13, v9, 0x1

    invoke-virtual {v10, v13}, Lcom/termux/terminal/TerminalRow;->findStartOfColumn(I)I

    move-result v12

    .line 148
    :cond_6
    iget-object v13, v10, Lcom/termux/terminal/TerminalRow;->mText:[C

    .line 149
    .local v13, "line":[C
    const/4 v14, -0x1

    .line 151
    .local v14, "lastPrintingCharIndex":I
    invoke-virtual {v0, v6}, Lcom/termux/terminal/TerminalBuffer;->getLineWrap(I)Z

    move-result v15

    .line 152
    .local v15, "rowLineWrap":Z
    if-eqz v15, :cond_7

    if-ne v9, v2, :cond_7

    .line 154
    add-int/lit8 v14, v12, -0x1

    move/from16 v16, v2

    const/16 p2, 0x1

    goto :goto_7

    .line 156
    :cond_7
    move/from16 v16, v11

    move/from16 v5, v16

    const/16 p2, 0x1

    .local v5, "i":I
    :goto_6
    if-ge v5, v12, :cond_9

    .line 157
    aget-char v7, v13, v5

    .line 158
    .local v7, "c":C
    move/from16 v16, v2

    .end local v2    # "columns":I
    .local v16, "columns":I
    const/16 v2, 0x20

    if-eq v7, v2, :cond_8

    move v2, v5

    move v14, v2

    .line 156
    .end local v7    # "c":C
    :cond_8
    add-int/lit8 v5, v5, 0x1

    move/from16 v2, v16

    goto :goto_6

    .end local v16    # "columns":I
    .restart local v2    # "columns":I
    :cond_9
    move/from16 v16, v2

    .line 162
    .end local v2    # "columns":I
    .end local v5    # "i":I
    .restart local v16    # "columns":I
    :goto_7
    sub-int v2, v14, v11

    add-int/lit8 v2, v2, 0x1

    .line 163
    .local v2, "len":I
    const/4 v5, -0x1

    if-eq v14, v5, :cond_a

    if-lez v2, :cond_a

    .line 164
    invoke-virtual {v1, v13, v11, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 166
    :cond_a
    add-int/lit8 v5, v12, -0x1

    if-ne v14, v5, :cond_b

    const/4 v7, 0x1

    goto :goto_8

    :cond_b
    const/4 v7, 0x0

    .line 167
    .local v7, "lineFillsWidth":Z
    :goto_8
    if-eqz p5, :cond_c

    if-nez v15, :cond_e

    :cond_c
    if-eqz p6, :cond_d

    if-nez v7, :cond_e

    :cond_d
    if-ge v6, v4, :cond_e

    iget v5, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    add-int/lit8 v5, v5, -0x1

    if-ge v6, v5, :cond_e

    .line 168
    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    .end local v2    # "len":I
    .end local v7    # "lineFillsWidth":Z
    .end local v8    # "x1":I
    .end local v9    # "x2":I
    .end local v10    # "lineObject":Lcom/termux/terminal/TerminalRow;
    .end local v11    # "x1Index":I
    .end local v12    # "x2Index":I
    .end local v13    # "line":[C
    .end local v14    # "lastPrintingCharIndex":I
    .end local v15    # "rowLineWrap":Z
    :cond_e
    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v16

    const/4 v5, 0x1

    goto/16 :goto_2

    .end local v16    # "columns":I
    .local v2, "columns":I
    :cond_f
    move/from16 v16, v2

    .line 170
    .end local v2    # "columns":I
    .end local v6    # "row":I
    .restart local v16    # "columns":I
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public declared-synchronized getSixelBitmap(J)Landroid/graphics/Bitmap;
    .locals 2
    .param p1, "style"    # J

    monitor-enter p0

    .line 583
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/termux/terminal/TerminalBuffer;->getTerminalBitmap(J)Lcom/termux/terminal/TerminalBitmap;

    move-result-object v0

    .line 584
    .local v0, "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/termux/terminal/TerminalBitmap;->mBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit p0

    return-object v1

    .line 582
    .end local v0    # "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    .end local p1    # "style":J
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getSixelRect(J)Landroid/graphics/Rect;
    .locals 9
    .param p1, "style"    # J

    monitor-enter p0

    .line 589
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/termux/terminal/TerminalBuffer;->getTerminalBitmap(J)Lcom/termux/terminal/TerminalBitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 590
    .local v0, "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    if-nez v0, :cond_0

    .line 591
    monitor-exit p0

    const/4 v1, 0x0

    return-object v1

    .line 594
    :cond_0
    :try_start_1
    invoke-static {p1, p2}, Lcom/termux/terminal/TextStyle;->getTerminalBitmapX(J)I

    move-result v1

    .line 595
    .local v1, "x":I
    invoke-static {p1, p2}, Lcom/termux/terminal/TextStyle;->getTerminalBitmapY(J)I

    move-result v2

    .line 596
    .local v2, "y":I
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v0, Lcom/termux/terminal/TerminalBitmap;->mCellWidth:I

    mul-int v4, v4, v1

    iget v5, v0, Lcom/termux/terminal/TerminalBitmap;->mCellHeight:I

    mul-int v5, v5, v2

    add-int/lit8 v6, v1, 0x1

    iget v7, v0, Lcom/termux/terminal/TerminalBitmap;->mCellWidth:I

    mul-int v6, v6, v7

    add-int/lit8 v7, v2, 0x1

    iget v8, v0, Lcom/termux/terminal/TerminalBitmap;->mCellHeight:I

    mul-int v7, v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v3

    .line 588
    .end local v0    # "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    .end local v1    # "x":I
    .end local v2    # "y":I
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    .end local p1    # "style":J
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public getStyleAt(II)J
    .locals 2
    .param p1, "externalRow"    # I
    .param p2, "column"    # I

    .line 532
    invoke-virtual {p0, p1}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/termux/terminal/TerminalBuffer;->allocateFullLineIfNecessary(I)Lcom/termux/terminal/TerminalRow;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/termux/terminal/TerminalRow;->getStyle(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public declared-synchronized getTerminalBitmap(J)Lcom/termux/terminal/TerminalBitmap;
    .locals 3
    .param p1, "style"    # J

    monitor-enter p0

    .line 574
    :try_start_0
    invoke-static {p1, p2}, Lcom/termux/terminal/TextStyle;->getTerminalBitmapNum(J)I

    move-result v0

    .line 575
    .local v0, "bitmapNum":I
    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/termux/terminal/TerminalBitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit p0

    return-object v1

    .line 573
    .end local v0    # "bitmapNum":I
    .end local p1    # "style":J
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getTranscriptText()Ljava/lang/String;
    .locals 4

    .line 106
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v0

    neg-int v0, v0

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTranscriptTextWithFullLinesJoined()Ljava/lang/String;
    .locals 8

    .line 114
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v0

    neg-int v3, v0

    iget v4, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    iget v5, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v2, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIIIZZ)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTranscriptTextWithoutJoinedLines()Ljava/lang/String;
    .locals 7

    .line 110
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->getActiveTranscriptRows()I

    move-result v0

    neg-int v3, v0

    iget v4, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    iget v5, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIIIZ)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWordAtLocation(II)Ljava/lang/String;
    .locals 12
    .param p1, "x"    # I
    .param p2, "y"    # I

    .line 177
    move v0, p2

    .line 178
    .local v0, "y1":I
    move v1, p2

    move v4, v0

    .line 179
    .end local v0    # "y1":I
    .local v1, "y2":I
    .local v4, "y1":I
    :goto_0
    const-string v0, "\n"

    if-lez v4, :cond_0

    add-int/lit8 v7, v4, -0x1

    iget v8, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v6, 0x0

    move-object v5, p0

    move v9, p2

    .end local p2    # "y":I
    .local v9, "y":I
    invoke-virtual/range {v5 .. v11}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIIIZZ)Ljava/lang/String;

    move-result-object p2

    move v7, v9

    .end local v9    # "y":I
    .local v7, "y":I
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 180
    add-int/lit8 v4, v4, -0x1

    move p2, v7

    goto :goto_0

    .line 179
    .end local v7    # "y":I
    .restart local p2    # "y":I
    :cond_0
    move-object v5, p0

    move v7, p2

    .line 182
    .end local p2    # "y":I
    .restart local v7    # "y":I
    :cond_1
    :goto_1
    iget p2, v5, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-ge v1, p2, :cond_2

    iget v8, v5, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    add-int/lit8 v9, v1, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v6, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIIIZZ)Ljava/lang/String;

    move-result-object p2

    move v9, v7

    .end local v7    # "y":I
    .restart local v9    # "y":I
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 183
    add-int/lit8 v1, v1, 0x1

    move v7, v9

    goto :goto_1

    .line 182
    .end local v9    # "y":I
    .restart local v7    # "y":I
    :cond_2
    move v9, v7

    .line 187
    .end local v7    # "y":I
    .restart local v9    # "y":I
    :cond_3
    move-object v2, v5

    iget v5, v2, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v3, 0x0

    move v6, v1

    .end local v1    # "y2":I
    .local v6, "y2":I
    invoke-virtual/range {v2 .. v8}, Lcom/termux/terminal/TerminalBuffer;->getSelectedText(IIIIZZ)Ljava/lang/String;

    move-result-object p2

    .line 189
    move-object v5, v2

    .local p2, "text":Ljava/lang/String;
    sub-int v0, v9, v4

    iget v1, v5, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    mul-int v0, v0, v1

    add-int/2addr v0, p1

    .line 191
    .local v0, "textOffset":I
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, ""

    if-lt v0, v1, :cond_4

    .line 194
    return-object v2

    .line 199
    :cond_4
    const/16 v1, 0x20

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v3

    .line 200
    .local v3, "x1":I
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 201
    .local v1, "x2":I
    const/4 v7, -0x1

    if-ne v1, v7, :cond_5

    .line 202
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    .line 205
    :cond_5
    if-ne v3, v1, :cond_6

    .line 207
    return-object v2

    .line 209
    :cond_6
    add-int/lit8 v2, v3, 0x1

    invoke-virtual {p2, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public declared-synchronized removeScrolledOutTerminalBitmaps(I)V
    .locals 7
    .param p1, "row"    # I

    monitor-enter p0

    .line 712
    :try_start_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 714
    .local v0, "bitmapsToRemove":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "column":I
    :goto_0
    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-ge v1, v2, :cond_1

    .line 715
    iget-object v2, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v2, v2, p1

    invoke-virtual {v2, v1}, Lcom/termux/terminal/TerminalRow;->getStyle(I)J

    move-result-wide v2

    .line 716
    .local v2, "columnStyle":J
    invoke-static {v2, v3}, Lcom/termux/terminal/TextStyle;->getTerminalBitmapNum(J)I

    move-result v4

    .line 717
    .local v4, "bitmapNum":I
    if-ltz v4, :cond_0

    .line 718
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 714
    .end local v2    # "columnStyle":J
    .end local v4    # "bitmapNum":I
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 722
    .end local v1    # "column":I
    :cond_1
    add-int/lit8 v1, p1, 0x1

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    if-ge v1, v2, :cond_3

    .line 723
    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    add-int/lit8 v2, p1, 0x1

    aget-object v1, v1, v2

    .line 724
    .local v1, "nextLine":Lcom/termux/terminal/TerminalRow;
    iget-boolean v2, v1, Lcom/termux/terminal/TerminalRow;->mHasTerminalBitmap:Z

    if-eqz v2, :cond_3

    .line 725
    const/4 v2, 0x0

    .local v2, "column":I
    :goto_1
    iget v3, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-ge v2, v3, :cond_3

    .line 726
    invoke-virtual {v1, v2}, Lcom/termux/terminal/TerminalRow;->getStyle(I)J

    move-result-wide v3

    .line 727
    .local v3, "columnStyle":J
    invoke-static {v3, v4}, Lcom/termux/terminal/TextStyle;->getTerminalBitmapNum(J)I

    move-result v5

    .line 728
    .local v5, "bitmapNum":I
    if-ltz v5, :cond_2

    .line 729
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 725
    .end local v3    # "columnStyle":J
    .end local v5    # "bitmapNum":I
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 735
    .end local v1    # "nextLine":Lcom/termux/terminal/TerminalRow;
    .end local v2    # "column":I
    :cond_3
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 736
    .local v2, "bitmapStyle":Ljava/lang/Integer;
    iget-object v3, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 737
    nop

    .end local v2    # "bitmapStyle":Ljava/lang/Integer;
    goto :goto_2

    .line 738
    :cond_4
    monitor-exit p0

    return-void

    .line 711
    .end local v0    # "bitmapsToRemove":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .end local p1    # "row":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public resize(III[IJZ)V
    .locals 37
    .param p1, "newColumns"    # I
    .param p2, "newRows"    # I
    .param p3, "newTotalRows"    # I
    .param p4, "cursor"    # [I
    .param p5, "currentStyle"    # J
    .param p7, "altScreen"    # Z

    .line 270
    move-object/from16 v0, p0

    move/from16 v6, p1

    move/from16 v7, p2

    move/from16 v8, p3

    move-wide/from16 v9, p5

    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-ne v6, v1, :cond_9

    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    if-gt v7, v1, :cond_9

    .line 272
    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    sub-int/2addr v1, v7

    .line 273
    .local v1, "shiftDownOfTopRow":I
    if-lez v1, :cond_4

    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-ge v1, v2, :cond_4

    .line 275
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    sub-int/2addr v2, v12

    .local v2, "i":I
    :goto_0
    if-lez v2, :cond_3

    .line 276
    aget v3, p4, v12

    if-lt v3, v2, :cond_0

    goto :goto_1

    .line 277
    :cond_0
    invoke-virtual {v0, v2}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v3

    .line 278
    .local v3, "r":I
    iget-object v4, v0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v4, v4, v3

    if-eqz v4, :cond_1

    iget-object v4, v0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lcom/termux/terminal/TerminalRow;->isBlank()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 279
    :cond_1
    add-int/lit8 v1, v1, -0x1

    if-nez v1, :cond_2

    goto :goto_1

    .line 275
    .end local v3    # "r":I
    :cond_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .end local v2    # "i":I
    :cond_3
    :goto_1
    goto :goto_3

    .line 282
    :cond_4
    if-gez v1, :cond_6

    .line 284
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    neg-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 285
    .local v2, "actualShift":I
    if-eq v1, v2, :cond_6

    .line 287
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    sub-int v4, v2, v1

    if-ge v3, v4, :cond_5

    .line 288
    iget v4, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    iget v5, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    add-int/2addr v4, v5

    add-int/2addr v4, v3

    iget v5, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    rem-int/2addr v4, v5

    invoke-virtual {v0, v4}, Lcom/termux/terminal/TerminalBuffer;->allocateFullLineIfNecessary(I)Lcom/termux/terminal/TerminalRow;

    move-result-object v4

    invoke-virtual {v4, v9, v10}, Lcom/termux/terminal/TerminalRow;->clear(J)V

    .line 287
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 289
    .end local v3    # "i":I
    :cond_5
    move v1, v2

    .line 292
    .end local v2    # "actualShift":I
    :cond_6
    :goto_3
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    add-int/2addr v2, v1

    iput v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    .line 293
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    if-gez v2, :cond_7

    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    iget v3, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    add-int/2addr v2, v3

    goto :goto_4

    :cond_7
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    iget v3, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    rem-int/2addr v2, v3

    :goto_4
    iput v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    .line 294
    iput v8, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    .line 295
    if-eqz p7, :cond_8

    const/4 v2, 0x0

    goto :goto_5

    :cond_8
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    add-int/2addr v2, v1

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_5
    iput v2, v0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    .line 296
    aget v2, p4, v12

    sub-int/2addr v2, v1

    aput v2, p4, v12

    .line 297
    iput v7, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    .line 298
    .end local v1    # "shiftDownOfTopRow":I
    const/16 v16, 0x1

    const/16 v21, 0x0

    goto/16 :goto_1a

    .line 300
    :cond_9
    iget-object v13, v0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    .line 301
    .local v13, "oldLines":[Lcom/termux/terminal/TerminalRow;
    new-array v1, v8, [Lcom/termux/terminal/TerminalRow;

    iput-object v1, v0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    .line 302
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    if-ge v1, v8, :cond_a

    .line 303
    iget-object v2, v0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    new-instance v3, Lcom/termux/terminal/TerminalRow;

    invoke-direct {v3, v6, v9, v10}, Lcom/termux/terminal/TerminalRow;-><init>(IJ)V

    aput-object v3, v2, v1

    .line 302
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 305
    .end local v1    # "i":I
    :cond_a
    iget v14, v0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    .line 306
    .local v14, "oldActiveTranscriptRows":I
    iget v15, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    .line 307
    .local v15, "oldScreenFirstRow":I
    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    .line 308
    .local v1, "oldScreenRows":I
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    .line 309
    .local v2, "oldTotalRows":I
    iput v8, v0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    .line 310
    iput v7, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    .line 311
    iput v11, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    iput v11, v0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    .line 312
    iput v6, v0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    .line 314
    const/4 v3, -0x1

    .line 315
    .local v3, "newCursorRow":I
    const/4 v4, -0x1

    .line 316
    .local v4, "newCursorColumn":I
    aget v5, p4, v12

    .line 317
    .local v5, "oldCursorRow":I
    const/16 v16, 0x1

    aget v12, p4, v11

    .line 318
    .local v12, "oldCursorColumn":I
    const/16 v17, 0x0

    .line 320
    .local v17, "newCursorPlaced":Z
    const/16 v18, 0x0

    .line 321
    .local v18, "currentOutputExternalRow":I
    const/16 v19, 0x0

    .line 326
    .local v19, "currentOutputExternalColumn":I
    const/16 v20, 0x0

    .line 327
    .local v20, "skippedBlankLines":I
    neg-int v11, v14

    move/from16 v36, v20

    move/from16 v20, v2

    move/from16 v2, v36

    .local v2, "skippedBlankLines":I
    .local v11, "externalOldRow":I
    .local v20, "oldTotalRows":I
    :goto_7
    if-ge v11, v1, :cond_24

    .line 329
    add-int v22, v15, v11

    .line 330
    .local v22, "internalOldRow":I
    if-gez v22, :cond_b

    add-int v23, v20, v22

    goto :goto_8

    :cond_b
    rem-int v23, v22, v20

    .line 332
    .end local v22    # "internalOldRow":I
    .local v23, "internalOldRow":I
    :goto_8
    aget-object v6, v13, v23

    .line 333
    .local v6, "oldLine":Lcom/termux/terminal/TerminalRow;
    if-ne v11, v5, :cond_c

    const/16 v22, 0x1

    goto :goto_9

    :cond_c
    const/16 v22, 0x0

    .line 335
    .local v22, "cursorAtThisRow":Z
    :goto_9
    if-eqz v6, :cond_23

    if-nez v17, :cond_d

    if-nez v22, :cond_e

    :cond_d
    invoke-virtual {v6}, Lcom/termux/terminal/TerminalRow;->isBlank()Z

    move-result v24

    if-eqz v24, :cond_e

    move/from16 v25, v1

    move/from16 v26, v2

    move/from16 v24, v3

    move v8, v5

    goto/16 :goto_18

    .line 338
    :cond_e
    if-lez v2, :cond_11

    .line 340
    const/16 v24, 0x0

    move/from16 v25, v24

    move/from16 v24, v3

    move/from16 v3, v25

    move/from16 v25, v1

    move/from16 v1, v18

    .end local v18    # "currentOutputExternalRow":I
    .local v1, "currentOutputExternalRow":I
    .local v3, "i":I
    .local v24, "newCursorRow":I
    .local v25, "oldScreenRows":I
    :goto_a
    if-ge v3, v2, :cond_10

    .line 341
    move/from16 v26, v2

    .end local v2    # "skippedBlankLines":I
    .local v26, "skippedBlankLines":I
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_f

    .line 342
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    move/from16 v18, v1

    const/4 v1, 0x0

    .end local v1    # "currentOutputExternalRow":I
    .restart local v18    # "currentOutputExternalRow":I
    invoke-virtual {v0, v1, v2, v9, v10}, Lcom/termux/terminal/TerminalBuffer;->scrollDownOneLine(IIJ)V

    move/from16 v1, v18

    goto :goto_b

    .line 344
    .end local v18    # "currentOutputExternalRow":I
    .restart local v1    # "currentOutputExternalRow":I
    :cond_f
    move/from16 v18, v1

    .end local v1    # "currentOutputExternalRow":I
    .restart local v18    # "currentOutputExternalRow":I
    add-int/lit8 v1, v18, 0x1

    .line 346
    .end local v18    # "currentOutputExternalRow":I
    .restart local v1    # "currentOutputExternalRow":I
    :goto_b
    const/16 v19, 0x0

    .line 340
    add-int/lit8 v3, v3, 0x1

    move/from16 v2, v26

    goto :goto_a

    .end local v26    # "skippedBlankLines":I
    .restart local v2    # "skippedBlankLines":I
    :cond_10
    move/from16 v18, v1

    move/from16 v26, v2

    .line 348
    .end local v1    # "currentOutputExternalRow":I
    .end local v2    # "skippedBlankLines":I
    .end local v3    # "i":I
    .restart local v18    # "currentOutputExternalRow":I
    .restart local v26    # "skippedBlankLines":I
    const/4 v2, 0x0

    move/from16 v26, v2

    .end local v26    # "skippedBlankLines":I
    .restart local v2    # "skippedBlankLines":I
    goto :goto_c

    .line 338
    .end local v24    # "newCursorRow":I
    .end local v25    # "oldScreenRows":I
    .local v1, "oldScreenRows":I
    .local v3, "newCursorRow":I
    :cond_11
    move/from16 v25, v1

    move/from16 v26, v2

    move/from16 v24, v3

    .line 351
    .end local v1    # "oldScreenRows":I
    .end local v2    # "skippedBlankLines":I
    .end local v3    # "newCursorRow":I
    .restart local v24    # "newCursorRow":I
    .restart local v25    # "oldScreenRows":I
    .restart local v26    # "skippedBlankLines":I
    :goto_c
    const/4 v1, 0x0

    .line 352
    .local v1, "lastNonSpaceIndex":I
    const/4 v2, 0x0

    .line 353
    .local v2, "justToCursor":Z
    if-nez v22, :cond_15

    iget-boolean v3, v6, Lcom/termux/terminal/TerminalRow;->mLineWrap:Z

    if-eqz v3, :cond_12

    move/from16 v28, v2

    goto :goto_f

    .line 358
    :cond_12
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_d
    move/from16 v27, v1

    .end local v1    # "lastNonSpaceIndex":I
    .local v27, "lastNonSpaceIndex":I
    invoke-virtual {v6}, Lcom/termux/terminal/TerminalRow;->getSpaceUsed()I

    move-result v1

    if-ge v3, v1, :cond_14

    .line 360
    iget-object v1, v6, Lcom/termux/terminal/TerminalRow;->mText:[C

    aget-char v1, v1, v3

    move/from16 v28, v2

    .end local v2    # "justToCursor":Z
    .local v28, "justToCursor":Z
    const/16 v2, 0x20

    if-eq v1, v2, :cond_13

    .line 361
    add-int/lit8 v1, v3, 0x1

    .end local v27    # "lastNonSpaceIndex":I
    .restart local v1    # "lastNonSpaceIndex":I
    goto :goto_e

    .line 360
    .end local v1    # "lastNonSpaceIndex":I
    .restart local v27    # "lastNonSpaceIndex":I
    :cond_13
    move/from16 v1, v27

    .line 358
    .end local v27    # "lastNonSpaceIndex":I
    .restart local v1    # "lastNonSpaceIndex":I
    :goto_e
    add-int/lit8 v3, v3, 0x1

    move/from16 v2, v28

    goto :goto_d

    .end local v1    # "lastNonSpaceIndex":I
    .end local v28    # "justToCursor":Z
    .restart local v2    # "justToCursor":Z
    .restart local v27    # "lastNonSpaceIndex":I
    :cond_14
    move/from16 v28, v2

    .end local v2    # "justToCursor":Z
    .restart local v28    # "justToCursor":Z
    move/from16 v1, v27

    goto :goto_10

    .line 353
    .end local v3    # "i":I
    .end local v27    # "lastNonSpaceIndex":I
    .end local v28    # "justToCursor":Z
    .restart local v1    # "lastNonSpaceIndex":I
    .restart local v2    # "justToCursor":Z
    :cond_15
    move/from16 v28, v2

    .line 355
    .end local v2    # "justToCursor":Z
    .restart local v28    # "justToCursor":Z
    :goto_f
    invoke-virtual {v6}, Lcom/termux/terminal/TerminalRow;->getSpaceUsed()I

    move-result v1

    .line 356
    if-eqz v22, :cond_16

    const/4 v2, 0x1

    move/from16 v28, v2

    .line 364
    :cond_16
    :goto_10
    const/4 v2, 0x0

    .line 365
    .local v2, "currentOldCol":I
    const-wide/16 v29, 0x0

    .line 366
    .local v29, "styleAtCol":J
    const/4 v3, 0x0

    move/from16 v36, v17

    move/from16 v17, v4

    move/from16 v4, v18

    move/from16 v18, v36

    .restart local v3    # "i":I
    .local v4, "currentOutputExternalRow":I
    .local v17, "newCursorColumn":I
    .local v18, "newCursorPlaced":Z
    :goto_11
    if-ge v3, v1, :cond_1f

    .line 368
    move/from16 v27, v1

    .end local v1    # "lastNonSpaceIndex":I
    .restart local v27    # "lastNonSpaceIndex":I
    iget-object v1, v6, Lcom/termux/terminal/TerminalRow;->mText:[C

    aget-char v1, v1, v3

    .line 369
    .local v1, "c":C
    invoke-static {v1}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v31

    if-eqz v31, :cond_17

    move/from16 v31, v3

    .end local v3    # "i":I
    .local v31, "i":I
    iget-object v3, v6, Lcom/termux/terminal/TerminalRow;->mText:[C

    add-int/lit8 v31, v31, 0x1

    aget-char v3, v3, v31

    invoke-static {v1, v3}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v3

    goto :goto_12

    .end local v31    # "i":I
    .restart local v3    # "i":I
    :cond_17
    move/from16 v31, v3

    .end local v3    # "i":I
    .restart local v31    # "i":I
    move v3, v1

    .line 370
    .local v3, "codePoint":I
    :goto_12
    invoke-static {v3}, Lcom/termux/terminal/WcWidth;->width(I)I

    move-result v32

    .line 372
    .local v32, "displayWidth":I
    if-lez v32, :cond_18

    invoke-virtual {v6, v2}, Lcom/termux/terminal/TerminalRow;->getStyle(I)J

    move-result-wide v29

    .line 375
    :cond_18
    move/from16 v33, v1

    .end local v1    # "c":C
    .local v33, "c":C
    add-int v1, v19, v32

    move/from16 v34, v2

    .end local v2    # "currentOldCol":I
    .local v34, "currentOldCol":I
    iget v2, v0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-le v1, v2, :cond_1b

    .line 376
    invoke-virtual {v0, v4}, Lcom/termux/terminal/TerminalBuffer;->setLineWrap(I)V

    .line 377
    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    add-int/lit8 v1, v1, -0x1

    if-ne v4, v1, :cond_1a

    .line 378
    if-eqz v18, :cond_19

    add-int/lit8 v24, v24, -0x1

    .line 379
    :cond_19
    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v9, v10}, Lcom/termux/terminal/TerminalBuffer;->scrollDownOneLine(IIJ)V

    goto :goto_13

    .line 381
    :cond_1a
    add-int/lit8 v4, v4, 0x1

    .line 383
    :goto_13
    const/16 v19, 0x0

    move v2, v4

    goto :goto_14

    .line 375
    :cond_1b
    move v2, v4

    .line 386
    .end local v4    # "currentOutputExternalRow":I
    .local v2, "currentOutputExternalRow":I
    :goto_14
    if-gtz v32, :cond_1c

    if-lez v19, :cond_1c

    const/4 v1, 0x1

    goto :goto_15

    :cond_1c
    const/4 v1, 0x0

    :goto_15
    move/from16 v35, v1

    .line 387
    .local v35, "offsetDueToCombiningChar":I
    sub-int v1, v19, v35

    .line 388
    .local v1, "outputColumn":I
    move v8, v5

    move-wide/from16 v4, v29

    move/from16 v7, v34

    .end local v5    # "oldCursorRow":I
    .end local v29    # "styleAtCol":J
    .end local v34    # "currentOldCol":I
    .local v4, "styleAtCol":J
    .local v7, "currentOldCol":I
    .local v8, "oldCursorRow":I
    invoke-virtual/range {v0 .. v5}, Lcom/termux/terminal/TerminalBuffer;->setChar(IIIJ)V

    .line 390
    if-lez v32, :cond_1e

    .line 391
    if-ne v8, v11, :cond_1d

    if-ne v12, v7, :cond_1d

    .line 392
    move/from16 v17, v19

    .line 393
    move/from16 v24, v2

    .line 394
    const/16 v18, 0x1

    .line 396
    :cond_1d
    add-int v7, v7, v32

    .line 397
    add-int v19, v19, v32

    .line 398
    if-eqz v28, :cond_1e

    if-eqz v18, :cond_1e

    move-wide/from16 v29, v4

    move v4, v2

    move v2, v7

    goto :goto_16

    .line 366
    .end local v1    # "outputColumn":I
    .end local v3    # "codePoint":I
    .end local v32    # "displayWidth":I
    .end local v33    # "c":C
    .end local v35    # "offsetDueToCombiningChar":I
    :cond_1e
    add-int/lit8 v3, v31, 0x1

    move-wide/from16 v29, v4

    move v5, v8

    move/from16 v1, v27

    move/from16 v8, p3

    move v4, v2

    move v2, v7

    move/from16 v7, p2

    .end local v31    # "i":I
    .local v3, "i":I
    goto/16 :goto_11

    .end local v7    # "currentOldCol":I
    .end local v8    # "oldCursorRow":I
    .end local v27    # "lastNonSpaceIndex":I
    .local v1, "lastNonSpaceIndex":I
    .local v2, "currentOldCol":I
    .local v4, "currentOutputExternalRow":I
    .restart local v5    # "oldCursorRow":I
    .restart local v29    # "styleAtCol":J
    :cond_1f
    move/from16 v27, v1

    move v7, v2

    move/from16 v31, v3

    move v8, v5

    .line 402
    .end local v1    # "lastNonSpaceIndex":I
    .end local v3    # "i":I
    .end local v5    # "oldCursorRow":I
    .restart local v8    # "oldCursorRow":I
    .restart local v27    # "lastNonSpaceIndex":I
    :goto_16
    add-int/lit8 v1, v25, -0x1

    if-eq v11, v1, :cond_22

    iget-boolean v1, v6, Lcom/termux/terminal/TerminalRow;->mLineWrap:Z

    if-nez v1, :cond_22

    .line 403
    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    add-int/lit8 v1, v1, -0x1

    if-ne v4, v1, :cond_21

    .line 404
    if-eqz v18, :cond_20

    add-int/lit8 v24, v24, -0x1

    .line 405
    :cond_20
    iget v1, v0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v9, v10}, Lcom/termux/terminal/TerminalBuffer;->scrollDownOneLine(IIJ)V

    goto :goto_17

    .line 407
    :cond_21
    add-int/lit8 v4, v4, 0x1

    .line 409
    :goto_17
    const/4 v1, 0x0

    move/from16 v2, v18

    move/from16 v18, v4

    move/from16 v4, v17

    move/from16 v17, v2

    move/from16 v19, v1

    move/from16 v3, v24

    move/from16 v2, v26

    .end local v19    # "currentOutputExternalColumn":I
    .local v1, "currentOutputExternalColumn":I
    goto :goto_19

    .line 327
    .end local v1    # "currentOutputExternalColumn":I
    .end local v2    # "currentOldCol":I
    .end local v6    # "oldLine":Lcom/termux/terminal/TerminalRow;
    .end local v22    # "cursorAtThisRow":Z
    .end local v23    # "internalOldRow":I
    .end local v27    # "lastNonSpaceIndex":I
    .end local v28    # "justToCursor":Z
    .end local v29    # "styleAtCol":J
    .restart local v19    # "currentOutputExternalColumn":I
    :cond_22
    move/from16 v2, v18

    move/from16 v18, v4

    move/from16 v4, v17

    move/from16 v17, v2

    move/from16 v3, v24

    move/from16 v2, v26

    goto :goto_19

    .line 335
    .end local v8    # "oldCursorRow":I
    .end local v24    # "newCursorRow":I
    .end local v25    # "oldScreenRows":I
    .end local v26    # "skippedBlankLines":I
    .local v1, "oldScreenRows":I
    .local v2, "skippedBlankLines":I
    .local v3, "newCursorRow":I
    .local v4, "newCursorColumn":I
    .restart local v5    # "oldCursorRow":I
    .restart local v6    # "oldLine":Lcom/termux/terminal/TerminalRow;
    .local v17, "newCursorPlaced":Z
    .local v18, "currentOutputExternalRow":I
    .restart local v22    # "cursorAtThisRow":Z
    .restart local v23    # "internalOldRow":I
    :cond_23
    move/from16 v25, v1

    move/from16 v26, v2

    move/from16 v24, v3

    move v8, v5

    .line 336
    .end local v1    # "oldScreenRows":I
    .end local v2    # "skippedBlankLines":I
    .end local v3    # "newCursorRow":I
    .end local v5    # "oldCursorRow":I
    .restart local v8    # "oldCursorRow":I
    .restart local v24    # "newCursorRow":I
    .restart local v25    # "oldScreenRows":I
    .restart local v26    # "skippedBlankLines":I
    :goto_18
    add-int/lit8 v2, v26, 0x1

    .line 337
    .end local v26    # "skippedBlankLines":I
    .restart local v2    # "skippedBlankLines":I
    move/from16 v3, v24

    .line 327
    .end local v6    # "oldLine":Lcom/termux/terminal/TerminalRow;
    .end local v22    # "cursorAtThisRow":Z
    .end local v23    # "internalOldRow":I
    .end local v24    # "newCursorRow":I
    .restart local v3    # "newCursorRow":I
    :goto_19
    add-int/lit8 v11, v11, 0x1

    move/from16 v6, p1

    move/from16 v7, p2

    move v5, v8

    move/from16 v1, v25

    move/from16 v8, p3

    goto/16 :goto_7

    .end local v8    # "oldCursorRow":I
    .end local v25    # "oldScreenRows":I
    .restart local v1    # "oldScreenRows":I
    .restart local v5    # "oldCursorRow":I
    :cond_24
    move/from16 v25, v1

    move/from16 v26, v2

    move/from16 v24, v3

    move v8, v5

    .line 413
    .end local v1    # "oldScreenRows":I
    .end local v2    # "skippedBlankLines":I
    .end local v3    # "newCursorRow":I
    .end local v5    # "oldCursorRow":I
    .end local v11    # "externalOldRow":I
    .restart local v8    # "oldCursorRow":I
    .restart local v24    # "newCursorRow":I
    .restart local v25    # "oldScreenRows":I
    .restart local v26    # "skippedBlankLines":I
    const/16 v21, 0x0

    aput v4, p4, v21

    .line 414
    aput v24, p4, v16

    .line 418
    .end local v4    # "newCursorColumn":I
    .end local v8    # "oldCursorRow":I
    .end local v12    # "oldCursorColumn":I
    .end local v13    # "oldLines":[Lcom/termux/terminal/TerminalRow;
    .end local v14    # "oldActiveTranscriptRows":I
    .end local v15    # "oldScreenFirstRow":I
    .end local v17    # "newCursorPlaced":Z
    .end local v18    # "currentOutputExternalRow":I
    .end local v19    # "currentOutputExternalColumn":I
    .end local v20    # "oldTotalRows":I
    .end local v24    # "newCursorRow":I
    .end local v25    # "oldScreenRows":I
    .end local v26    # "skippedBlankLines":I
    :goto_1a
    aget v1, p4, v21

    if-ltz v1, :cond_25

    aget v1, p4, v16

    if-gez v1, :cond_26

    :cond_25
    const/16 v21, 0x0

    aput v21, p4, v16

    aput v21, p4, v21

    .line 419
    :cond_26
    return-void
.end method

.method public scrollDownOneLine(IIJ)V
    .locals 4
    .param p1, "topMargin"    # I
    .param p2, "bottomMargin"    # I
    .param p3, "style"    # J

    .line 450
    add-int/lit8 v0, p2, -0x1

    if-gt p1, v0, :cond_3

    if-ltz p1, :cond_3

    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-gt p2, v0, :cond_3

    .line 454
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    invoke-direct {p0, v0, p1}, Lcom/termux/terminal/TerminalBuffer;->blockCopyLinesDown(II)V

    .line 457
    invoke-virtual {p0, p2}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v0

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    sub-int/2addr v1, p2

    invoke-direct {p0, v0, v1}, Lcom/termux/terminal/TerminalBuffer;->blockCopyLinesDown(II)V

    .line 460
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenFirstRow:I

    .line 462
    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    iget v1, p0, Lcom/termux/terminal/TerminalBuffer;->mTotalRows:I

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_0

    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/termux/terminal/TerminalBuffer;->mActiveTranscriptRows:I

    .line 465
    :cond_0
    add-int/lit8 v0, p2, -0x1

    invoke-virtual {p0, v0}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v0

    .line 466
    .local v0, "blankRow":I
    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v1, v1, v0

    if-nez v1, :cond_1

    .line 467
    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    new-instance v2, Lcom/termux/terminal/TerminalRow;

    iget v3, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    invoke-direct {v2, v3, p3, p4}, Lcom/termux/terminal/TerminalRow;-><init>(IJ)V

    aput-object v2, v1, v0

    goto :goto_0

    .line 470
    :cond_1
    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v1, v1, v0

    iget-boolean v1, v1, Lcom/termux/terminal/TerminalRow;->mHasTerminalBitmap:Z

    if-eqz v1, :cond_2

    .line 471
    invoke-virtual {p0, v0}, Lcom/termux/terminal/TerminalBuffer;->removeScrolledOutTerminalBitmaps(I)V

    .line 473
    :cond_2
    iget-object v1, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    aget-object v1, v1, v0

    invoke-virtual {v1, p3, p4}, Lcom/termux/terminal/TerminalRow;->clear(J)V

    .line 475
    :goto_0
    return-void

    .line 451
    .end local v0    # "blankRow":I
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "topMargin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", bottomMargin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mScreenRows="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setChar(IIIJ)V
    .locals 3
    .param p1, "column"    # I
    .param p2, "row"    # I
    .param p3, "codePoint"    # I
    .param p4, "style"    # J

    .line 525
    if-ltz p2, :cond_0

    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    if-ge p2, v0, :cond_0

    if-ltz p1, :cond_0

    iget v0, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    if-ge p1, v0, :cond_0

    .line 527
    invoke-virtual {p0, p2}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result p2

    .line 528
    invoke-virtual {p0, p2}, Lcom/termux/terminal/TerminalBuffer;->allocateFullLineIfNecessary(I)Lcom/termux/terminal/TerminalRow;

    move-result-object v0

    invoke-virtual {v0, p1, p3, p4, p5}, Lcom/termux/terminal/TerminalRow;->setChar(IIJ)V

    .line 529
    return-void

    .line 526
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TerminalBuffer.setChar(): row="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", column="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mScreenRows="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mScreenRows:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mColumns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/termux/terminal/TerminalBuffer;->mColumns:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setLineWrap(I)V
    .locals 2
    .param p1, "row"    # I

    .line 249
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    invoke-virtual {p0, p1}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/termux/terminal/TerminalRow;->mLineWrap:Z

    .line 250
    return-void
.end method

.method public setOrClearEffect(IZZZIIIIII)V
    .locals 17
    .param p1, "bits"    # I
    .param p2, "setOrClear"    # Z
    .param p3, "reverse"    # Z
    .param p4, "rectangular"    # Z
    .param p5, "leftMargin"    # I
    .param p6, "rightMargin"    # I
    .param p7, "top"    # I
    .param p8, "left"    # I
    .param p9, "bottom"    # I
    .param p10, "right"    # I

    .line 538
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p9

    move/from16 v3, p7

    .local v3, "y":I
    :goto_0
    if-ge v3, v2, :cond_7

    .line 539
    iget-object v4, v0, Lcom/termux/terminal/TerminalBuffer;->mLines:[Lcom/termux/terminal/TerminalRow;

    invoke-virtual {v0, v3}, Lcom/termux/terminal/TerminalBuffer;->externalToInternalRow(I)I

    move-result v5

    aget-object v4, v4, v5

    .line 540
    .local v4, "line":Lcom/termux/terminal/TerminalRow;
    if-nez p4, :cond_1

    move/from16 v5, p7

    if-ne v3, v5, :cond_0

    goto :goto_1

    :cond_0
    move/from16 v6, p5

    goto :goto_2

    :cond_1
    move/from16 v5, p7

    :goto_1
    move/from16 v6, p8

    .line 541
    .local v6, "startOfLine":I
    :goto_2
    if-nez p4, :cond_3

    add-int/lit8 v7, v3, 0x1

    if-ne v7, v2, :cond_2

    goto :goto_3

    :cond_2
    move/from16 v7, p6

    goto :goto_4

    :cond_3
    :goto_3
    move/from16 v7, p10

    .line 542
    .local v7, "endOfLine":I
    :goto_4
    move v8, v6

    .local v8, "x":I
    :goto_5
    if-ge v8, v7, :cond_6

    .line 543
    invoke-virtual {v4, v8}, Lcom/termux/terminal/TerminalRow;->getStyle(I)J

    move-result-wide v9

    .line 544
    .local v9, "currentStyle":J
    invoke-static {v9, v10}, Lcom/termux/terminal/TextStyle;->decodeForeColor(J)I

    move-result v11

    .line 545
    .local v11, "foreColor":I
    invoke-static {v9, v10}, Lcom/termux/terminal/TextStyle;->decodeBackColor(J)I

    move-result v12

    .line 546
    .local v12, "backColor":I
    invoke-static {v9, v10}, Lcom/termux/terminal/TextStyle;->decodeEffect(J)I

    move-result v13

    .line 547
    .local v13, "effect":I
    if-eqz p3, :cond_4

    .line 549
    not-int v14, v1

    and-int/2addr v14, v13

    not-int v15, v13

    and-int/2addr v15, v1

    or-int v13, v14, v15

    goto :goto_6

    .line 550
    :cond_4
    if-eqz p2, :cond_5

    .line 551
    or-int/2addr v13, v1

    goto :goto_6

    .line 553
    :cond_5
    not-int v14, v1

    and-int/2addr v13, v14

    .line 555
    :goto_6
    iget-object v14, v4, Lcom/termux/terminal/TerminalRow;->mStyle:[J

    invoke-static {v11, v12, v13}, Lcom/termux/terminal/TextStyle;->encode(III)J

    move-result-wide v15

    aput-wide v15, v14, v8

    .line 542
    .end local v9    # "currentStyle":J
    .end local v11    # "foreColor":I
    .end local v12    # "backColor":I
    .end local v13    # "effect":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 538
    .end local v4    # "line":Lcom/termux/terminal/TerminalRow;
    .end local v6    # "startOfLine":I
    .end local v7    # "endOfLine":I
    .end local v8    # "x":I
    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    move/from16 v5, p7

    .line 558
    .end local v3    # "y":I
    return-void
.end method

.method public declared-synchronized sixelClear()V
    .locals 1

    monitor-enter p0

    .line 630
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 631
    monitor-exit p0

    return-void

    .line 629
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized sixelEnd(IIII)I
    .locals 9
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "cellW"    # I
    .param p4, "cellH"    # I

    monitor-enter p0

    .line 609
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 611
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/termux/terminal/TerminalBuffer;->getFreeTerminalBitmapNum()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v3, v0

    .line 612
    .local v3, "bitmapNum":I
    if-gez v3, :cond_1

    .line 613
    :try_start_2
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v2, "TerminalBuffer"

    const-string v4, "Cannot create more than 2147483647 bitmaps"

    invoke-static {v0, v2, v4}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 614
    monitor-exit p0

    return v1

    .line 608
    .end local v3    # "bitmapNum":I
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    .end local p1    # "x":I
    .end local p2    # "y":I
    .end local p3    # "cellW":I
    .end local p4    # "cellH":I
    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto :goto_2

    .line 617
    .restart local v3    # "bitmapNum":I
    .restart local p1    # "x":I
    .restart local p2    # "y":I
    .restart local p3    # "cellW":I
    .restart local p4    # "cellH":I
    :cond_1
    :try_start_3
    iget-object v4, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v2, p0

    move v5, p1

    move v6, p2

    move v7, p3

    move v8, p4

    .end local p1    # "x":I
    .end local p2    # "y":I
    .end local p3    # "cellW":I
    .end local p4    # "cellH":I
    .local v5, "x":I
    .local v6, "y":I
    .local v7, "cellW":I
    .local v8, "cellH":I
    .restart local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :try_start_4
    invoke-static/range {v2 .. v8}, Lcom/termux/terminal/TerminalBitmap;->build(Lcom/termux/terminal/TerminalBuffer;ILcom/termux/terminal/TerminalSixel;IIII)Lcom/termux/terminal/TerminalBitmap;

    move-result-object p1

    .line 618
    .local p1, "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    const/4 p2, 0x0

    iput-object p2, v2, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    .line 619
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/termux/terminal/TerminalBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    if-nez p2, :cond_2

    goto :goto_0

    .line 622
    :cond_2
    iget-object p2, v2, Lcom/termux/terminal/TerminalBuffer;->mTerminalBitmaps:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    const/16 p2, 0x7530

    invoke-virtual {p0, p2}, Lcom/termux/terminal/TerminalBuffer;->doTerminalBitmapsGC(I)V

    .line 625
    iget p2, p1, Lcom/termux/terminal/TerminalBitmap;->mScrollLines:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    monitor-exit p0

    return p2

    .line 620
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_3
    :goto_0
    monitor-exit p0

    return v1

    .line 608
    .end local v3    # "bitmapNum":I
    .end local v5    # "x":I
    .end local v6    # "y":I
    .end local v7    # "cellW":I
    .end local v8    # "cellH":I
    .end local p1    # "terminalBitmap":Lcom/termux/terminal/TerminalBitmap;
    :catchall_1
    move-exception v0

    move-object v2, p0

    :goto_1
    move-object p1, v0

    :goto_2
    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p1

    :catchall_2
    move-exception v0

    goto :goto_1
.end method

.method public declared-synchronized sixelIgnore()V
    .locals 3

    monitor-enter p0

    .line 639
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mClient:Lcom/termux/terminal/TerminalSessionClient;

    const-string v1, "TerminalBuffer"

    const-string v2, "Ignoring sixel rendering"

    invoke-static {v0, v1, v2}, Lcom/termux/terminal/Logger;->logError(Lcom/termux/terminal/TerminalSessionClient;Ljava/lang/String;Ljava/lang/String;)V

    .line 640
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 641
    monitor-exit p0

    return-void

    .line 638
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized sixelReadData(II)Z
    .locals 1
    .param p1, "codePoint"    # I
    .param p2, "repeat"    # I

    monitor-enter p0

    .line 646
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    if-eqz v0, :cond_0

    .line 647
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    invoke-virtual {v0, p1, p2}, Lcom/termux/terminal/TerminalSixel;->readData(II)Z

    move-result v0

    if-nez v0, :cond_0

    .line 648
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->sixelIgnore()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 649
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 652
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 645
    .end local p1    # "codePoint":I
    .end local p2    # "repeat":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized sixelResize(II)Z
    .locals 1
    .param p1, "sixelWidth"    # I
    .param p2, "sixelHeight"    # I

    monitor-enter p0

    .line 658
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    if-eqz v0, :cond_0

    .line 659
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    invoke-virtual {v0, p1, p2}, Lcom/termux/terminal/TerminalSixel;->resize(II)Z

    move-result v0

    if-nez v0, :cond_0

    .line 660
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->sixelIgnore()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 661
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 664
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 657
    .end local p1    # "sixelWidth":I
    .end local p2    # "sixelHeight":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized sixelSetColor(I)V
    .locals 1
    .param p1, "color"    # I

    monitor-enter p0

    .line 668
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    if-eqz v0, :cond_0

    .line 669
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    invoke-virtual {v0, p1}, Lcom/termux/terminal/TerminalSixel;->setColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 670
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    monitor-exit p0

    return-void

    .line 667
    .end local p1    # "color":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized sixelSetRGBColor(IIII)V
    .locals 1
    .param p1, "color"    # I
    .param p2, "r"    # I
    .param p3, "g"    # I
    .param p4, "b"    # I

    monitor-enter p0

    .line 673
    :try_start_0
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    if-eqz v0, :cond_0

    .line 674
    iget-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/termux/terminal/TerminalSixel;->setRGBColor(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 675
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    :cond_0
    monitor-exit p0

    return-void

    .line 672
    .end local p1    # "color":I
    .end local p2    # "r":I
    .end local p3    # "g":I
    .end local p4    # "b":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized sixelStart(II)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I

    monitor-enter p0

    .line 605
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalBuffer;->getClient()Lcom/termux/terminal/TerminalSessionClient;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/termux/terminal/TerminalSixel;->build(Lcom/termux/terminal/TerminalSessionClient;II)Lcom/termux/terminal/TerminalSixel;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/terminal/TerminalBuffer;->mTerminalSixel:Lcom/termux/terminal/TerminalSixel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 606
    monitor-exit p0

    return-void

    .line 604
    .end local p0    # "this":Lcom/termux/terminal/TerminalBuffer;
    .end local p1    # "width":I
    .end local p2    # "height":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
