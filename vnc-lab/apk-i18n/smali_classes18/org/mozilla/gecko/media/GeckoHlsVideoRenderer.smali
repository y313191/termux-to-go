.class public Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;
.super Lorg/mozilla/gecko/media/GeckoHlsRendererBase;
.source "GeckoHlsVideoRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;
    }
.end annotation


# instance fields
.field private mCSDInfo:[B

.field private mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

.field private mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/gecko/media/GeckoHLSSample;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V
    .locals 1

    .line 50
    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsRendererBase;-><init>(ILorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;)V

    .line 42
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 47
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    .line 51
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    .line 52
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    .line 53
    return-void
.end method

.method private static areAdaptationCompatible(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)Z
    .locals 2

    .line 410
    iget-object v0, p0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    iget-object v1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 411
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getRotationDegrees(Landroidx/media3/common/Format;)I

    move-result p0

    invoke-static {p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getRotationDegrees(Landroidx/media3/common/Format;)I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 410
    :goto_0
    return p0
.end method

.method private calculatDuration(Lorg/mozilla/gecko/media/GeckoHLSSample;)V
    .locals 6

    .line 286
    if-eqz p1, :cond_0

    .line 287
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 289
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result p1

    .line 291
    const/16 v0, 0x11

    if-lt p1, v0, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, p1

    .line 292
    :goto_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-array v3, p1, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 293
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 294
    if-lt v1, v0, :cond_2

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputStreamEnded:Z

    if-nez v0, :cond_2

    .line 295
    invoke-direct {p0, v2, v1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculateSamplesWithin([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V

    .line 297
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 298
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 315
    :cond_2
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputStreamEnded:Z

    if-eqz v0, :cond_5

    .line 316
    invoke-direct {p0, v2, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculateSamplesWithin([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V

    .line 320
    nop

    .line 321
    nop

    .line 322
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    const-wide/32 v0, 0x8235

    .line 323
    :goto_1
    if-eqz p1, :cond_6

    .line 325
    iget-wide v2, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v2, v2, v4

    if-nez v2, :cond_3

    .line 326
    iput-wide v0, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 327
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_3

    .line 328
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Adjust the PTS of the last sample to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (us)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    :cond_3
    iget-wide v0, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 332
    iget-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v2, :cond_4

    .line 333
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "last loop to offer samples - PTS : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v4, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", Duration : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", isEOS : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 340
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;->isEOS()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 333
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    :cond_4
    iget-object v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v2, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 324
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    goto :goto_1

    .line 315
    :cond_5
    :goto_2
    nop

    .line 345
    :cond_6
    return-void
.end method

.method private calculateSamplesWithin([Lorg/mozilla/gecko/media/GeckoHLSSample;I)V
    .locals 10

    .line 252
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_2

    .line 254
    const/4 v1, -0x2

    :goto_1
    const/16 v2, 0xe

    if-ge v1, v2, :cond_1

    .line 255
    add-int v2, v0, v1

    if-ltz v2, :cond_0

    if-ge v2, p2, :cond_0

    aget-object v3, p1, v2

    iget-object v3, v3, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v3, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    aget-object v5, p1, v0

    iget-object v5, v5, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v5, v5, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 258
    aget-object v3, p1, v0

    aget-object v4, p1, v0

    iget-wide v4, v4, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    aget-object v2, p1, v2

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v6, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    aget-object v2, p1, v0

    iget-object v2, v2, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v8, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    sub-long/2addr v6, v8

    .line 259
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    iput-wide v4, v3, Lorg/mozilla/gecko/media/GeckoHLSSample;->duration:J

    .line 254
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 252
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 265
    :cond_2
    return-void
.end method

.method private static getCodecMaxValues(Landroidx/media3/common/Format;[Landroidx/media3/common/Format;)Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;
    .locals 7

    .line 363
    iget v0, p0, Landroidx/media3/common/Format;->width:I

    .line 364
    iget v1, p0, Landroidx/media3/common/Format;->height:I

    .line 365
    invoke-static {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getMaxInputSize(Landroidx/media3/common/Format;)I

    move-result v2

    .line 366
    array-length v3, p1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, p1, v4

    .line 367
    invoke-static {p0, v5}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->areAdaptationCompatible(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 368
    iget v6, v5, Landroidx/media3/common/Format;->width:I

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 369
    iget v6, v5, Landroidx/media3/common/Format;->height:I

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 370
    invoke-static {v5}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getMaxInputSize(Landroidx/media3/common/Format;)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 366
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 373
    :cond_1
    new-instance p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;-><init>(III)V

    return-object p0
.end method

.method private static getMaxInputSize(Landroidx/media3/common/Format;)I
    .locals 3

    .line 377
    iget v0, p0, Landroidx/media3/common/Format;->maxInputSize:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 379
    iget p0, p0, Landroidx/media3/common/Format;->maxInputSize:I

    return p0

    .line 382
    :cond_0
    iget v0, p0, Landroidx/media3/common/Format;->width:I

    if-eq v0, v1, :cond_3

    iget v0, p0, Landroidx/media3/common/Format;->height:I

    if-ne v0, v1, :cond_1

    goto :goto_3

    .line 390
    :cond_1
    iget-object v0, p0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :cond_2
    goto :goto_0

    :sswitch_0
    const-string v2, "video/avc"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v2, "video/hevc"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :goto_0
    move v0, v1

    :goto_1
    const/4 v2, 0x2

    packed-switch v0, :pswitch_data_0

    .line 403
    return v1

    .line 398
    :pswitch_0
    iget v0, p0, Landroidx/media3/common/Format;->width:I

    iget p0, p0, Landroidx/media3/common/Format;->height:I

    mul-int/2addr v0, p0

    .line 399
    nop

    .line 400
    const/4 p0, 0x4

    goto :goto_2

    .line 393
    :pswitch_1
    iget v0, p0, Landroidx/media3/common/Format;->width:I

    add-int/lit8 v0, v0, 0xf

    div-int/lit8 v0, v0, 0x10

    iget p0, p0, Landroidx/media3/common/Format;->height:I

    add-int/lit8 p0, p0, 0xf

    div-int/lit8 p0, p0, 0x10

    mul-int/2addr v0, p0

    mul-int/lit8 v0, v0, 0x10

    mul-int/lit8 v0, v0, 0x10

    .line 394
    nop

    .line 395
    move p0, v2

    .line 406
    :goto_2
    mul-int/lit8 v0, v0, 0x3

    mul-int/2addr p0, v2

    div-int/2addr v0, p0

    return v0

    .line 384
    :cond_3
    :goto_3
    return v1

    :sswitch_data_0
    .sparse-switch
        -0x63185e82 -> :sswitch_1
        0x4f62373a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getRotationDegrees(Landroidx/media3/common/Format;)I
    .locals 2

    .line 415
    iget v0, p0, Landroidx/media3/common/Format;->rotationDegrees:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget p0, p0, Landroidx/media3/common/Format;->rotationDegrees:I

    :goto_0
    return p0
.end method

.method static synthetic lambda$supportsFormat$0(Landroid/content/Context;Landroidx/media3/common/Format;Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;)Z
    .locals 0

    .line 100
    invoke-virtual {p2, p0, p1}, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->isFormatSupported(Landroid/content/Context;Landroidx/media3/common/Format;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method protected canReconfigure(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)Z
    .locals 2

    .line 216
    nop

    .line 217
    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->areAdaptationCompatible(Landroidx/media3/common/Format;Landroidx/media3/common/Format;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p2, Landroidx/media3/common/Format;->width:I

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v0, v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->width:I

    if-gt p1, v0, :cond_0

    iget p1, p2, Landroidx/media3/common/Format;->height:I

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v0, v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->height:I

    if-gt p1, v0, :cond_0

    iget p1, p2, Landroidx/media3/common/Format;->maxInputSize:I

    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget p2, p2, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->inputSize:I

    if-gt p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 221
    :goto_0
    iget-boolean p2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz p2, :cond_1

    .line 222
    iget-object p2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[canReconfigure] : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    :cond_1
    return p1
.end method

.method protected clearInputSamplesQueue()Z
    .locals 2

    .line 206
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 207
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    const-string v1, "clearInputSamplesQueue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 210
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedNoDurationSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 211
    const/4 v0, 0x1

    return v0
.end method

.method protected final createInputBuffer()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 113
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getCurrentFormat()Landroidx/media3/common/Format;

    move-result-object v3

    .line 114
    if-eqz v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->assertTrue(Z)V

    .line 115
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getStreamFormats()[Landroidx/media3/common/Format;

    move-result-object v0

    invoke-static {v3, v0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getCodecMaxValues(Landroidx/media3/common/Format;[Landroidx/media3/common/Format;)Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    .line 116
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v0, v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->inputSize:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 117
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 118
    return-void

    .line 126
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v0, v0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->inputSize:I

    new-array v0, v0, [B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    nop

    .line 139
    return-void

    .line 127
    :catch_0
    move-exception v0

    .line 128
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cannot allocate input buffer of size "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCodecMaxValues:Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;

    iget v4, v4, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$CodecMaxValues;->inputSize:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 131
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getName()Ljava/lang/String;

    move-result-object v2

    .line 132
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getIndex()I

    move-result v4

    .line 129
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xfa1

    move-object v0, v1

    move-object v1, v2

    move v2, v4

    move v4, v5

    move-object v5, v6

    move v6, v7

    move v7, v8

    invoke-static/range {v0 .. v7}, Landroidx/media3/exoplayer/ExoPlaybackException;->createForRenderer(Ljava/lang/Throwable;Ljava/lang/String;ILandroidx/media3/common/Format;ILandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;ZI)Landroidx/media3/exoplayer/ExoPlaybackException;

    move-result-object v0

    throw v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 36
    const-string v0, "GeckoHlsVideoRenderer"

    return-object v0
.end method

.method public getNextKeyFrameTime()J
    .locals 3

    .line 351
    nop

    .line 352
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mDemuxedInputSamples:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 353
    if-eqz v1, :cond_0

    iget-object v2, v1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_0

    .line 354
    iget-object v0, v1, Lorg/mozilla/gecko/media/GeckoHLSSample;->info:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v0, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 355
    goto :goto_1

    .line 357
    :cond_0
    goto :goto_0

    .line 352
    :cond_1
    const-wide v0, 0x7fffffffffffffffL

    .line 358
    :goto_1
    return-wide v0
.end method

.method protected handleEndOfStream(Landroidx/media3/decoder/DecoderInputBuffer;)V
    .locals 0

    .line 155
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputStreamEnded:Z

    .line 156
    sget-object p1, Lorg/mozilla/gecko/media/GeckoHLSSample;->EOS:Lorg/mozilla/gecko/media/GeckoHLSSample;

    .line 157
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculatDuration(Lorg/mozilla/gecko/media/GeckoHLSSample;)V

    .line 158
    return-void
.end method

.method protected handleSamplePreparation(Landroidx/media3/decoder/DecoderInputBuffer;)V
    .locals 11

    .line 162
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->getCurrentFormat()Landroidx/media3/common/Format;

    move-result-object v0

    .line 163
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->assertTrue(Z)V

    .line 164
    iget-object v0, v0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 167
    nop

    .line 168
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 169
    const-string v3, "video/avc"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 170
    const-string v3, "video/hevc"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    .line 171
    :goto_1
    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    array-length v0, v0

    goto :goto_2

    :cond_3
    move v0, v2

    .line 172
    :goto_2
    iget-object v3, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    .line 173
    add-int v6, v0, v3

    .line 174
    new-array v4, v6, [B

    .line 175
    if-lez v0, :cond_4

    .line 176
    iget-object v5, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    invoke-static {v5, v2, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 177
    iget-object v5, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v4, v0, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    goto :goto_3

    .line 179
    :cond_4
    iget-object v0, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v4, v2, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 181
    :goto_3
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 182
    iget-object v3, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    iput-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 183
    iget-object v3, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 186
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isEncrypted()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p1, Landroidx/media3/decoder/DecoderInputBuffer;->cryptoInfo:Landroidx/media3/decoder/CryptoInfo;

    invoke-virtual {v3}, Landroidx/media3/decoder/CryptoInfo;->getFrameworkCryptoInfo()Landroid/media/MediaCodec$CryptoInfo;

    move-result-object v3

    goto :goto_4

    :cond_5
    const/4 v3, 0x0

    .line 187
    :goto_4
    new-instance v10, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v10}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 189
    nop

    .line 190
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isKeyFrame()Z

    move-result v4

    or-int/2addr v4, v2

    .line 191
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v5

    if-eqz v5, :cond_6

    const/4 v2, 0x4

    :cond_6
    or-int v9, v4, v2

    .line 192
    const/4 v5, 0x0

    iget-wide v7, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    move-object v4, v10

    invoke-virtual/range {v4 .. v9}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 196
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mFormats:Ljava/util/ArrayList;

    .line 197
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-static {v0, v10, v3, p1}, Lorg/mozilla/gecko/media/GeckoHLSSample;->create(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec$CryptoInfo;I)Lorg/mozilla/gecko/media/GeckoHLSSample;

    move-result-object p1

    .line 201
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->calculatDuration(Lorg/mozilla/gecko/media/GeckoHLSSample;)V

    .line 202
    return-void
.end method

.method protected notifyPlayerInputFormatChanged(Landroidx/media3/common/Format;)V
    .locals 1

    .line 247
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mPlayerEventDispatcher:Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$ComponentEventDispatcher;->onVideoInputFormatChanged(Landroidx/media3/common/Format;)V

    .line 248
    return-void
.end method

.method protected resetRenderer()V
    .locals 3

    .line 143
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[resetRenderer] mInitialized = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInitialized:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInitialized:Z

    if-eqz v0, :cond_1

    .line 147
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInputBuffer:Ljava/nio/ByteBuffer;

    .line 148
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    .line 149
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mInitialized:Z

    .line 151
    :cond_1
    return-void
.end method

.method public final supportsFormat(Landroidx/media3/common/Format;)I
    .locals 4

    .line 82
    iget-object v0, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 83
    invoke-static {v0}, Landroidx/media3/common/MimeTypes;->isVideo(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 84
    invoke-static {v2}, Landroidx/media3/exoplayer/RendererCapabilities;->create(I)I

    move-result p1

    return p1

    .line 87
    :cond_0
    nop

    .line 89
    :try_start_0
    sget-object v1, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->DEFAULT:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    .line 90
    invoke-interface {v1, v0, v2, v2}, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->getDecoderInfos(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroidx/media3/exoplayer/mediacodec/MediaCodecUtil$DecoderQueryException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    goto :goto_0

    .line 91
    :catch_0
    move-exception v0

    .line 92
    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/mediacodec/MediaCodecUtil$DecoderQueryException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 94
    :goto_0
    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 98
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 99
    nop

    .line 100
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v3, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p1}, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroidx/media3/common/Format;)V

    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p1

    .line 103
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x4

    goto :goto_1

    :cond_2
    const/4 v0, 0x3

    .line 104
    :goto_1
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;

    iget-boolean p1, p1, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->adaptive:Z

    if-eqz p1, :cond_3

    .line 105
    const/16 p1, 0x10

    goto :goto_2

    .line 106
    :cond_3
    const/16 p1, 0x8

    :goto_2
    nop

    .line 102
    invoke-static {v0, p1, v2}, Landroidx/media3/exoplayer/RendererCapabilities;->create(III)I

    move-result p1

    return p1

    .line 95
    :cond_4
    :goto_3
    const/4 p1, 0x1

    invoke-static {p1}, Landroidx/media3/exoplayer/RendererCapabilities;->create(I)I

    move-result p1

    return p1
.end method

.method public final supportsMixedMimeTypeAdaptation()I
    .locals 1

    .line 57
    const/16 v0, 0x8

    return v0
.end method

.method protected updateCSDInfo(Landroidx/media3/common/Format;)V
    .locals 6

    .line 229
    nop

    .line 230
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    iget-object v3, p1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 231
    iget-object v3, p1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    add-int/2addr v2, v3

    .line 230
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 233
    :cond_0
    nop

    .line 234
    new-array v1, v2, [B

    iput-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    .line 235
    move v1, v0

    move v2, v1

    :goto_1
    iget-object v3, p1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 236
    iget-object v3, p1, Landroidx/media3/common/Format;->initializationData:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 237
    iget-object v4, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    array-length v5, v3

    invoke-static {v3, v0, v4, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 238
    array-length v3, v3

    add-int/2addr v2, v3

    .line 235
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 240
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->DEBUG:Z

    if-eqz p1, :cond_2

    .line 241
    iget-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->LOGTAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCSDInfo ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/GeckoHlsVideoRenderer;->mCSDInfo:[B

    invoke-static {v1}, Lorg/mozilla/gecko/media/Utils;->bytesToHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    :cond_2
    return-void
.end method
