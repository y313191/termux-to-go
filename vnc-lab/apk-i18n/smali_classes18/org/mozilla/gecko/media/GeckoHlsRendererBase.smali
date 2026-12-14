.class public abstract Lorg/mozilla/gecko/media/GeckoHlsRendererBase;
.super Landroidx/media3/exoplayer/BaseRenderer;
.source "GeckoHlsRendererBase.java"


# static fields
.field protected static final QUEUED_INPUT_SAMPLE_DURATION_THRESHOLD:I = 0xf4240


# instance fields
.field protected DEBUG:Z

.field protected LOGTAG:Ljava/lang/String;

.field private mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

.field protected mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation
.end field

.field protected mFirstSampleStartTime:J

.field protected final mFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

.field protected mFormats:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/media3/common/Format;",
            ">;"
        }
    .end annotation
.end field

.field protected mInitialized:Z

.field protected mInputBuffer:Ljava/nio/ByteBuffer;

.field protected mInputStreamEnded:Z

.field private final mNoDataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

.field protected mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

.field protected mWaitingForData:Z


# direct methods
.method public constructor <init>(ILorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V
    .locals 3

    .line 72
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/BaseRenderer;-><init>(I)V

    .line 27
    new-instance p1, Landroidx/media3/exoplayer/FormatHolder;

    invoke-direct {p1}, Landroidx/media3/exoplayer/FormatHolder;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    .line 38
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 41
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 42
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    .line 43
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    .line 45
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    .line 46
    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    .line 60
    new-instance p1, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p1, v0}, Landroidx/media3/decoder/DecoderInputBuffer;-><init>(I)V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 62
    invoke-static {}, Landroidx/media3/decoder/DecoderInputBuffer;->newNoDataInstance()Landroidx/media3/decoder/DecoderInputBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mNoDataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 73
    iput-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    .line 74
    return-void
.end method

.method private isQueuedEnoughData()Z
    .locals 7

    .line 77
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 78
    return v1

    .line 81
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 82
    nop

    .line 83
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 84
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 85
    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v2, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    goto :goto_0

    .line 83
    :cond_1
    const-wide/16 v2, 0x0

    .line 87
    :goto_0
    move-wide v4, v2

    .line 88
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 89
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 90
    iget-object v4, v4, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v4, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 91
    goto :goto_1

    .line 92
    :cond_2
    sub-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method private maybeNotifyDataArrived()V
    .locals 2

    .line 262
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->isQueuedEnoughData()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 263
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 264
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v1, "onDataArrived"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getTrackType()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onDataArrived(I)V

    .line 267
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    .line 269
    :cond_1
    return-void
.end method

.method private readFormat()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 272
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mNoDataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V

    .line 273
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mNoDataBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 274
    const/4 v2, 0x2

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->readSource(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result v0

    .line 275
    const/4 v1, -0x5

    if-ne v0, v1, :cond_0

    .line 276
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v0, v0, Landroidx/media3/exoplayer/FormatHolder;->format:Landroidx/media3/common/Format;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->onInputFormatChanged(Landroidx/media3/common/Format;)V

    .line 278
    :cond_0
    return-void
.end method


# virtual methods
.method protected assertTrue(Z)V
    .locals 1

    .line 65
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "Expected condition to be true"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    .line 68
    :cond_1
    :goto_0
    return-void
.end method

.method protected canReconfigure(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)Z
    .locals 0

    .line 157
    const/4 p1, 0x0

    return p1
.end method

.method protected abstract clearInputSamplesQueue()Z
.end method

.method protected abstract createInputBuffer()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation
.end method

.method protected declared-synchronized feedInputBuffersQueue()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    monitor-enter p0

    .line 215
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    if-nez v0, :cond_6

    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->isQueuedEnoughData()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 221
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputBuffer:Ljava/nio/ByteBuffer;

    iput-object v2, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 222
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    iget-object v0, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_1

    .line 223
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 227
    :cond_1
    nop

    .line 229
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0, v2, v1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->readSource(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 233
    nop

    .line 235
    const/4 v2, -0x3

    if-ne v0, v2, :cond_2

    .line 236
    monitor-exit p0

    return v1

    .line 239
    :cond_2
    const/4 v2, -0x5

    const/4 v3, 0x1

    if-ne v0, v2, :cond_3

    .line 240
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormatHolder:Landroidx/media3/exoplayer/FormatHolder;

    iget-object v0, v0, Landroidx/media3/exoplayer/FormatHolder;->format:Landroidx/media3/common/Format;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->onInputFormatChanged(Landroidx/media3/common/Format;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 241
    monitor-exit p0

    return v3

    .line 245
    :cond_3
    :try_start_3
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 246
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_4

    .line 247
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v2, "Now we\'re at the End Of Stream."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    :cond_4
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleEndOfStream(Landroidx/media3/decoder/DecoderInputBuffer;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 250
    monitor-exit p0

    return v1

    .line 253
    :cond_5
    :try_start_4
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->flip()V

    .line 255
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mBufferForRead:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleSamplePreparation(Landroidx/media3/decoder/DecoderInputBuffer;)V

    .line 257
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->maybeNotifyDataArrived()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 258
    monitor-exit p0

    return v3

    .line 230
    :catch_0
    move-exception v0

    .line 231
    :try_start_5
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v3, "[feedInput] Exception when readSource :"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 232
    monitor-exit p0

    return v1

    .line 218
    :cond_6
    :goto_0
    monitor-exit p0

    return v1

    .line 214
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected final getCurrentFormat()Landroidx/media3/common/Format;
    .locals 2

    .line 106
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Format;

    :goto_0
    return-object v0
.end method

.method public declared-synchronized getFirstSamplePTS()J
    .locals 2

    monitor-enter p0

    .line 110
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    .line 110
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getFormat(I)Landroidx/media3/common/Format;
    .locals 4

    .line 96
    if-ltz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->assertTrue(Z)V

    .line 97
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Format;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 98
    :goto_1
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v1, :cond_2

    .line 99
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getFormat : index = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", format : "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :cond_2
    return-object v0
.end method

.method public declared-synchronized getQueuedSamples(I)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 114
    :try_start_0
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 117
    nop

    .line 118
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v1

    .line 119
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 120
    if-lt v2, p1, :cond_0

    .line 121
    goto :goto_1

    .line 123
    :cond_0
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 124
    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 119
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 127
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 128
    :goto_2
    if-nez p1, :cond_4

    .line 129
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz p1, :cond_3

    .line 130
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v1, "getQueuedSamples isEmpty, mWaitingForData = true !"

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_3
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mWaitingForData:Z

    goto :goto_3

    .line 133
    :cond_4
    iget-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v1, v1, v3

    if-nez v1, :cond_5

    .line 134
    iget-object p1, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v1, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    .line 135
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz p1, :cond_5

    .line 136
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mFirstSampleStartTime = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFirstSampleStartTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    :cond_5
    :goto_3
    monitor-exit p0

    return-object v0

    .line 113
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected handleDrmInitChanged(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)V
    .locals 0

    .line 143
    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Landroidx/media3/common/Format;->drmInitData:Landroidx/media3/common/DrmInitData;

    .line 144
    :goto_0
    iget-object p1, p2, Landroidx/media3/common/Format;->drmInitData:Landroidx/media3/common/DrmInitData;

    .line 147
    nop

    .line 148
    nop

    .line 152
    return-void
.end method

.method protected abstract handleEndOfStream(Landroidx/media3/decoder/DecoderInputBuffer;)V
.end method

.method protected abstract handleSamplePreparation(Landroidx/media3/decoder/DecoderInputBuffer;)V
.end method

.method public isEnded()Z
    .locals 1

    .line 293
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    return v0
.end method

.method public isReady()Z
    .locals 1

    .line 288
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected maybeInitRenderer()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 182
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 185
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v0, :cond_1

    .line 186
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    const-string v1, "Initializing ... "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->createInputBuffer()V

    .line 190
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 201
    nop

    .line 202
    return-void

    .line 191
    :catch_0
    move-exception v0

    move-object v1, v0

    .line 192
    nop

    .line 194
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getName()Ljava/lang/String;

    move-result-object v2

    .line 195
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getIndex()I

    move-result v3

    .line 196
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getCurrentFormat()Landroidx/media3/common/Format;

    move-result-object v4

    .line 192
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xfa1

    invoke-static/range {v1 .. v8}, Landroidx/media3/exoplayer/ExoPlaybackException;->createForRenderer(Ljava/lang/Throwable;Ljava/lang/String;ILandroidx/media3/common/Format;ILandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;ZI)Landroidx/media3/exoplayer/ExoPlaybackException;

    move-result-object v0

    throw v0

    .line 183
    :cond_2
    :goto_0
    return-void
.end method

.method protected abstract notifyPlayerInputFormatChanged(Landroidx/media3/common/Format;)V
.end method

.method protected onDisabled()V
    .locals 1

    .line 282
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 283
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->resetRenderer()V

    .line 284
    return-void
.end method

.method protected onInputFormatChanged(Landroidx/media3/common/Format;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->getCurrentFormat()Landroidx/media3/common/Format;

    move-result-object v0

    .line 166
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz v1, :cond_0

    .line 167
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[onInputFormatChanged] old : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " => new : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->handleDrmInitChanged(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)V

    .line 172
    iget-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->canReconfigure(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 173
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->resetRenderer()V

    .line 174
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->maybeInitRenderer()V

    .line 177
    :cond_2
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->updateCSDInfo(Landroidx/media3/common/Format;)V

    .line 178
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->notifyPlayerInputFormatChanged(Landroidx/media3/common/Format;)V

    .line 179
    return-void
.end method

.method protected declared-synchronized onPositionReset(JZZ)V
    .locals 1

    monitor-enter p0

    .line 299
    :try_start_0
    iget-boolean p3, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->DEBUG:Z

    if-eqz p3, :cond_0

    .line 300
    iget-object p3, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->LOGTAG:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onPositionReset : positionUs = "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    .line 303
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInitialized:Z

    if-eqz p1, :cond_1

    .line 304
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->clearInputSamplesQueue()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 306
    :cond_1
    monitor-exit p0

    return-void

    .line 298
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public render(JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 319
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mInputStreamEnded:Z

    if-eqz p1, :cond_0

    .line 320
    return-void

    .line 322
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_1

    .line 323
    invoke-direct {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->readFormat()V

    .line 326
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->maybeInitRenderer()V

    .line 327
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;->feedInputBuffersQueue()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 330
    :cond_2
    return-void
.end method

.method protected abstract resetRenderer()V
.end method

.method protected updateCSDInfo(Landroidx/media3/common/Format;)V
    .locals 0

    .line 162
    return-void
.end method
