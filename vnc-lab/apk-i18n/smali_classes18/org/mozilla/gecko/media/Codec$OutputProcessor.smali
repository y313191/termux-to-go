.class Lorg/mozilla/gecko/media/Codec$OutputProcessor;
.super Ljava/lang/Object;
.source "Codec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/Codec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OutputProcessor"
.end annotation


# instance fields
.field private mMaxObservedOutputSize:I

.field private final mRenderToSurface:Z

.field private mSentOutputs:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/mozilla/gecko/media/Codec$Output;",
            ">;"
        }
    .end annotation
.end field

.field private mStopped:Z

.field final synthetic this$0:Lorg/mozilla/gecko/media/Codec;


# direct methods
.method static bridge synthetic -$$Nest$monBuffer(Lorg/mozilla/gecko/media/Codec$OutputProcessor;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->onBuffer(ILandroid/media/MediaCodec$BufferInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monFormatChanged(Lorg/mozilla/gecko/media/Codec$OutputProcessor;Landroid/media/MediaFormat;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->onFormatChanged(Landroid/media/MediaFormat;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRelease(Lorg/mozilla/gecko/media/Codec$OutputProcessor;Lorg/mozilla/gecko/media/Sample;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->onRelease(Lorg/mozilla/gecko/media/Sample;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->start()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->stop()V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/media/Codec;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    .line 257
    iput-boolean p2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mRenderToSurface:Z

    .line 258
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/Codec;ZLorg/mozilla/gecko/media/Codec$OutputProcessor-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;-><init>(Lorg/mozilla/gecko/media/Codec;Z)V

    return-void
.end method

.method private isValidBuffer(I)Z
    .locals 2

    .line 283
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mRenderToSurface:Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0

    .line 284
    :catch_0
    move-exception p1

    .line 288
    return v0
.end method

.method private obtainOutputSample(ILandroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;
    .locals 3

    .line 296
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mRenderToSurface:Z

    if-nez v0, :cond_0

    iget v0, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    iget v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mMaxObservedOutputSize:I

    if-le v0, v1, :cond_0

    .line 297
    iget v0, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    iput v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mMaxObservedOutputSize:I

    .line 298
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mMaxObservedOutputSize:I

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/SamplePool;->setOutputBufferSize(I)V

    .line 301
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/gecko/media/SamplePool;->obtainOutput(Landroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 303
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mRenderToSurface:Z

    if-eqz v1, :cond_1

    .line 304
    return-object v0

    .line 307
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 308
    iget v1, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v1, :cond_2

    .line 310
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v1

    iget v2, v0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    .line 311
    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/media/SamplePool;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object v1

    iget v2, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget p2, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 312
    invoke-virtual {v1, p1, v2, p2}, Lorg/mozilla/gecko/media/SampleBuffer;->readFromByteBuffer(Ljava/nio/ByteBuffer;II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 315
    goto :goto_0

    .line 313
    :catch_0
    move-exception p1

    .line 314
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Fail to read output buffer:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GeckoRemoteCodec"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    :cond_2
    :goto_0
    return-object v0
.end method

.method private declared-synchronized onBuffer(ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 3

    monitor-enter p0

    .line 261
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->isValidBuffer(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    goto :goto_1

    .line 266
    :cond_0
    :try_start_1
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->obtainOutputSample(ILandroid/media/MediaCodec$BufferInfo;)Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 267
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    new-instance v2, Lorg/mozilla/gecko/media/Codec$Output;

    invoke-direct {v2, v0, p1}, Lorg/mozilla/gecko/media/Codec$Output;-><init>(Lorg/mozilla/gecko/media/Sample;I)V

    invoke-interface {v1, v2}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 268
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSession(Lorg/mozilla/gecko/media/Codec;)J

    move-result-wide v1

    iput-wide v1, v0, Lorg/mozilla/gecko/media/Sample;->session:J

    .line 269
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;

    move-result-object v1

    invoke-interface {v1, v0}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onOutput(Lorg/mozilla/gecko/media/Sample;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 273
    goto :goto_0

    .line 270
    :catch_0
    move-exception v0

    .line 271
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 272
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lorg/mozilla/gecko/media/AsyncCodec;->releaseOutputBuffer(IZ)V

    .line 275
    :goto_0
    iget p1, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 279
    monitor-exit p0

    return-void

    .line 262
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 260
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onFormatChanged(Landroid/media/MediaFormat;)V
    .locals 2

    monitor-enter p0

    .line 334
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 335
    monitor-exit p0

    return-void

    .line 338
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/media/FormatParam;

    invoke-direct {v1, p1}, Lorg/mozilla/gecko/media/FormatParam;-><init>(Landroid/media/MediaFormat;)V

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onOutputFormatChanged(Lorg/mozilla/gecko/media/FormatParam;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 342
    goto :goto_0

    .line 339
    :catch_0
    move-exception p1

    .line 341
    :try_start_2
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 343
    :goto_0
    monitor-exit p0

    return-void

    .line 333
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized onRelease(Lorg/mozilla/gecko/media/Sample;Z)V
    .locals 3

    monitor-enter p0

    .line 322
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/Codec$Output;

    .line 323
    if-eqz v0, :cond_0

    .line 324
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v1}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    iget v2, v0, Lorg/mozilla/gecko/media/Codec$Output;->index:I

    invoke-interface {v1, v2, p2}, Lorg/mozilla/gecko/media/AsyncCodec;->releaseOutputBuffer(IZ)V

    .line 325
    iget-object p2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {p2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object p2

    iget-object v0, v0, Lorg/mozilla/gecko/media/Codec$Output;->sample:Lorg/mozilla/gecko/media/Sample;

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/media/SamplePool;->recycleOutput(Lorg/mozilla/gecko/media/Sample;)V

    .line 330
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 331
    monitor-exit p0

    return-void

    .line 321
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized reset()V
    .locals 5

    monitor-enter p0

    .line 346
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/Codec$Output;

    .line 347
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v2

    iget v3, v1, Lorg/mozilla/gecko/media/Codec$Output;->index:I

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Lorg/mozilla/gecko/media/AsyncCodec;->releaseOutputBuffer(IZ)V

    .line 348
    iget-object v2, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->this$0:Lorg/mozilla/gecko/media/Codec;

    invoke-static {v2}, Lorg/mozilla/gecko/media/Codec;->-$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;

    move-result-object v2

    iget-object v1, v1, Lorg/mozilla/gecko/media/Codec$Output;->sample:Lorg/mozilla/gecko/media/Sample;

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/media/SamplePool;->recycleOutput(Lorg/mozilla/gecko/media/Sample;)V

    .line 349
    goto :goto_0

    .line 350
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mSentOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 351
    monitor-exit p0

    return-void

    .line 345
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized start()V
    .locals 1

    monitor-enter p0

    .line 354
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 355
    monitor-exit p0

    return-void

    .line 357
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 358
    monitor-exit p0

    return-void

    .line 353
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 361
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 362
    monitor-exit p0

    return-void

    .line 364
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->mStopped:Z

    .line 365
    invoke-direct {p0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->reset()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 366
    monitor-exit p0

    return-void

    .line 360
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
