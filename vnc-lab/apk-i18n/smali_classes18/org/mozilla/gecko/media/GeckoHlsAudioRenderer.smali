.class public Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;
.super Lorg/mozilla/gecko/media/GeckoHlsRendererBase;
.source "GeckoHlsAudioRenderer.java"


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V
    .locals 1

    .line 29
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;-><init>(ILorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    .line 30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->LOGTAG:Ljava/lang/String;

    .line 31
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->DEBUG:Z

    .line 32
    return-void
.end method


# virtual methods
.method protected clearInputSamplesQueue()Z
    .locals 2

    .line 154
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->LOGTAG:Ljava/lang/String;

    const-string v1, "clearInputSamplesQueue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 158
    const/4 v0, 0x1

    return v0
.end method

.method protected final createInputBuffer()V
    .locals 1

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 98
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 37
    const-string v0, "GeckoHlsAudioRenderer"

    return-object v0
.end method

.method protected handleEndOfStream(Landroidx/media3/decoder/DecoderInputBuffer;)V
    .locals 1

    .line 108
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputStreamEnded:Z

    .line 109
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    sget-object v0, Lorg/mozilla/gecko/media/GeckoHLSSample;->EOS:Lorg/mozilla/gecko/media/GeckoHLSSample;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 110
    return-void
.end method

.method protected handleSamplePreparation(Landroidx/media3/decoder/DecoderInputBuffer;)V
    .locals 10

    .line 114
    iget-object v0, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    .line 115
    new-array v0, v3, [B

    .line 116
    iget-object v1, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    const/4 v7, 0x0

    invoke-virtual {v1, v0, v7, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 117
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 118
    iget-object v1, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 119
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 122
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isEncrypted()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p1, Landroidx/media3/decoder/DecoderInputBuffer;->cryptoInfo:Landroidx/media3/decoder/CryptoInfo;

    invoke-virtual {v1}, Landroidx/media3/decoder/CryptoInfo;->getFrameworkCryptoInfo()Landroid/media/MediaCodec$CryptoInfo;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v8, v1

    .line 123
    new-instance v9, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v9}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 125
    nop

    .line 126
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v1

    or-int/2addr v1, v7

    .line 127
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_1

    :cond_1
    move v2, v7

    :goto_1
    or-int v6, v1, v2

    .line 128
    const/4 v2, 0x0

    iget-wide v4, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    move-object v1, v9

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 130
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mFormats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x1

    if-ltz p1, :cond_2

    move v7, v1

    :cond_2
    invoke-virtual {p0, v7}, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->assertTrue(Z)V

    .line 133
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mFormats:Ljava/util/ArrayList;

    .line 134
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-static {v0, v9, v8, p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;->create(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)Lorg/mozilla/gecko/media/GeckoHLSSample;

    move-result-object p1

    .line 136
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 150
    return-void
.end method

.method protected notifyPlayerInputFormatChanged(Landroidx/media3/common/Format;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onAudioInputFormatChanged(Landroidx/media3/common/Format;)V

    .line 164
    return-void
.end method

.method protected resetRenderer()V
    .locals 1

    .line 102
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 103
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->mInitialized:Z

    .line 104
    return-void
.end method

.method public final supportsFormat(Landroidx/media3/common/Format;)I
    .locals 5

    .line 61
    iget-object v0, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 62
    invoke-static {v0}, Landroidx/media3/common/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 63
    invoke-static {v2}, Landroidx/media3/exoplayer/RendererCapabilities;->create(I)I

    move-result p1

    return p1

    .line 65
    :cond_0
    nop

    .line 67
    :try_start_0
    sget-object v1, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->DEFAULT:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    .line 68
    invoke-interface {v1, v0, v2, v2}, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroidx/media3/exoplayer/mediacodec/MediaCodecUtil$DecoderQueryException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    goto :goto_0

    .line 69
    :catch_0
    move-exception v0

    .line 70
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsAudioRenderer;->LOGTAG:Ljava/lang/String;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/mediacodec/MediaCodecUtil$DecoderQueryException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 72
    :goto_0
    const/4 v1, 0x1

    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_4

    .line 75
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;

    .line 82
    iget v3, p1, Landroidx/media3/common/Format;->sampleRate:I

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    iget v3, p1, Landroidx/media3/common/Format;->sampleRate:I

    .line 84
    invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->isAudioSampleRateSupportedV21(I)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    iget v3, p1, Landroidx/media3/common/Format;->channelCount:I

    if-eq v3, v4, :cond_4

    iget p1, p1, Landroidx/media3/common/Format;->channelCount:I

    .line 86
    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->isAudioChannelCountSupportedV21(I)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    goto :goto_2

    :cond_4
    :goto_1
    nop

    .line 88
    :goto_2
    if-eqz v1, :cond_5

    const/4 p1, 0x4

    goto :goto_3

    :cond_5
    const/4 p1, 0x3

    .line 87
    :goto_3
    const/16 v0, 0x8

    invoke-static {p1, v0, v2}, Landroidx/media3/exoplayer/RendererCapabilities;->create(III)I

    move-result p1

    return p1

    .line 73
    :cond_6
    :goto_4
    invoke-static {v1}, Landroidx/media3/exoplayer/RendererCapabilities;->create(I)I

    move-result p1

    return p1
.end method
