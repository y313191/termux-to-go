.class public final Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
.super Ljava/lang/Object;
.source "DefaultLoadControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/DefaultLoadControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private allocator:Landroidx/media3/exoplayer/upstream/DefaultAllocator;

.field private backBufferDurationMs:I

.field private bufferForPlaybackAfterRebufferForLocalPlaybackMs:I

.field private bufferForPlaybackAfterRebufferMs:I

.field private bufferForPlaybackForLocalPlaybackMs:I

.field private bufferForPlaybackMs:I

.field private buildCalled:Z

.field private maxBufferForLocalPlaybackMs:I

.field private maxBufferMs:I

.field private minBufferForLocalPlaybackMs:I

.field private minBufferMs:I

.field private onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

.field private final playerTargetBufferBytes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private prioritizeTimeOverSizeThresholds:Z

.field private prioritizeTimeOverSizeThresholdsForLocalPlayback:Z

.field private retainBackBufferFromKeyframe:Z

.field private targetBufferBytes:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 230
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->playerTargetBufferBytes:Ljava/util/HashMap;

    .line 231
    iget-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->playerTargetBufferBytes:Ljava/util/HashMap;

    sget-object v1, Landroidx/media3/exoplayer/analytics/PlayerId;->PRELOAD:Landroidx/media3/exoplayer/analytics/PlayerId;

    iget-object v1, v1, Landroidx/media3/exoplayer/analytics/PlayerId;->name:Ljava/lang/String;

    const/high16 v2, 0x8980000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    const v0, 0xc350

    iput v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferMs:I

    .line 233
    const/16 v1, 0x3e8

    iput v1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferForLocalPlaybackMs:I

    .line 234
    iput v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferMs:I

    .line 235
    iput v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferForLocalPlaybackMs:I

    .line 236
    iput v1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    .line 237
    iput v1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackForLocalPlaybackMs:I

    .line 238
    const/16 v0, 0x7d0

    iput v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    .line 239
    iput v1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferForLocalPlaybackMs:I

    .line 241
    const/4 v0, -0x1

    iput v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->targetBufferBytes:I

    .line 242
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    .line 243
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholdsForLocalPlayback:Z

    .line 245
    iput v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->backBufferDurationMs:I

    .line 246
    iput-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->retainBackBufferFromKeyframe:Z

    .line 247
    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/exoplayer/DefaultLoadControl;
    .locals 19

    .line 526
    move-object/from16 v0, p0

    iget-boolean v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 527
    iput-boolean v2, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    .line 528
    iget-object v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->allocator:Landroidx/media3/exoplayer/upstream/DefaultAllocator;

    if-nez v1, :cond_0

    .line 529
    new-instance v1, Landroidx/media3/exoplayer/upstream/DefaultAllocator;

    const/high16 v3, 0x10000

    invoke-direct {v1, v2, v3}, Landroidx/media3/exoplayer/upstream/DefaultAllocator;-><init>(ZI)V

    iput-object v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->allocator:Landroidx/media3/exoplayer/upstream/DefaultAllocator;

    .line 531
    :cond_0
    iget-object v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    iget-object v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 534
    iget v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferMs:I

    iput v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferForLocalPlaybackMs:I

    .line 535
    iget v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferMs:I

    iput v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferForLocalPlaybackMs:I

    .line 536
    iget v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    iput v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackForLocalPlaybackMs:I

    .line 537
    iget v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    iput v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferForLocalPlaybackMs:I

    .line 538
    iget-boolean v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    iput-boolean v1, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholdsForLocalPlayback:Z

    .line 540
    :cond_1
    new-instance v1, Landroidx/media3/exoplayer/DefaultLoadControl;

    iget-object v3, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->allocator:Landroidx/media3/exoplayer/upstream/DefaultAllocator;

    iget v4, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferMs:I

    iget v5, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferForLocalPlaybackMs:I

    iget v6, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferMs:I

    iget v7, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferForLocalPlaybackMs:I

    iget v8, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    iget v9, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackForLocalPlaybackMs:I

    iget v10, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    iget v11, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferForLocalPlaybackMs:I

    iget v12, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->targetBufferBytes:I

    iget-boolean v13, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    iget-boolean v14, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholdsForLocalPlayback:Z

    iget v15, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->backBufferDurationMs:I

    iget-boolean v2, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->retainBackBufferFromKeyframe:Z

    move/from16 v16, v15

    iget-object v15, v0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->playerTargetBufferBytes:Ljava/util/HashMap;

    move/from16 v17, v2

    move-object v2, v1

    move-object/from16 v18, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move-object/from16 v17, v18

    invoke-direct/range {v2 .. v17}, Landroidx/media3/exoplayer/DefaultLoadControl;-><init>(Landroidx/media3/exoplayer/upstream/DefaultAllocator;IIIIIIIIIZZIZLjava/util/Map;)V

    return-object v1
.end method

.method public setAllocator(Landroidx/media3/exoplayer/upstream/DefaultAllocator;)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 1
    .param p1, "allocator"    # Landroidx/media3/exoplayer/upstream/DefaultAllocator;

    .line 258
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 259
    iput-object p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->allocator:Landroidx/media3/exoplayer/upstream/DefaultAllocator;

    .line 260
    return-object p0
.end method

.method public setBackBuffer(IZ)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 3
    .param p1, "backBufferDurationMs"    # I
    .param p2, "retainBackBufferFromKeyframe"    # Z

    .line 517
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 518
    const-string v0, "backBufferDurationMs"

    const-string v1, "0"

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 519
    iput p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->backBufferDurationMs:I

    .line 520
    iput-boolean p2, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->retainBackBufferFromKeyframe:Z

    .line 521
    return-object p0
.end method

.method public setBufferDurationsMs(IIII)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 5
    .param p1, "minBufferMs"    # I
    .param p2, "maxBufferMs"    # I
    .param p3, "bufferForPlaybackMs"    # I
    .param p4, "bufferForPlaybackAfterRebufferMs"    # I

    .line 287
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 288
    const/4 v0, 0x0

    const-string v2, "bufferForPlaybackMs"

    const-string v3, "0"

    invoke-static {p3, v0, v2, v3}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 289
    const-string v4, "bufferForPlaybackAfterRebufferMs"

    invoke-static {p4, v0, v4, v3}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 291
    const-string v0, "minBufferMs"

    invoke-static {p1, p3, v0, v2}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 292
    invoke-static {p1, p4, v0, v4}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 297
    const-string v2, "maxBufferMs"

    invoke-static {p2, p1, v2, v0}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 298
    iput p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferMs:I

    .line 299
    iput p2, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferMs:I

    .line 300
    iput p3, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    .line 301
    iput p4, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    .line 302
    iput p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferForLocalPlaybackMs:I

    .line 303
    iput p2, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferForLocalPlaybackMs:I

    .line 304
    iput p3, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackForLocalPlaybackMs:I

    .line 305
    iput p4, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferForLocalPlaybackMs:I

    .line 306
    iget-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 307
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    .line 309
    :cond_0
    return-object p0
.end method

.method public setBufferDurationsMsForLocalPlayback(IIII)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 4
    .param p1, "minBufferMs"    # I
    .param p2, "maxBufferMs"    # I
    .param p3, "bufferForPlaybackMs"    # I
    .param p4, "bufferForPlaybackAfterRebufferMs"    # I

    .line 379
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 380
    const/4 v0, 0x0

    const-string v1, "bufferForPlaybackMs"

    const-string v2, "0"

    invoke-static {p3, v0, v1, v2}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 381
    const-string v3, "bufferForPlaybackAfterRebufferMs"

    invoke-static {p4, v0, v3, v2}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 383
    const-string v2, "minBufferMs"

    invoke-static {p1, p3, v2, v1}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 384
    invoke-static {p1, p4, v2, v3}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 389
    const-string v1, "maxBufferMs"

    invoke-static {p2, p1, v1, v2}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 390
    iput p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferForLocalPlaybackMs:I

    .line 391
    iput p2, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferForLocalPlaybackMs:I

    .line 392
    iput p3, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackForLocalPlaybackMs:I

    .line 393
    iput p4, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferForLocalPlaybackMs:I

    .line 394
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    .line 395
    return-object p0
.end method

.method public setBufferDurationsMsForStreaming(IIII)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 4
    .param p1, "minBufferMs"    # I
    .param p2, "maxBufferMs"    # I
    .param p3, "bufferForPlaybackMs"    # I
    .param p4, "bufferForPlaybackAfterRebufferMs"    # I

    .line 336
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 337
    const/4 v0, 0x0

    const-string v1, "bufferForPlaybackMs"

    const-string v2, "0"

    invoke-static {p3, v0, v1, v2}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 338
    const-string v3, "bufferForPlaybackAfterRebufferMs"

    invoke-static {p4, v0, v3, v2}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 340
    const-string v2, "minBufferMs"

    invoke-static {p1, p3, v2, v1}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 341
    invoke-static {p1, p4, v2, v3}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 346
    const-string v1, "maxBufferMs"

    invoke-static {p2, p1, v1, v2}, Landroidx/media3/exoplayer/DefaultLoadControl;->access$000(IILjava/lang/String;Ljava/lang/String;)V

    .line 347
    iput p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->minBufferMs:I

    .line 348
    iput p2, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->maxBufferMs:I

    .line 349
    iput p3, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackMs:I

    .line 350
    iput p4, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->bufferForPlaybackAfterRebufferMs:I

    .line 351
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    .line 352
    return-object p0
.end method

.method public setPlayerTargetBufferBytes(Ljava/lang/String;I)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 2
    .param p1, "playerName"    # Ljava/lang/String;
    .param p2, "playerTargetBufferBytes"    # I

    .line 434
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 435
    iget-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->playerTargetBufferBytes:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    return-object p0
.end method

.method public setPrioritizeTimeOverSizeThresholds(Z)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 2
    .param p1, "prioritizeTimeOverSizeThresholds"    # Z

    .line 454
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 455
    iput-boolean p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    .line 456
    iput-boolean p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholdsForLocalPlayback:Z

    .line 457
    iget-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 458
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    .line 460
    :cond_0
    return-object p0
.end method

.method public setPrioritizeTimeOverSizeThresholdsForLocalPlayback(Z)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 1
    .param p1, "prioritizeTimeOverSizeThresholds"    # Z

    .line 499
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 500
    iput-boolean p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholdsForLocalPlayback:Z

    .line 501
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    .line 502
    return-object p0
.end method

.method public setPrioritizeTimeOverSizeThresholdsForStreaming(Z)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 1
    .param p1, "prioritizeTimeOverSizeThresholds"    # Z

    .line 478
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 479
    iput-boolean p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->prioritizeTimeOverSizeThresholds:Z

    .line 480
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->onlyGenericConfigurationMethodsCalled:Ljava/lang/Boolean;

    .line 481
    return-object p0
.end method

.method public setTargetBufferBytes(I)Landroidx/media3/exoplayer/DefaultLoadControl$Builder;
    .locals 1
    .param p1, "targetBufferBytes"    # I

    .line 411
    iget-boolean v0, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 412
    iput p1, p0, Landroidx/media3/exoplayer/DefaultLoadControl$Builder;->targetBufferBytes:I

    .line 413
    return-object p0
.end method
