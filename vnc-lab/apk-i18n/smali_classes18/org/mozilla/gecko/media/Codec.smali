.class final Lorg/mozilla/gecko/media/Codec;
.super Lorg/mozilla/gecko/media/ICodec$Stub;
.source "Codec.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/Codec$InputProcessor;,
        Lorg/mozilla/gecko/media/Codec$OutputProcessor;,
        Lorg/mozilla/gecko/media/Codec$Callbacks;,
        Lorg/mozilla/gecko/media/Codec$Error;,
        Lorg/mozilla/gecko/media/Codec$Output;,
        Lorg/mozilla/gecko/media/Codec$Input;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRemoteCodec"

.field public static final SW_CODEC_PREFIX:Ljava/lang/String; = "OMX.google."


# instance fields
.field private volatile mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

.field private mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

.field private mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

.field private volatile mIsAdaptivePlaybackSupported:Z

.field private volatile mIsHardwareAccelerated:Z

.field private mIsTunneledPlaybackSupported:Z

.field private mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

.field private mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

.field private mSession:J

.field private mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallbacks(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/ICodecCallbacks;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCodec(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/AsyncCodec;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInputProcessor(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/Codec$InputProcessor;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOutputProcessor(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/Codec$OutputProcessor;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSamplePool(Lorg/mozilla/gecko/media/Codec;)Lorg/mozilla/gecko/media/SamplePool;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSession(Lorg/mozilla/gecko/media/Codec;)J
    .locals 2

    iget-wide v0, p0, Lorg/mozilla/gecko/media/Codec;->mSession:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mreportError(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;-><init>()V

    .line 377
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z

    .line 378
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsHardwareAccelerated:Z

    .line 379
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsTunneledPlaybackSupported:Z

    return-void
.end method

.method private configureCodec(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/view/Surface;ILjava/lang/String;)Lorg/mozilla/gecko/media/AsyncCodec;
    .locals 2

    .line 524
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1}, Lorg/mozilla/gecko/media/AsyncCodec;->create(Ljava/lang/String;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object p1

    .line 525
    new-instance v1, Lorg/mozilla/gecko/media/Codec$Callbacks;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/gecko/media/Codec$Callbacks;-><init>(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$Callbacks-IA;)V

    invoke-interface {p1, v1, v0}, Lorg/mozilla/gecko/media/AsyncCodec;->setCallbacks(Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Landroid/os/Handler;)V

    .line 527
    invoke-static {p5}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->getMediaCrypto(Ljava/lang/String;)Landroid/media/MediaCrypto;

    move-result-object p5

    .line 534
    if-eqz p3, :cond_0

    .line 535
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/media/Codec;->setupAdaptivePlayback(Lorg/mozilla/gecko/media/AsyncCodec;Landroid/media/MediaFormat;)V

    .line 538
    :cond_0
    invoke-interface {p1, p2, p3, p5, p4}, Lorg/mozilla/gecko/media/AsyncCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 539
    return-object p1

    .line 540
    :catch_0
    move-exception p1

    .line 541
    const-string p2, "GeckoRemoteCodec"

    const-string p3, "codec creation error"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 542
    return-object v0
.end method

.method private findMatchingCodecNames(Landroid/media/MediaFormat;Z)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/MediaFormat;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 467
    const-string v0, "mime"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 471
    const-string v1, "width"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v3

    .line 473
    :goto_0
    const-string v2, "height"

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v3

    .line 475
    :goto_1
    nop

    .line 476
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 478
    :try_start_0
    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v4
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 482
    nop

    .line 484
    move v5, v3

    :goto_2
    if-ge v5, v4, :cond_6

    .line 485
    invoke-static {v5}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v6

    .line 486
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v7

    xor-int/lit8 v8, p2, 0x1

    if-ne v7, v8, :cond_2

    .line 487
    goto :goto_5

    .line 490
    :cond_2
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v7

    .line 491
    array-length v8, v7

    move v9, v3

    :goto_3
    if-ge v9, v8, :cond_5

    aget-object v10, v7, v9

    .line 492
    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 493
    goto :goto_4

    .line 495
    :cond_3
    invoke-virtual {v6}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v10

    .line 496
    if-eqz p2, :cond_4

    if-lez v1, :cond_4

    if-lez p1, :cond_4

    .line 497
    invoke-virtual {v6, v0}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v11

    invoke-virtual {v11}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v11

    .line 498
    if-eqz v11, :cond_4

    invoke-virtual {v11, v1, p1}, Landroid/media/MediaCodecInfo$VideoCapabilities;->isSizeSupported(II)Z

    move-result v11

    if-nez v11, :cond_4

    .line 502
    goto :goto_4

    .line 506
    :cond_4
    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 491
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 484
    :cond_5
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 514
    :cond_6
    return-object v2

    .line 479
    :catch_0
    move-exception p1

    .line 480
    const-string p2, "GeckoRemoteCodec"

    const-string v0, "Failed retrieving codec count finding matching codec names"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 481
    return-object v2
.end method

.method private reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    .locals 1

    .line 590
    if-eqz p2, :cond_0

    .line 591
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 594
    :cond_0
    :try_start_0
    iget-object p2, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    sget-object v0, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->onError(Z)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 597
    :catch_0
    move-exception p1

    .line 598
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_2

    .line 595
    :catch_1
    move-exception p1

    .line 599
    :goto_1
    nop

    .line 600
    :goto_2
    return-void
.end method

.method private setupAdaptivePlayback(Lorg/mozilla/gecko/media/AsyncCodec;Landroid/media/MediaFormat;)V
    .locals 1

    .line 548
    nop

    .line 549
    const-string v0, "mime"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/AsyncCodec;->isAdaptivePlaybackSupported(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z

    .line 550
    iget-boolean p1, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z

    if-eqz p1, :cond_0

    .line 555
    const-string p1, "max-width"

    const/16 v0, 0x780

    invoke-virtual {p2, p1, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 556
    const-string p1, "max-height"

    const/16 v0, 0x438

    invoke-virtual {p2, p1, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 558
    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized binderDied()V
    .locals 2

    monitor-enter p0

    .line 389
    :try_start_0
    const-string v0, "GeckoRemoteCodec"

    const-string v1, "Callbacks is dead"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 391
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/Codec;->release()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 394
    goto :goto_0

    .line 392
    :catch_0
    move-exception v0

    .line 395
    :goto_0
    monitor-exit p0

    return-void

    .line 388
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized configure(Lorg/mozilla/gecko/media/FormatParam;Lorg/mozilla/gecko/gfx/GeckoSurface;ILjava/lang/String;)Z
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v0, p2

    move/from16 v8, p3

    monitor-enter p0

    .line 401
    :try_start_0
    iget-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    const/4 v9, 0x0

    if-nez v1, :cond_0

    .line 402
    const-string v0, "GeckoRemoteCodec"

    const-string v1, "FAIL: callbacks must be set before calling configure()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    monitor-exit p0

    return v9

    .line 406
    :cond_0
    :try_start_1
    iget-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    if-eqz v1, :cond_1

    .line 410
    iget-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v1}, Lorg/mozilla/gecko/media/AsyncCodec;->release()V

    .line 417
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/gecko/media/FormatParam;->asFormat()Landroid/media/MediaFormat;

    move-result-object v10

    .line 418
    const-string v1, "mime"

    invoke-virtual {v10, v1}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 419
    if-eqz v11, :cond_c

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_4

    .line 424
    :cond_2
    const/4 v12, 0x1

    if-ne v8, v12, :cond_3

    move v1, v12

    goto :goto_0

    :cond_3
    move v1, v9

    .line 425
    :goto_0
    invoke-direct {v7, v10, v1}, Lorg/mozilla/gecko/media/Codec;->findMatchingCodecNames(Landroid/media/MediaFormat;Z)Ljava/util/List;

    move-result-object v1

    .line 426
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Ljava/lang/String;

    .line 427
    nop

    .line 429
    const/4 v15, 0x0

    if-eqz v0, :cond_4

    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/gecko/gfx/GeckoSurface;->getSurface()Landroid/view/Surface;

    move-result-object v1

    move-object v4, v1

    goto :goto_2

    :cond_4
    move-object v4, v15

    .line 428
    :goto_2
    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v10

    move/from16 v5, p3

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/gecko/media/Codec;->configureCodec(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/view/Surface;ILjava/lang/String;)Lorg/mozilla/gecko/media/AsyncCodec;

    move-result-object v1

    .line 430
    if-nez v1, :cond_5

    .line 431
    const-string v1, "GeckoRemoteCodec"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unable to configure "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Try next."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    goto :goto_1

    .line 434
    :cond_5
    const-string v2, "OMX.google."

    invoke-virtual {v14, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    move v2, v12

    goto :goto_3

    :cond_6
    move v2, v9

    :goto_3
    iput-boolean v2, v7, Lorg/mozilla/gecko/media/Codec;->mIsHardwareAccelerated:Z

    .line 435
    iput-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    .line 437
    if-ne v8, v12, :cond_8

    const-string v1, "width"

    invoke-virtual {v10, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 438
    iget-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v1}, Lorg/mozilla/gecko/media/AsyncCodec;->getInputFormat()Landroid/media/MediaFormat;

    move-result-object v1

    .line 439
    if-eqz v1, :cond_8

    .line 440
    const-string v2, "stride"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 441
    const-string v2, "stride"

    const-string v3, "stride"

    invoke-virtual {v1, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v10, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 443
    :cond_7
    const-string v2, "slice-height"

    invoke-virtual {v1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 444
    const-string v2, "slice-height"

    const-string v3, "slice-height"

    .line 445
    invoke-virtual {v1, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    .line 444
    invoke-virtual {v10, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 449
    :cond_8
    new-instance v1, Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-direct {v1, v7, v15}, Lorg/mozilla/gecko/media/Codec$InputProcessor;-><init>(Lorg/mozilla/gecko/media/Codec;Lorg/mozilla/gecko/media/Codec$InputProcessor-IA;)V

    iput-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    .line 450
    if-eqz v0, :cond_9

    move v9, v12

    .line 451
    :cond_9
    new-instance v1, Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-direct {v1, v7, v9, v15}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;-><init>(Lorg/mozilla/gecko/media/Codec;ZLorg/mozilla/gecko/media/Codec$OutputProcessor-IA;)V

    iput-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    .line 452
    new-instance v1, Lorg/mozilla/gecko/media/SamplePool;

    invoke-direct {v1, v14, v9}, Lorg/mozilla/gecko/media/SamplePool;-><init>(Ljava/lang/String;Z)V

    iput-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    .line 453
    if-eqz v9, :cond_a

    .line 454
    iget-object v1, v7, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v1, v11}, Lorg/mozilla/gecko/media/AsyncCodec;->isTunneledPlaybackSupported(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v7, Lorg/mozilla/gecko/media/Codec;->mIsTunneledPlaybackSupported:Z

    .line 455
    iput-object v0, v7, Lorg/mozilla/gecko/media/Codec;->mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 460
    :cond_a
    monitor-exit p0

    return v12

    .line 463
    :cond_b
    monitor-exit p0

    return v9

    .line 420
    :cond_c
    :goto_4
    :try_start_2
    const-string v0, "GeckoRemoteCodec"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid MIME type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 421
    monitor-exit p0

    return v9

    .line 400
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized dequeueInput(I)Lorg/mozilla/gecko/media/Sample;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 642
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$monAllocate(Lorg/mozilla/gecko/media/Codec$InputProcessor;I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 641
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 643
    :catch_0
    move-exception p1

    .line 645
    :try_start_1
    new-instance v0, Landroid/os/RemoteException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 641
    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized flush()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 623
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 624
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 626
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->flush()V

    .line 630
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 631
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 632
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->resumeReceivingInputs()V

    .line 633
    iget-wide v0, p0, Lorg/mozilla/gecko/media/Codec;->mSession:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/mozilla/gecko/media/Codec;->mSession:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 636
    goto :goto_0

    .line 622
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 634
    :catch_0
    move-exception v0

    .line 635
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 637
    :goto_0
    monitor-exit p0

    return-void

    .line 622
    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    monitor-enter p0

    .line 651
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 652
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 654
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/SamplePool;->getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 650
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;
    .locals 1

    monitor-enter p0

    .line 659
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 660
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 662
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/SamplePool;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 658
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized isAdaptivePlaybackSupported()Z
    .locals 1

    monitor-enter p0

    .line 562
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsAdaptivePlaybackSupported:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 562
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isHardwareAccelerated()Z
    .locals 1

    monitor-enter p0

    .line 567
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsHardwareAccelerated:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 567
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized isTunneledPlaybackSupported()Z
    .locals 1

    monitor-enter p0

    .line 572
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/Codec;->mIsTunneledPlaybackSupported:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 572
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized queueInput(Lorg/mozilla/gecko/media/Sample;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 668
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$monSample(Lorg/mozilla/gecko/media/Codec$InputProcessor;Lorg/mozilla/gecko/media/Sample;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 671
    nop

    .line 672
    monitor-exit p0

    return-void

    .line 667
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 669
    :catch_0
    move-exception p1

    .line 670
    :try_start_1
    new-instance v0, Landroid/os/RemoteException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 667
    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized release()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 699
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 700
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 702
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 705
    goto :goto_0

    .line 698
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 703
    :catch_0
    move-exception v0

    .line 704
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V

    .line 706
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    .line 707
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    invoke-virtual {v1}, Lorg/mozilla/gecko/media/SamplePool;->reset()V

    .line 708
    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSamplePool:Lorg/mozilla/gecko/media/SamplePool;

    .line 709
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    invoke-interface {v1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 710
    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    .line 711
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    if-eqz v1, :cond_0

    .line 712
    iget-object v1, p0, Lorg/mozilla/gecko/media/Codec;->mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;

    invoke-virtual {v1}, Lorg/mozilla/gecko/gfx/GeckoSurface;->release()V

    .line 713
    iput-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mSurface:Lorg/mozilla/gecko/gfx/GeckoSurface;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 715
    :cond_0
    monitor-exit p0

    return-void

    .line 698
    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)V
    .locals 1

    monitor-enter p0

    .line 686
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0, p1, p2}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$monRelease(Lorg/mozilla/gecko/media/Codec$OutputProcessor;Lorg/mozilla/gecko/media/Sample;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 689
    goto :goto_0

    .line 685
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 687
    :catch_0
    move-exception p1

    .line 688
    :try_start_1
    sget-object p2, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, p2, p1}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 690
    :goto_0
    monitor-exit p0

    return-void

    .line 685
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setBitrate(I)V
    .locals 1

    monitor-enter p0

    .line 677
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/AsyncCodec;->setBitrate(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 680
    goto :goto_0

    .line 676
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 678
    :catch_0
    move-exception p1

    .line 679
    :try_start_1
    sget-object v0, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 681
    :goto_0
    monitor-exit p0

    return-void

    .line 676
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setCallbacks(Lorg/mozilla/gecko/media/ICodecCallbacks;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 382
    :try_start_0
    iput-object p1, p0, Lorg/mozilla/gecko/media/Codec;->mCallbacks:Lorg/mozilla/gecko/media/ICodecCallbacks;

    .line 383
    invoke-interface {p1}, Lorg/mozilla/gecko/media/ICodecCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 384
    monitor-exit p0

    return-void

    .line 381
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized start()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 580
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 581
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstart(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 583
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 586
    goto :goto_0

    .line 584
    :catch_0
    move-exception v0

    .line 585
    :try_start_2
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 587
    :goto_0
    monitor-exit p0

    return-void

    .line 579
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stop()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 608
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mInputProcessor:Lorg/mozilla/gecko/media/Codec$InputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$InputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$InputProcessor;)V

    .line 609
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mOutputProcessor:Lorg/mozilla/gecko/media/Codec$OutputProcessor;

    invoke-static {v0}, Lorg/mozilla/gecko/media/Codec$OutputProcessor;->-$$Nest$mstop(Lorg/mozilla/gecko/media/Codec$OutputProcessor;)V

    .line 611
    iget-object v0, p0, Lorg/mozilla/gecko/media/Codec;->mCodec:Lorg/mozilla/gecko/media/AsyncCodec;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/AsyncCodec;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 614
    goto :goto_0

    .line 607
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 612
    :catch_0
    move-exception v0

    .line 613
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/media/Codec$Error;->FATAL:Lorg/mozilla/gecko/media/Codec$Error;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/gecko/media/Codec;->reportError(Lorg/mozilla/gecko/media/Codec$Error;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 615
    :goto_0
    monitor-exit p0

    return-void

    .line 607
    :goto_1
    monitor-exit p0

    throw v0
.end method
