.class public final Lorg/mozilla/gecko/media/CodecProxy;
.super Ljava/lang/Object;
.source "CodecProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/CodecProxy$Callbacks;,
        Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;,
        Lorg/mozilla/gecko/media/CodecProxy$NativeCallbacks;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final INVALID_SESSION:J = -0x1L
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRemoteCodecProxy"


# instance fields
.field private mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

.field private mFlushed:Z

.field private mFormat:Lorg/mozilla/gecko/media/FormatParam;

.field private mInputBuffers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/gecko/media/SampleBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mIsEncoder:Z

.field private mOutputBuffers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/gecko/media/SampleBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

.field private mRemote:Lorg/mozilla/gecko/media/ICodec;

.field private mRemoteDrmStubId:Ljava/lang/String;

.field private mSession:J

.field private mSurfaceOutputs:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/mozilla/gecko/media/Sample;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmOutputSurface(Lorg/mozilla/gecko/media/CodecProxy;)Lorg/mozilla/gecko/gfx/GeckoSurface;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurfaceOutputs(Lorg/mozilla/gecko/media/CodecProxy;)Ljava/util/Queue;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetOutputBuffer(Lorg/mozilla/gecko/media/CodecProxy;I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)V
    .locals 1

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z

    .line 39
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    .line 40
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    .line 175
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mIsEncoder:Z

    .line 176
    new-instance p1, Lorg/mozilla/gecko/media/FormatParam;

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/media/FormatParam;-><init>(Landroid/media/MediaFormat;)V

    iput-object p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    .line 177
    iput-object p3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 178
    iput-object p5, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemoteDrmStubId:Ljava/lang/String;

    .line 179
    new-instance p1, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-direct {p1, p0, p4}, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;-><init>(Lorg/mozilla/gecko/media/CodecProxy;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;)V

    iput-object p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    .line 180
    return-void
.end method

.method public static create(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 156
    invoke-static {}, Lorg/mozilla/gecko/media/RemoteManager;->getInstance()Lorg/mozilla/gecko/media/RemoteManager;

    move-result-object v0

    .line 157
    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/gecko/media/RemoteManager;->createCodec(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;

    move-result-object p0

    .line 156
    return-object p0
.end method

.method public static createCodecProxy(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;
    .locals 7

    .line 166
    new-instance v6, Lorg/mozilla/gecko/media/CodecProxy;

    move-object v0, v6

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/gecko/media/CodecProxy;-><init>(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)V

    return-object v6
.end method

.method private fillInputBuffer(ILjava/nio/ByteBuffer;II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    const-string v0, "GeckoRemoteCodecProxy"

    if-eqz p2, :cond_3

    if-nez p4, :cond_0

    goto :goto_0

    .line 293
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;

    .line 294
    if-nez v1, :cond_1

    .line 295
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/media/ICodec;->getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object v1

    .line 296
    if-eqz v1, :cond_1

    .line 297
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 301
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result p1

    if-lt p1, p4, :cond_2

    .line 308
    invoke-virtual {v1, p2, p3, p4}, Lorg/mozilla/gecko/media/SampleBuffer;->readFromByteBuffer(Ljava/nio/ByteBuffer;II)V

    .line 309
    return-void

    .line 302
    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "data larger than capacity: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " > "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 303
    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->capacity()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 304
    const-string p2, "cannot fill input."

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    throw p1

    .line 289
    :cond_3
    :goto_0
    const-string p1, "empty input"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    return-void
.end method

.method private declared-synchronized getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 5

    monitor-enter p0

    .line 461
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 462
    const-string v0, "GeckoRemoteCodecProxy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot get buffer#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " from an ended codec"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 463
    monitor-exit p0

    return-object v1

    .line 466
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    if-nez v0, :cond_4

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    .line 470
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/media/SampleBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 471
    if-eqz v0, :cond_2

    .line 472
    monitor-exit p0

    return-object v0

    .line 476
    :cond_2
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/ICodec;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 480
    nop

    .line 481
    if-eqz v0, :cond_3

    .line 482
    :try_start_3
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 485
    :cond_3
    monitor-exit p0

    return-object v0

    .line 477
    :catch_0
    move-exception v0

    .line 478
    :try_start_4
    const-string v2, "GeckoRemoteCodecProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cannot get buffer#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 479
    monitor-exit p0

    return-object v1

    .line 467
    :cond_4
    :goto_0
    monitor-exit p0

    return-object v1

    .line 460
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private resetBuffers()V
    .locals 3

    .line 351
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 352
    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {v2}, Lorg/mozilla/gecko/media/SampleBuffer;->dispose()V

    .line 351
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 354
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mInputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 355
    nop

    :goto_1
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 356
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/SampleBuffer;

    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SampleBuffer;->dispose()V

    .line 355
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 358
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputBuffers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 359
    return-void
.end method

.method private sendInput(Lorg/mozilla/gecko/media/Sample;)J
    .locals 3

    .line 313
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/ICodec;->queueInput(Lorg/mozilla/gecko/media/Sample;)V

    .line 314
    if-eqz p1, :cond_0

    .line 315
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V

    .line 316
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 321
    :cond_0
    nop

    .line 322
    iget-wide v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSession:J

    return-wide v0

    .line 318
    :catch_0
    move-exception v0

    .line 319
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fail to queue input:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GeckoRemoteCodecProxy"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 320
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public static setCryptoPatternIfNeeded(Landroid/media/MediaCodec$CryptoInfo;II)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 491
    if-gtz p1, :cond_1

    if-lez p2, :cond_0

    goto :goto_0

    .line 495
    :cond_0
    const/4 p0, 0x0

    return p0

    .line 492
    :cond_1
    :goto_0
    new-instance v0, Landroid/media/MediaCodec$CryptoInfo$Pattern;

    invoke-direct {v0, p1, p2}, Landroid/media/MediaCodec$CryptoInfo$Pattern;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    .line 493
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public GetInputFormatStride()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 135
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "stride"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 138
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public GetInputFormatYPlaneHeight()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 143
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "slice-height"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 146
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method deinit()Z
    .locals 1

    .line 204
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->stop()V

    .line 205
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->release()V

    .line 206
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    const/4 v0, 0x1

    return v0

    .line 208
    :catch_0
    move-exception v0

    .line 209
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 210
    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized flush()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 327
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 328
    monitor-exit p0

    return v1

    .line 330
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 331
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v1, "cannot flush an ended codec"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 332
    monitor-exit p0

    return v2

    .line 338
    :cond_1
    :try_start_2
    invoke-direct {p0}, Lorg/mozilla/gecko/media/CodecProxy;->resetBuffers()V

    .line 339
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->flush()V

    .line 340
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFlushed:Z
    :try_end_2
    .catch Landroid/os/DeadObjectException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 346
    nop

    .line 347
    monitor-exit p0

    return v1

    .line 343
    :catch_0
    move-exception v0

    .line 344
    :try_start_3
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 345
    monitor-exit p0

    return v2

    .line 341
    :catch_1
    move-exception v0

    .line 342
    monitor-exit p0

    return v2

    .line 326
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method init(Lorg/mozilla/gecko/media/ICodec;)Z
    .locals 6

    .line 184
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-interface {p1, v1}, Lorg/mozilla/gecko/media/ICodec;->setCallbacks(Lorg/mozilla/gecko/media/ICodecCallbacks;)V

    .line 185
    iget-object v1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mFormat:Lorg/mozilla/gecko/media/FormatParam;

    iget-object v2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 188
    iget-boolean v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mIsEncoder:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_0
    iget-object v5, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemoteDrmStubId:Ljava/lang/String;

    .line 185
    invoke-interface {p1, v1, v2, v3, v5}, Lorg/mozilla/gecko/media/ICodec;->configure(Lorg/mozilla/gecko/media/FormatParam;Lorg/mozilla/gecko/gfx/GeckoSurface;ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 190
    return v0

    .line 192
    :cond_1
    invoke-interface {p1}, Lorg/mozilla/gecko/media/ICodec;->start()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    nop

    .line 198
    iput-object p1, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    .line 199
    return v4

    .line 193
    :catch_0
    move-exception p1

    .line 194
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 195
    return v0
.end method

.method public declared-synchronized input(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;)J
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 259
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const-wide/16 v1, -0x1

    if-nez v0, :cond_0

    .line 260
    const-string p1, "GeckoRemoteCodecProxy"

    const-string p2, "cannot send input to an ended codec"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 261
    monitor-exit p0

    return-wide v1

    .line 264
    :cond_0
    :try_start_1
    iget v0, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 266
    :goto_0
    if-eqz v0, :cond_2

    .line 267
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->EOS:Lorg/mozilla/gecko/media/Sample;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->sendInput(Lorg/mozilla/gecko/media/Sample;)J

    move-result-wide p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide p1

    .line 271
    :cond_2
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    iget v3, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-interface {v0, v3}, Lorg/mozilla/gecko/media/ICodec;->dequeueInput(I)Lorg/mozilla/gecko/media/Sample;

    move-result-object v0

    .line 272
    iget v3, v0, Lorg/mozilla/gecko/media/Sample;->bufferId:I

    iget v4, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v5, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-direct {p0, v3, p1, v4, v5}, Lorg/mozilla/gecko/media/CodecProxy;->fillInputBuffer(ILjava/nio/ByteBuffer;II)V

    .line 273
    iget-wide v3, v0, Lorg/mozilla/gecko/media/Sample;->session:J

    iput-wide v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSession:J

    .line 274
    invoke-virtual {v0, p2, p3}, Lorg/mozilla/gecko/media/Sample;->set(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->sendInput(Lorg/mozilla/gecko/media/Sample;)J

    move-result-wide p1
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-wide p1

    .line 277
    :catch_0
    move-exception p1

    .line 278
    :try_start_3
    const-string p2, "GeckoRemoteCodecProxy"

    const-string p3, "fail to copy input data."

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 280
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/CodecProxy;->sendInput(Lorg/mozilla/gecko/media/Sample;)J

    goto :goto_2

    .line 275
    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    .line 276
    :goto_1
    const-string p2, "GeckoRemoteCodecProxy"

    const-string p3, "fail to dequeue input buffer"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 281
    nop

    .line 282
    :goto_2
    monitor-exit p0

    return-wide v1

    .line 258
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized isAdaptivePlaybackSupported()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 216
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 217
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v2, "cannot check isAdaptivePlaybackSupported with an ended codec"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    monitor-exit p0

    return v1

    .line 221
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->isAdaptivePlaybackSupported()Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    .line 222
    :catch_0
    move-exception v0

    .line 223
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 224
    monitor-exit p0

    return v1

    .line 215
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isHardwareAccelerated()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 230
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 231
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v2, "cannot check isHardwareAccelerated with an ended codec"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    monitor-exit p0

    return v1

    .line 235
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->isHardwareAccelerated()Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    .line 236
    :catch_0
    move-exception v0

    .line 237
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 238
    monitor-exit p0

    return v1

    .line 229
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isTunneledPlaybackSupported()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 244
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 245
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v2, "cannot check isTunneledPlaybackSupported with an ended codec"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    monitor-exit p0

    return v1

    .line 249
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/ICodec;->isTunneledPlaybackSupported()Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    .line 250
    :catch_0
    move-exception v0

    .line 251
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 252
    monitor-exit p0

    return v1

    .line 243
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public release()Z
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 363
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-static {v0}, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;->-$$Nest$msetCodecProxyReleased(Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;)V

    .line 364
    monitor-enter p0

    .line 365
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 366
    const-string v0, "GeckoRemoteCodecProxy"

    const-string v2, "codec already ended"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    monitor-exit p0

    return v1

    .line 373
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 376
    const-string v0, "GeckoRemoteCodecProxy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "release codec when "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " output buffers unhandled"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 378
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/Sample;

    .line 379
    iget-object v3, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v3, v2, v1}, Lorg/mozilla/gecko/media/ICodec;->releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 380
    goto :goto_0

    .line 383
    :cond_1
    goto :goto_1

    .line 381
    :catch_0
    move-exception v0

    .line 382
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 384
    :goto_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 387
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/gecko/media/CodecProxy;->resetBuffers()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 390
    const/4 v0, 0x0

    :try_start_3
    invoke-static {}, Lorg/mozilla/gecko/media/RemoteManager;->getInstance()Lorg/mozilla/gecko/media/RemoteManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Lorg/mozilla/gecko/media/RemoteManager;->releaseCodec(Lorg/mozilla/gecko/media/CodecProxy;)V
    :try_end_3
    .catch Landroid/os/DeadObjectException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 396
    nop

    .line 397
    :try_start_4
    monitor-exit p0

    return v1

    .line 393
    :catch_1
    move-exception v1

    .line 394
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 395
    monitor-exit p0

    return v0

    .line 391
    :catch_2
    move-exception v1

    .line 392
    monitor-exit p0

    return v0

    .line 398
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public declared-synchronized releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)Z
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 424
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mOutputSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 425
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mSurfaceOutputs:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 426
    iget-object p2, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    if-eqz p2, :cond_0

    const-string p2, "GeckoRemoteCodecProxy"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "already released: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 427
    :cond_0
    monitor-exit p0

    return v1

    .line 435
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    if-nez v0, :cond_2

    .line 436
    const-string p2, "GeckoRemoteCodecProxy"

    const-string v0, "codec already ended"

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 438
    monitor-exit p0

    return v1

    .line 442
    :cond_2
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/ICodec;->releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 450
    :goto_0
    goto :goto_2

    .line 445
    :catch_0
    move-exception v0

    .line 448
    :try_start_3
    const-string v2, "GeckoRemoteCodecProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ignore NPE when "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 449
    if-eqz p2, :cond_3

    const-string p2, "render"

    goto :goto_1

    :cond_3
    const-string p2, "release"

    :goto_1
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " output: "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 448
    invoke-static {v2, p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    .line 443
    :catch_1
    move-exception p2

    .line 444
    const-string v0, "GeckoRemoteCodecProxy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "remote fail to release output:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Lorg/mozilla/gecko/media/Sample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v3, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 451
    :goto_2
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/Sample;->dispose()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 453
    monitor-exit p0

    return v1

    .line 423
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method reportError(Z)V
    .locals 1

    .line 457
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mCallbacks:Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;->-$$Nest$mreportError(Lorg/mozilla/gecko/media/CodecProxy$CallbacksForwarder;Z)V

    .line 458
    return-void
.end method

.method public declared-synchronized setBitrate(I)Z
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 403
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mIsEncoder:Z

    if-nez v0, :cond_0

    .line 404
    const-string p1, "GeckoRemoteCodecProxy"

    const-string v0, "this api is encoder-only"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 405
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 408
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 409
    const-string p1, "GeckoRemoteCodecProxy"

    const-string v0, "codec already ended"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 410
    monitor-exit p0

    return v1

    .line 414
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/CodecProxy;->mRemote:Lorg/mozilla/gecko/media/ICodec;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/ICodec;->setBitrate(I)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 418
    goto :goto_0

    .line 415
    :catch_0
    move-exception v0

    .line 416
    :try_start_3
    const-string v2, "GeckoRemoteCodecProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "remote fail to set rates:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 419
    :goto_0
    monitor-exit p0

    return v1

    .line 402
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
