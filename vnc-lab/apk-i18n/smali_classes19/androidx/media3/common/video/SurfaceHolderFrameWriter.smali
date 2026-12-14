.class public final Landroidx/media3/common/video/SurfaceHolderFrameWriter;
.super Ljava/lang/Object;
.source "SurfaceHolderFrameWriter.java"

# interfaces
.implements Landroidx/media3/common/video/FrameWriter;
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;,
        Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    }
.end annotation


# static fields
.field private static final CAPACITY:I = 0x2


# instance fields
.field private currentFormat:Landroidx/media3/common/Format;

.field private currentUsageFlags:J

.field private final hardwareBufferNativeHelpers:Landroidx/media3/common/video/HardwareBufferNativeHelpers;

.field private final hardwareBufferPool:Landroidx/media3/common/video/HardwareBufferPool;

.field private imageWriter:Landroid/media/ImageWriter;

.field private isSurfaceChangeRequested:Z

.field private lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

.field private final listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

.field private final listenerExecutor:Ljava/util/concurrent/Executor;

.field private final lock:Ljava/lang/Object;

.field private surface:Landroid/view/Surface;

.field private surfaceHolder:Landroid/view/SurfaceHolder;

.field private final surfaceHolderExecutor:Ljava/util/concurrent/Executor;

.field private wakeupListener:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>(Landroid/view/SurfaceHolder;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/HardwareBufferNativeHelpers;)V
    .locals 2
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;
    .param p2, "surfaceHolderExecutor"    # Ljava/util/concurrent/Executor;
    .param p3, "listener"    # Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;
    .param p4, "listenerExecutor"    # Ljava/util/concurrent/Executor;
    .param p5, "hardwareBufferNativeHelpers"    # Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_1

    .line 181
    if-eqz p5, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 183
    :cond_1
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    .line 184
    iput-object p1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    .line 185
    iput-object p2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolderExecutor:Ljava/util/concurrent/Executor;

    .line 186
    iput-object p3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

    .line 187
    iput-object p4, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listenerExecutor:Ljava/util/concurrent/Executor;

    .line 188
    iput-object p5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferNativeHelpers:Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    .line 189
    new-instance v0, Landroidx/media3/common/video/HardwareBufferPool;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroidx/media3/common/video/HardwareBufferPool;-><init>(I)V

    iput-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferPool:Landroidx/media3/common/video/HardwareBufferPool;

    .line 190
    if-eqz p1, :cond_2

    .line 191
    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 193
    :cond_2
    return-void
.end method

.method private static colorRangeToDataSpaceRange(I)I
    .locals 1
    .param p0, "colorRange"    # I

    .line 623
    packed-switch p0, :pswitch_data_0

    .line 630
    const/4 v0, 0x0

    return v0

    .line 627
    :pswitch_0
    const/high16 v0, 0x10000000

    return v0

    .line 625
    :pswitch_1
    const/high16 v0, 0x8000000

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static colorSpaceToDataSpaceStandard(I)I
    .locals 1
    .param p0, "colorSpace"    # I

    .line 587
    sparse-switch p0, :sswitch_data_0

    .line 596
    const/4 v0, 0x0

    return v0

    .line 593
    :sswitch_0
    const/high16 v0, 0x60000

    return v0

    .line 591
    :sswitch_1
    const/high16 v0, 0x20000

    return v0

    .line 589
    :sswitch_2
    const/high16 v0, 0x10000

    return v0

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x6 -> :sswitch_0
    .end sparse-switch
.end method

.method private static colorTransferToDataSpaceTransfer(I)I
    .locals 1
    .param p0, "colorTransfer"    # I

    .line 602
    packed-switch p0, :pswitch_data_0

    .line 617
    :pswitch_0
    const/4 v0, 0x0

    return v0

    .line 612
    :pswitch_1
    const/high16 v0, 0x1000000

    return v0

    .line 606
    :pswitch_2
    const/high16 v0, 0x2000000

    return v0

    .line 604
    :pswitch_3
    const/high16 v0, 0x1c00000

    return v0

    .line 608
    :pswitch_4
    const/high16 v0, 0xc00000

    return v0

    .line 610
    :pswitch_5
    const/high16 v0, 0x800000

    return v0

    .line 614
    :pswitch_6
    const/high16 v0, 0x400000

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static create(Landroid/view/SurfaceHolder;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;Ljava/util/concurrent/Executor;)Landroidx/media3/common/video/SurfaceHolderFrameWriter;
    .locals 7
    .param p0, "surfaceHolder"    # Landroid/view/SurfaceHolder;
    .param p1, "surfaceHolderExecutor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;
    .param p3, "listenerExecutor"    # Ljava/util/concurrent/Executor;

    .line 137
    new-instance v6, Landroidx/media3/common/video/SurfaceHolderFrameWriter;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;-><init>(Landroid/view/SurfaceHolder;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/HardwareBufferNativeHelpers;)V

    return-object v6
.end method

.method public static create(Landroid/view/SurfaceHolder;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/HardwareBufferNativeHelpers;)Landroidx/media3/common/video/SurfaceHolderFrameWriter;
    .locals 7
    .param p0, "surfaceHolder"    # Landroid/view/SurfaceHolder;
    .param p1, "surfaceHolderExecutor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;
    .param p3, "listenerExecutor"    # Ljava/util/concurrent/Executor;
    .param p4, "hardwareBufferNativeHelpers"    # Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    .line 166
    new-instance v6, Landroidx/media3/common/video/SurfaceHolderFrameWriter;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;-><init>(Landroid/view/SurfaceHolder;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/HardwareBufferNativeHelpers;)V

    return-object v6
.end method

.method private dequeueInternalImage(Z)Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    .locals 3
    .param p1, "needsCopy"    # Z

    .line 564
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ImageWriter;

    invoke-virtual {v0}, Landroid/media/ImageWriter;->dequeueInputImage()Landroid/media/Image;

    move-result-object v0

    .line 565
    .local v0, "image":Landroid/media/Image;
    new-instance v1, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;

    iget-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/ImageWriter;

    invoke-direct {v1, v0, v2, p1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;-><init>(Landroid/media/Image;Landroid/media/ImageWriter;Z)V

    return-object v1
.end method

.method private static getBitmapConfig(I)Landroid/graphics/Bitmap$Config;
    .locals 2
    .param p0, "imageFormat"    # I

    .line 635
    const/4 v0, 0x1

    const/16 v1, 0x2b

    if-eq p0, v1, :cond_1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 636
    if-ne p0, v1, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_2

    .line 637
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGBA_1010102:Landroid/graphics/Bitmap$Config;

    goto :goto_1

    .line 638
    :cond_2
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 636
    :goto_1
    return-object v0
.end method

.method static synthetic lambda$configure$2(Landroid/view/SurfaceHolder;)V
    .locals 1
    .param p0, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .line 264
    const/4 v0, 0x1

    invoke-interface {p0, v0, v0}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    return-void
.end method

.method static synthetic lambda$dequeueInputFrame$3(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "wakeupExecutor"    # Ljava/util/concurrent/Executor;
    .param p1, "wakeupListener"    # Ljava/lang/Runnable;

    .line 305
    invoke-interface {p0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$dequeueInputFrame$5(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "wakeupExecutor"    # Ljava/util/concurrent/Executor;
    .param p1, "wakeupListener"    # Ljava/lang/Runnable;

    .line 324
    invoke-interface {p0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$getInfo$1(Landroidx/media3/common/Format;J)Z
    .locals 2
    .param p0, "format"    # Landroidx/media3/common/Format;
    .param p1, "usageFlags"    # J

    .line 230
    iget-object v0, p0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    .line 231
    invoke-static {v0}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    :cond_0
    iget v0, p0, Landroidx/media3/common/Format;->width:I

    if-lez v0, :cond_1

    iget v0, p0, Landroidx/media3/common/Format;->height:I

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 230
    :goto_0
    return v0
.end method

.method static synthetic lambda$setSurfaceHolder$0(Landroid/view/SurfaceHolder;)V
    .locals 1
    .param p0, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .line 221
    const/4 v0, 0x1

    invoke-interface {p0, v0, v0}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    return-void
.end method

.method private maybeRestoreBackupFrame()V
    .locals 6

    .line 530
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 531
    .local v0, "imageWriter":Landroid/media/ImageWriter;
    if-nez v0, :cond_0

    .line 532
    return-void

    .line 534
    :cond_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 535
    .local v1, "lastQueuedHardwareBuffer":Landroid/hardware/HardwareBuffer;
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 538
    :cond_1
    invoke-virtual {v0}, Landroid/media/ImageWriter;->dequeueInputImage()Landroid/media/Image;

    move-result-object v2

    .line 539
    .local v2, "image":Landroid/media/Image;
    invoke-virtual {v2}, Landroid/media/Image;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->getWidth()I

    move-result v4

    if-ne v3, v4, :cond_5

    .line 540
    invoke-virtual {v2}, Landroid/media/Image;->getHeight()I

    move-result v3

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->getHeight()I

    move-result v4

    if-ne v3, v4, :cond_5

    .line 541
    invoke-virtual {v2}, Landroid/media/Image;->getFormat()I

    move-result v3

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->getFormat()I

    move-result v4

    if-eq v3, v4, :cond_2

    goto :goto_1

    .line 545
    :cond_2
    iget-object v3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferNativeHelpers:Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    if-eqz v3, :cond_3

    .line 546
    iget-object v3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferNativeHelpers:Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    .line 548
    invoke-virtual {v2}, Landroid/media/Image;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v4

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/HardwareBuffer;

    .line 547
    invoke-interface {v3, v1, v4}, Landroidx/media3/common/video/HardwareBufferNativeHelpers;->nativeCopyHardwareBufferToHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/hardware/HardwareBuffer;)Z

    move-result v3

    .line 546
    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    goto :goto_0

    .line 549
    :cond_3
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_4

    .line 550
    nop

    .line 551
    const/4 v3, 0x0

    invoke-static {v1, v3}, Landroid/graphics/Bitmap;->wrapHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    .line 552
    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->getFormat()I

    move-result v4

    invoke-static {v4}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->getBitmapConfig(I)Landroid/graphics/Bitmap$Config;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 553
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v3, :cond_4

    .line 554
    invoke-virtual {v2}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 555
    .local v4, "planeBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 556
    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 559
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "planeBuffer":Ljava/nio/ByteBuffer;
    :cond_4
    :goto_0
    invoke-virtual {v0, v2}, Landroid/media/ImageWriter;->queueInputImage(Landroid/media/Image;)V

    .line 560
    return-void

    .line 542
    :cond_5
    :goto_1
    invoke-virtual {v2}, Landroid/media/Image;->close()V

    .line 543
    return-void

    .line 536
    .end local v2    # "image":Landroid/media/Image;
    :cond_6
    :goto_2
    return-void
.end method

.method private releaseFrameResources(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)V
    .locals 1
    .param p1, "frame"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    .line 417
    invoke-virtual {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/HardwareBuffer;->close()V

    .line 418
    invoke-virtual {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getInternalImage()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;

    iget-object v0, v0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->image:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 419
    return-void
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 428
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 429
    :try_start_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 430
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->close()V

    .line 431
    iput-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 433
    :cond_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    if-eqz v1, :cond_1

    .line 434
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    invoke-virtual {v1}, Landroid/media/ImageWriter;->close()V

    .line 435
    iput-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 437
    :cond_1
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    if-eqz v1, :cond_2

    .line 438
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v1, p0}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 439
    iput-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    .line 441
    :cond_2
    monitor-exit v0

    .line 442
    return-void

    .line 441
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public configure(Landroidx/media3/common/Format;J)V
    .locals 5
    .param p1, "format"    # Landroidx/media3/common/Format;
    .param p2, "usage"    # J

    .line 238
    iget-object v0, p1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 239
    iget v0, p1, Landroidx/media3/common/Format;->width:I

    if-lez v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 240
    iget v0, p1, Landroidx/media3/common/Format;->height:I

    if-lez v0, :cond_2

    move v1, v2

    :cond_2
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 241
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 242
    :try_start_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentFormat:Landroidx/media3/common/Format;

    invoke-virtual {p1, v1}, Landroidx/media3/common/Format;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-wide v3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentUsageFlags:J

    cmp-long v1, p2, v3

    if-nez v1, :cond_3

    .line 243
    monitor-exit v0

    return-void

    .line 245
    :cond_3
    iput-object p1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentFormat:Landroidx/media3/common/Format;

    .line 246
    iput-wide p2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentUsageFlags:J

    .line 247
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    .line 248
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->close()V

    .line 249
    iput-object v3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 251
    :cond_4
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    if-eqz v1, :cond_5

    .line 252
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    invoke-virtual {v1}, Landroid/media/ImageWriter;->close()V

    .line 253
    iput-object v3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 255
    :cond_5
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    if-nez v1, :cond_6

    .line 256
    monitor-exit v0

    return-void

    .line 258
    :cond_6
    iput-boolean v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->isSurfaceChangeRequested:Z

    .line 262
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/SurfaceHolder;

    .line 263
    .local v1, "surfaceHolder":Landroid/view/SurfaceHolder;
    iget-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolderExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda1;-><init>(Landroid/view/SurfaceHolder;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 265
    .end local v1    # "surfaceHolder":Landroid/view/SurfaceHolder;
    monitor-exit v0

    .line 266
    return-void

    .line 265
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public dequeueInputFrame(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Landroidx/media3/common/video/AsyncFrame;
    .locals 10
    .param p1, "wakeupExecutor"    # Ljava/util/concurrent/Executor;
    .param p2, "wakeupListener"    # Ljava/lang/Runnable;

    .line 272
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 273
    :try_start_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentFormat:Landroidx/media3/common/Format;

    .line 274
    .local v1, "currentFormat":Landroidx/media3/common/Format;
    iget-wide v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentUsageFlags:J

    .line 275
    .local v2, "currentUsageFlags":J
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    move v6, v4

    goto :goto_0

    :cond_0
    move v6, v5

    :goto_0
    const-string v7, "configure() must be called before dequeueInputFrame()"

    invoke-static {v6, v7}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 277
    iget-object v6, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    const/4 v7, 0x0

    if-eqz v6, :cond_5

    iget-boolean v6, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->isSurfaceChangeRequested:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v6, :cond_5

    .line 283
    :try_start_1
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x21

    if-ge v6, v8, :cond_4

    const-wide/16 v8, 0x0

    cmp-long v6, v2, v8

    if-eqz v6, :cond_4

    const-wide/16 v8, 0x30

    cmp-long v6, v2, v8

    if-nez v6, :cond_1

    goto :goto_1

    .line 296
    :cond_1
    iget-object v6, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferNativeHelpers:Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    if-eqz v6, :cond_2

    move v5, v4

    :cond_2
    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 301
    iget-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferPool:Landroidx/media3/common/video/HardwareBufferPool;

    const-wide/16 v8, 0x3

    or-long/2addr v8, v2

    new-instance v6, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda3;

    invoke-direct {v6, p1, p2}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda3;-><init>(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    .line 302
    invoke-virtual {v5, v1, v8, v9, v6}, Landroidx/media3/common/video/HardwareBufferPool;->get(Landroidx/media3/common/Format;JLjava/lang/Runnable;)Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 308
    .local v5, "bufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    if-nez v5, :cond_3

    .line 309
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v7

    .line 311
    :cond_3
    :try_start_3
    invoke-direct {p0, v4}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->dequeueInternalImage(Z)Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;

    move-result-object v4

    .line 312
    .local v4, "internalImage":Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    new-instance v6, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    iget-object v8, v5, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    invoke-direct {v6, v8}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;-><init>(Landroid/hardware/HardwareBuffer;)V

    .line 314
    invoke-virtual {v6, v4}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->setInternalImage(Ljava/lang/Object;)Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    move-result-object v6

    .line 315
    invoke-virtual {v6, v1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    move-result-object v6

    .line 316
    invoke-virtual {v6}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->build()Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    move-result-object v6

    .line 317
    .local v6, "frame":Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    new-instance v8, Landroidx/media3/common/video/AsyncFrame;

    iget-object v9, v5, Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;->acquireFence:Landroidx/media3/common/video/SyncFenceWrapper;

    invoke-direct {v8, v6, v9}, Landroidx/media3/common/video/AsyncFrame;-><init>(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object v8

    .line 286
    .end local v4    # "internalImage":Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    .end local v5    # "bufferWithFence":Landroidx/media3/common/video/HardwareBufferPool$HardwareBufferWithFence;
    .end local v6    # "frame":Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    :cond_4
    :goto_1
    :try_start_5
    invoke-direct {p0, v5}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->dequeueInternalImage(Z)Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;

    move-result-object v4

    .line 287
    .restart local v4    # "internalImage":Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    iget-object v5, v4, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->image:Landroid/media/Image;

    invoke-virtual {v5}, Landroid/media/Image;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v5

    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/HardwareBuffer;

    .line 288
    .local v5, "hardwareBuffer":Landroid/hardware/HardwareBuffer;
    new-instance v6, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    invoke-direct {v6, v5}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;-><init>(Landroid/hardware/HardwareBuffer;)V

    .line 290
    invoke-virtual {v6, v4}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->setInternalImage(Ljava/lang/Object;)Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    move-result-object v6

    .line 291
    invoke-virtual {v6, v1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->setFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    move-result-object v6

    .line 292
    invoke-virtual {v6}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->build()Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    move-result-object v6

    .line 293
    .restart local v6    # "frame":Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    new-instance v8, Landroidx/media3/common/video/AsyncFrame;

    invoke-direct {v8, v6, v7}, Landroidx/media3/common/video/AsyncFrame;-><init>(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V
    :try_end_5
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    monitor-exit v0

    return-object v8

    .line 318
    .end local v4    # "internalImage":Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    .end local v5    # "hardwareBuffer":Landroid/hardware/HardwareBuffer;
    .end local v6    # "frame":Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    :catch_0
    move-exception v4

    .line 319
    .local v4, "e":Ljava/lang/IllegalStateException;
    iget-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v6, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0, v4}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter;Ljava/lang/IllegalStateException;)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 320
    monitor-exit v0

    return-object v7

    .line 324
    .end local v4    # "e":Ljava/lang/IllegalStateException;
    :cond_5
    new-instance v4, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda5;

    invoke-direct {v4, p1, p2}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda5;-><init>(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V

    iput-object v4, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->wakeupListener:Ljava/lang/Runnable;

    .line 325
    monitor-exit v0

    return-object v7

    .line 326
    .end local v1    # "currentFormat":Landroidx/media3/common/Format;
    .end local v2    # "currentUsageFlags":J
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v1
.end method

.method public getInfo()Landroidx/media3/common/video/FrameWriter$Info;
    .locals 1

    .line 229
    new-instance v0, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda10;-><init>()V

    return-object v0
.end method

.method synthetic lambda$dequeueInputFrame$4$androidx-media3-common-video-SurfaceHolderFrameWriter(Ljava/lang/IllegalStateException;)V
    .locals 2
    .param p1, "e"    # Ljava/lang/IllegalStateException;

    .line 319
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {v1, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v0, v1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method synthetic lambda$queueInputFrame$6$androidx-media3-common-video-SurfaceHolderFrameWriter(Ljava/io/IOException;)V
    .locals 2
    .param p1, "e"    # Ljava/io/IOException;

    .line 344
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {v1, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v0, v1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method synthetic lambda$queueInputFrame$7$androidx-media3-common-video-SurfaceHolderFrameWriter()V
    .locals 3

    .line 370
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    const-string v2, "Failed to copy HardwareBuffer via JNI."

    invoke-direct {v1, v2}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method synthetic lambda$queueInputFrame$8$androidx-media3-common-video-SurfaceHolderFrameWriter(Ljava/lang/IllegalStateException;)V
    .locals 2
    .param p1, "e"    # Ljava/lang/IllegalStateException;

    .line 402
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {v1, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v0, v1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;->onError(Landroidx/media3/common/VideoFrameProcessingException;)V

    return-void
.end method

.method synthetic lambda$queueInputFrame$9$androidx-media3-common-video-SurfaceHolderFrameWriter(Landroidx/media3/common/video/DefaultHardwareBufferFrame;J)V
    .locals 6
    .param p1, "hardwareBufferFrame"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    .param p2, "releaseTimeNs"    # J

    .line 410
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

    .line 411
    invoke-virtual {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getContentTimeUs()J

    move-result-wide v1

    .line 413
    invoke-virtual {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getFormat()Landroidx/media3/common/Format;

    move-result-object v5

    .line 410
    move-wide v3, p2

    invoke-interface/range {v0 .. v5}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;->onFrameAboutToBeRendered(JJLandroidx/media3/common/Format;)V

    return-void
.end method

.method public queueInputFrame(Landroidx/media3/common/video/Frame;Landroidx/media3/common/video/SyncFenceWrapper;)V
    .locals 11
    .param p1, "frame"    # Landroidx/media3/common/video/Frame;
    .param p2, "writeCompleteFence"    # Landroidx/media3/common/video/SyncFenceWrapper;

    .line 331
    instance-of v0, p1, Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 332
    move-object v0, p1

    check-cast v0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    .line 333
    .local v0, "hardwareBufferFrame":Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    nop

    .line 334
    invoke-virtual {v0}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getInternalImage()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;

    .line 335
    .local v1, "internalImage":Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    iget-object v2, v1, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->image:Landroid/media/Image;

    .line 336
    .local v2, "image":Landroid/media/Image;
    iget-object v3, v1, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->imageWriter:Landroid/media/ImageWriter;

    .line 339
    .local v3, "imageWriterFromFrame":Landroid/media/ImageWriter;
    iget-object v4, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    monitor-enter v4

    .line 340
    if-eqz p2, :cond_0

    :try_start_0
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v6, 0x21

    if-lt v5, v6, :cond_0

    .line 342
    :try_start_1
    invoke-virtual {p2}, Landroidx/media3/common/video/SyncFenceWrapper;->asSyncFence()Landroid/hardware/SyncFence;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/media/Image;->setFence(Landroid/hardware/SyncFence;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 348
    goto :goto_0

    .line 343
    :catch_0
    move-exception v5

    .line 344
    .local v5, "e":Ljava/io/IOException;
    :try_start_2
    iget-object v6, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v7, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda6;

    invoke-direct {v7, p0, v5}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter;Ljava/io/IOException;)V

    invoke-interface {v6, v7}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 345
    invoke-virtual {p2}, Landroidx/media3/common/video/SyncFenceWrapper;->close()V

    .line 346
    invoke-direct {p0, v0}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->releaseFrameResources(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)V

    .line 347
    monitor-exit v4

    return-void

    .line 351
    .end local v5    # "e":Ljava/io/IOException;
    :cond_0
    :goto_0
    iget-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    if-eq v5, v3, :cond_1

    .line 354
    invoke-direct {p0, v0}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->releaseFrameResources(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)V

    .line 355
    monitor-exit v4

    return-void

    .line 360
    :cond_1
    iget-boolean v5, v1, Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;->needsCopy:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_7

    .line 361
    iget-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferNativeHelpers:Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 363
    invoke-virtual {v2}, Landroid/media/Image;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v5

    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/HardwareBuffer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 364
    .local v5, "imageWriterHardwareBuffer":Landroid/hardware/HardwareBuffer;
    :try_start_3
    iget-object v7, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferNativeHelpers:Landroidx/media3/common/video/HardwareBufferNativeHelpers;

    .line 366
    invoke-virtual {v0}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v8

    .line 365
    invoke-interface {v7, v8, v5}, Landroidx/media3/common/video/HardwareBufferNativeHelpers;->nativeCopyHardwareBufferToHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/hardware/HardwareBuffer;)Z

    move-result v7

    .line 367
    .local v7, "copySuccess":Z
    if-nez v7, :cond_4

    .line 368
    iget-object v6, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v8, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda7;

    invoke-direct {v8, p0}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda7;-><init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter;)V

    invoke-interface {v6, v8}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 373
    invoke-direct {p0, v0}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->releaseFrameResources(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 378
    if-eqz v5, :cond_3

    :try_start_4
    invoke-virtual {v5}, Landroid/hardware/HardwareBuffer;->close()V

    :cond_3
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 374
    return-void

    .line 377
    :cond_4
    :try_start_5
    iget-object v8, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->hardwareBufferPool:Landroidx/media3/common/video/HardwareBufferPool;

    invoke-virtual {v0}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v9

    invoke-virtual {v8, v9, v6}, Landroidx/media3/common/video/HardwareBufferPool;->recycle(Landroid/hardware/HardwareBuffer;Landroidx/media3/common/video/SyncFenceWrapper;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 378
    .end local v7    # "copySuccess":Z
    if-eqz v5, :cond_5

    :try_start_6
    invoke-virtual {v5}, Landroid/hardware/HardwareBuffer;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 363
    .end local v5    # "imageWriterHardwareBuffer":Landroid/hardware/HardwareBuffer;
    :cond_5
    goto :goto_3

    .restart local v5    # "imageWriterHardwareBuffer":Landroid/hardware/HardwareBuffer;
    :catchall_0
    move-exception v6

    if-eqz v5, :cond_6

    :try_start_7
    invoke-virtual {v5}, Landroid/hardware/HardwareBuffer;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v7

    :try_start_8
    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "hardwareBufferFrame":Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    .end local v1    # "internalImage":Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    .end local v2    # "image":Landroid/media/Image;
    .end local v3    # "imageWriterFromFrame":Landroid/media/ImageWriter;
    .end local p1    # "frame":Landroidx/media3/common/video/Frame;
    .end local p2    # "writeCompleteFence":Landroidx/media3/common/video/SyncFenceWrapper;
    :cond_6
    :goto_2
    throw v6

    .line 382
    .end local v5    # "imageWriterHardwareBuffer":Landroid/hardware/HardwareBuffer;
    .restart local v0    # "hardwareBufferFrame":Landroidx/media3/common/video/DefaultHardwareBufferFrame;
    .restart local v1    # "internalImage":Landroidx/media3/common/video/SurfaceHolderFrameWriter$InternalImage;
    .restart local v2    # "image":Landroid/media/Image;
    .restart local v3    # "imageWriterFromFrame":Landroid/media/ImageWriter;
    .restart local p1    # "frame":Landroidx/media3/common/video/Frame;
    .restart local p2    # "writeCompleteFence":Landroidx/media3/common/video/SyncFenceWrapper;
    :cond_7
    invoke-virtual {v0}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v5

    invoke-virtual {v5}, Landroid/hardware/HardwareBuffer;->close()V

    .line 384
    :goto_3
    iget-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    if-eqz v5, :cond_8

    .line 385
    iget-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v5}, Landroid/hardware/HardwareBuffer;->close()V

    .line 386
    iput-object v6, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 388
    :cond_8
    invoke-virtual {v2}, Landroid/media/Image;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v5

    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/HardwareBuffer;

    iput-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 390
    invoke-virtual {v0}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->getMetadata()Lcom/google/common/collect/ImmutableMap;

    move-result-object v5

    const-string v6, "KEY_DISPLAY_TIME_NS"

    invoke-virtual {v5, v6}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 391
    .local v5, "value":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_9

    .line 392
    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .line 393
    .local v6, "releaseTimeNs":J
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v8, v6, v8

    if-eqz v8, :cond_a

    .line 394
    invoke-virtual {v2, v6, v7}, Landroid/media/Image;->setTimestamp(J)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_4

    .line 397
    .end local v6    # "releaseTimeNs":J
    :cond_9
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    .line 400
    .restart local v6    # "releaseTimeNs":J
    :cond_a
    :goto_4
    :try_start_9
    invoke-virtual {v3, v2}, Landroid/media/ImageWriter;->queueInputImage(Landroid/media/Image;)V
    :try_end_9
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 405
    goto :goto_5

    .line 401
    :catch_1
    move-exception v8

    .line 402
    .local v8, "e":Ljava/lang/IllegalStateException;
    :try_start_a
    iget-object v9, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v10, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda8;

    invoke-direct {v10, p0, v8}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda8;-><init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter;Ljava/lang/IllegalStateException;)V

    invoke-interface {v9, v10}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 404
    invoke-virtual {v2}, Landroid/media/Image;->close()V

    .line 406
    .end local v5    # "value":Ljava/lang/Object;
    .end local v8    # "e":Ljava/lang/IllegalStateException;
    :goto_5
    monitor-exit v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 408
    iget-object v4, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listenerExecutor:Ljava/util/concurrent/Executor;

    new-instance v5, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;

    invoke-direct {v5, p0, v0, v6, v7}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda9;-><init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter;Landroidx/media3/common/video/DefaultHardwareBufferFrame;J)V

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 414
    return-void

    .line 406
    .end local v6    # "releaseTimeNs":J
    :catchall_2
    move-exception v5

    :try_start_b
    monitor-exit v4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    throw v5
.end method

.method public setSurfaceHolder(Landroid/view/SurfaceHolder;)V
    .locals 4
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;

    .line 201
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 202
    :try_start_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    if-eqz v1, :cond_0

    .line 203
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v1, p0}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 205
    :cond_0
    iput-object p1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    .line 206
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 207
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    invoke-virtual {v1}, Landroid/hardware/HardwareBuffer;->close()V

    .line 208
    iput-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lastQueuedHardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 210
    :cond_1
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    if-eqz v1, :cond_2

    .line 211
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    invoke-virtual {v1}, Landroid/media/ImageWriter;->close()V

    .line 212
    iput-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 214
    :cond_2
    if-eqz p1, :cond_3

    .line 215
    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 217
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentFormat:Landroidx/media3/common/Format;

    .line 218
    .local v1, "currentFormat":Landroidx/media3/common/Format;
    if-eqz v1, :cond_3

    .line 219
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->isSurfaceChangeRequested:Z

    .line 220
    iget-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolderExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda0;

    invoke-direct {v3, p1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda0;-><init>(Landroid/view/SurfaceHolder;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 224
    .end local v1    # "currentFormat":Landroidx/media3/common/Format;
    :cond_3
    monitor-exit v0

    .line 225
    return-void

    .line 224
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public signalEndOfStream()V
    .locals 3

    .line 423
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listenerExecutor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->listener:Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Landroidx/media3/common/video/SurfaceHolderFrameWriter$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/common/video/SurfaceHolderFrameWriter$Listener;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 424
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 11
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .line 449
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 450
    :try_start_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surfaceHolder:Landroid/view/SurfaceHolder;

    if-eq p1, v1, :cond_0

    .line 451
    monitor-exit v0

    return-void

    .line 453
    :cond_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentFormat:Landroidx/media3/common/Format;

    .line 454
    .local v1, "currentFormat":Landroidx/media3/common/Format;
    if-nez v1, :cond_1

    .line 455
    monitor-exit v0

    return-void

    .line 457
    :cond_1
    iget v2, v1, Landroidx/media3/common/Format;->pixelFormat:I

    .line 458
    .local v2, "expectedPixelFormat":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    .line 460
    iget-object v3, v1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-static {v3}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 461
    const/16 v3, 0x2b

    goto :goto_0

    .line 462
    :cond_2
    const/4 v3, 0x1

    :goto_0
    move v2, v3

    .line 464
    :cond_3
    iget v3, v1, Landroidx/media3/common/Format;->width:I

    const/4 v4, 0x0

    if-ne p3, v3, :cond_9

    iget v3, v1, Landroidx/media3/common/Format;->height:I

    if-ne p4, v3, :cond_9

    if-eq p2, v2, :cond_4

    goto/16 :goto_2

    .line 472
    :cond_4
    iget-object v3, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 473
    .local v3, "currentImageWriter":Landroid/media/ImageWriter;
    if-eqz v3, :cond_6

    .line 474
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v5

    iget-object v6, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surface:Landroid/view/Surface;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 475
    monitor-exit v0

    return-void

    .line 477
    :cond_5
    invoke-virtual {v3}, Landroid/media/ImageWriter;->close()V

    .line 480
    :cond_6
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    const/4 v7, 0x2

    if-lt v5, v6, :cond_7

    .line 482
    iget-wide v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->currentUsageFlags:J

    const-wide/16 v8, 0x3

    or-long/2addr v5, v8

    const-wide/16 v8, 0x30

    or-long/2addr v5, v8

    .line 486
    .local v5, "usage":J
    new-instance v8, Landroid/media/ImageWriter$Builder;

    .line 487
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/media/ImageWriter$Builder;-><init>(Landroid/view/Surface;)V

    .line 488
    invoke-virtual {v8, v7}, Landroid/media/ImageWriter$Builder;->setMaxImages(I)Landroid/media/ImageWriter$Builder;

    move-result-object v7

    .line 489
    invoke-virtual {v7, v5, v6}, Landroid/media/ImageWriter$Builder;->setUsage(J)Landroid/media/ImageWriter$Builder;

    move-result-object v7

    .line 490
    invoke-virtual {v7, v2}, Landroid/media/ImageWriter$Builder;->setHardwareBufferFormat(I)Landroid/media/ImageWriter$Builder;

    move-result-object v7

    iget-object v8, v1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    .line 494
    invoke-static {v8}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/media3/common/ColorInfo;

    iget v8, v8, Landroidx/media3/common/ColorInfo;->colorSpace:I

    .line 493
    invoke-static {v8}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->colorSpaceToDataSpaceStandard(I)I

    move-result v8

    iget-object v9, v1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    iget v9, v9, Landroidx/media3/common/ColorInfo;->colorTransfer:I

    .line 495
    invoke-static {v9}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->colorTransferToDataSpaceTransfer(I)I

    move-result v9

    iget-object v10, v1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    iget v10, v10, Landroidx/media3/common/ColorInfo;->colorRange:I

    .line 496
    invoke-static {v10}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->colorRangeToDataSpaceRange(I)I

    move-result v10

    .line 492
    invoke-static {v8, v9, v10}, Landroid/hardware/DataSpace;->pack(III)I

    move-result v8

    .line 491
    invoke-virtual {v7, v8}, Landroid/media/ImageWriter$Builder;->setDataSpace(I)Landroid/media/ImageWriter$Builder;

    move-result-object v7

    .line 497
    invoke-virtual {v7}, Landroid/media/ImageWriter$Builder;->build()Landroid/media/ImageWriter;

    move-result-object v7

    iput-object v7, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 498
    .end local v5    # "usage":J
    goto :goto_1

    .line 499
    :cond_7
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v5

    invoke-static {v5, v7}, Landroid/media/ImageWriter;->newInstance(Landroid/view/Surface;I)Landroid/media/ImageWriter;

    move-result-object v5

    iput-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 501
    :goto_1
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v5

    iput-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surface:Landroid/view/Surface;

    .line 502
    const/4 v5, 0x0

    iput-boolean v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->isSurfaceChangeRequested:Z

    .line 503
    invoke-direct {p0}, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->maybeRestoreBackupFrame()V

    .line 504
    iget-object v5, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->wakeupListener:Ljava/lang/Runnable;

    .line 505
    .local v5, "wakeupListener":Ljava/lang/Runnable;
    iput-object v4, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->wakeupListener:Ljava/lang/Runnable;

    .line 506
    if-eqz v5, :cond_8

    .line 507
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    .line 509
    .end local v1    # "currentFormat":Landroidx/media3/common/Format;
    .end local v2    # "expectedPixelFormat":I
    .end local v3    # "currentImageWriter":Landroid/media/ImageWriter;
    .end local v5    # "wakeupListener":Ljava/lang/Runnable;
    :cond_8
    monitor-exit v0

    .line 510
    return-void

    .line 467
    .restart local v1    # "currentFormat":Landroidx/media3/common/Format;
    .restart local v2    # "expectedPixelFormat":I
    :cond_9
    :goto_2
    iput-object v4, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->surface:Landroid/view/Surface;

    .line 468
    iget v3, v1, Landroidx/media3/common/Format;->width:I

    iget v4, v1, Landroidx/media3/common/Format;->height:I

    invoke-interface {p1, v3, v4}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    .line 469
    invoke-interface {p1, v2}, Landroid/view/SurfaceHolder;->setFormat(I)V

    .line 470
    monitor-exit v0

    return-void

    .line 509
    .end local v1    # "currentFormat":Landroidx/media3/common/Format;
    .end local v2    # "expectedPixelFormat":I
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 445
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 514
    iget-object v0, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 515
    :try_start_0
    iget-object v1, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 516
    .local v1, "imageWriter":Landroid/media/ImageWriter;
    if-eqz v1, :cond_0

    .line 517
    invoke-virtual {v1}, Landroid/media/ImageWriter;->close()V

    .line 518
    const/4 v2, 0x0

    iput-object v2, p0, Landroidx/media3/common/video/SurfaceHolderFrameWriter;->imageWriter:Landroid/media/ImageWriter;

    .line 520
    .end local v1    # "imageWriter":Landroid/media/ImageWriter;
    :cond_0
    monitor-exit v0

    .line 521
    return-void

    .line 520
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
