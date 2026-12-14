.class public final Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;
.super Ljava/lang/Object;
.source "VideoFrameReleaseHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;,
        Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;,
        Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$Api30;,
        Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerV33;,
        Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerBase;
    }
.end annotation


# static fields
.field private static final MAX_ALLOWED_ADJUSTMENT_NS:J = 0x1312d00L

.field private static final TAG:Ljava/lang/String; = "VideoFrameReleaseHelper"

.field private static final VSYNC_OFFSET_PERCENTAGE:J = 0x50L

.field public static final VSYNC_SAMPLE_UPDATE_PERIOD_MS:J = 0x1f4L


# instance fields
.field private changeFrameRateStrategy:I

.field private final context:Landroid/content/Context;

.field private lastAdjustedFrameIndex:J

.field private lastAdjustedPresentationTimeUs:J

.field private lastAdjustedReleaseTimeNs:J

.field private lastVsyncHysteresisOffsetNs:J

.field private pendingLastAdjustedFrameIndex:J

.field private pendingLastAdjustedReleaseTimeNs:J

.field private pendingLastPresentationTimeUs:J

.field private pendingVsyncHysteresisOffsetNs:J

.field private playbackSpeed:F

.field private started:Z

.field private surface:Landroid/view/Surface;

.field private surfaceMediaFrameRate:F

.field private surfacePlaybackFrameRate:F

.field private vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

.field private vsyncSamplerBuilt:Z

.field private vsyncSamplerListener:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->context:Landroid/content/Context;

    .line 113
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->playbackSpeed:F

    .line 114
    const/4 v0, 0x0

    iput v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->changeFrameRateStrategy:I

    .line 115
    return-void
.end method

.method private static adjustmentAllowed(JJ)Z
    .locals 4
    .param p0, "unadjustedReleaseTimeNs"    # J
    .param p2, "adjustedReleaseTimeNs"    # J

    .line 293
    sub-long v0, p0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x1312d00

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private clearSurfaceFrameRate()V
    .locals 2

    .line 336
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->changeFrameRateStrategy:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_1

    iget v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfacePlaybackFrameRate:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    .line 340
    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 343
    :cond_0
    iput v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfacePlaybackFrameRate:F

    .line 344
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    invoke-static {v0, v1}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$Api30;->setSurfaceFrameRate(Landroid/view/Surface;F)V

    .line 345
    return-void

    .line 341
    :cond_1
    :goto_0
    return-void
.end method

.method private findClosestVsyncAndUpdateHysteresis(JJJ)J
    .locals 24
    .param p1, "releaseTimeNs"    # J
    .param p3, "sampledVsyncTimeNs"    # J
    .param p5, "vsyncDurationNs"    # J

    .line 349
    move-object/from16 v0, p0

    sub-long v1, p1, p3

    div-long v1, v1, p5

    .line 350
    .local v1, "vsyncCount":J
    mul-long v3, p5, v1

    add-long v3, p3, v3

    .line 353
    .local v3, "snappedTimeNs":J
    cmp-long v5, p1, v3

    if-gtz v5, :cond_0

    .line 354
    sub-long v5, v3, p5

    .line 355
    .local v5, "snappedBeforeNs":J
    move-wide v7, v3

    .local v7, "snappedAfterNs":J
    goto :goto_0

    .line 357
    .end local v5    # "snappedBeforeNs":J
    .end local v7    # "snappedAfterNs":J
    :cond_0
    move-wide v5, v3

    .line 358
    .restart local v5    # "snappedBeforeNs":J
    add-long v7, v3, p5

    .line 360
    .restart local v7    # "snappedAfterNs":J
    :goto_0
    sub-long v9, v7, p1

    .line 361
    .local v9, "snappedAfterDiffNs":J
    sub-long v11, p1, v5

    .line 366
    .local v11, "snappedBeforeDiffNs":J
    sub-long v13, v9, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v13

    .line 367
    .local v13, "snappedDiffsDiffNs":J
    const-wide/16 v15, 0x2

    div-long v15, p5, v15

    cmp-long v15, v13, v15

    const/16 v16, 0x1

    const/16 v17, 0x0

    if-gez v15, :cond_1

    move/from16 v15, v16

    goto :goto_1

    :cond_1
    move/from16 v15, v17

    .line 368
    .local v15, "shouldEvaluateHysteresis":Z
    :goto_1
    if-eqz v15, :cond_6

    .line 370
    const-wide/16 v18, 0x4

    move-wide/from16 v20, v1

    .end local v1    # "vsyncCount":J
    .local v20, "vsyncCount":J
    div-long v1, p5, v18

    .line 371
    .local v1, "hysteresisRangeNs":J
    cmp-long v18, v13, v1

    if-gez v18, :cond_2

    goto :goto_2

    :cond_2
    move/from16 v16, v17

    .line 372
    .local v16, "isInHysteresisRange":Z
    :goto_2
    move-wide/from16 v17, v3

    .end local v3    # "snappedTimeNs":J
    .local v17, "snappedTimeNs":J
    const-wide/16 v3, 0x0

    if-eqz v16, :cond_5

    .line 373
    move-wide/from16 v22, v5

    .end local v5    # "snappedBeforeNs":J
    .local v22, "snappedBeforeNs":J
    iget-wide v5, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastVsyncHysteresisOffsetNs:J

    cmp-long v3, v5, v3

    if-eqz v3, :cond_3

    .line 374
    iget-wide v3, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastVsyncHysteresisOffsetNs:J

    iput-wide v3, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingVsyncHysteresisOffsetNs:J

    goto :goto_4

    .line 376
    :cond_3
    nop

    .line 377
    cmp-long v3, v9, v11

    if-gez v3, :cond_4

    neg-long v3, v1

    goto :goto_3

    :cond_4
    move-wide v3, v1

    :goto_3
    iput-wide v3, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingVsyncHysteresisOffsetNs:J

    goto :goto_4

    .line 380
    .end local v22    # "snappedBeforeNs":J
    .restart local v5    # "snappedBeforeNs":J
    :cond_5
    move-wide/from16 v22, v5

    .end local v5    # "snappedBeforeNs":J
    .restart local v22    # "snappedBeforeNs":J
    iput-wide v3, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingVsyncHysteresisOffsetNs:J

    .line 382
    .end local v1    # "hysteresisRangeNs":J
    .end local v16    # "isInHysteresisRange":Z
    :goto_4
    goto :goto_5

    .line 383
    .end local v17    # "snappedTimeNs":J
    .end local v20    # "vsyncCount":J
    .end local v22    # "snappedBeforeNs":J
    .local v1, "vsyncCount":J
    .restart local v3    # "snappedTimeNs":J
    .restart local v5    # "snappedBeforeNs":J
    :cond_6
    move-wide/from16 v20, v1

    move-wide/from16 v17, v3

    move-wide/from16 v22, v5

    .end local v1    # "vsyncCount":J
    .end local v3    # "snappedTimeNs":J
    .end local v5    # "snappedBeforeNs":J
    .restart local v17    # "snappedTimeNs":J
    .restart local v20    # "vsyncCount":J
    .restart local v22    # "snappedBeforeNs":J
    iget-wide v1, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastVsyncHysteresisOffsetNs:J

    iput-wide v1, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingVsyncHysteresisOffsetNs:J

    .line 385
    :goto_5
    iget-wide v1, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingVsyncHysteresisOffsetNs:J

    add-long/2addr v1, v9

    cmp-long v1, v1, v11

    if-gez v1, :cond_7

    .line 386
    move-wide v1, v7

    goto :goto_6

    .line 387
    :cond_7
    move-wide/from16 v1, v22

    .line 385
    :goto_6
    return-wide v1
.end method

.method private resetAdjustment()V
    .locals 2

    .line 284
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedFrameIndex:J

    .line 285
    iput-wide v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastAdjustedFrameIndex:J

    .line 286
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastPresentationTimeUs:J

    .line 287
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastVsyncHysteresisOffsetNs:J

    .line 288
    iput-wide v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingVsyncHysteresisOffsetNs:J

    .line 289
    return-void
.end method

.method private updateSurfacePlaybackFrameRate(Z)V
    .locals 3
    .param p1, "forceUpdate"    # Z

    .line 309
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_3

    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_3

    iget v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->changeFrameRateStrategy:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    .line 312
    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    const/4 v0, 0x0

    .line 317
    .local v0, "surfacePlaybackFrameRate":F
    iget-boolean v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->started:Z

    if-eqz v1, :cond_1

    iget v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfaceMediaFrameRate:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_1

    .line 318
    iget v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfaceMediaFrameRate:F

    iget v2, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->playbackSpeed:F

    mul-float v0, v1, v2

    .line 322
    :cond_1
    if-nez p1, :cond_2

    iget v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfacePlaybackFrameRate:F

    cmpl-float v1, v1, v0

    if-nez v1, :cond_2

    .line 323
    return-void

    .line 325
    :cond_2
    iput v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfacePlaybackFrameRate:F

    .line 326
    iget-object v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    invoke-static {v1, v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$Api30;->setSurfaceFrameRate(Landroid/view/Surface;F)V

    .line 327
    return-void

    .line 313
    .end local v0    # "surfacePlaybackFrameRate":F
    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public adjustReleaseTime(JJJJ)J
    .locals 20
    .param p1, "releaseTimeNs"    # J
    .param p3, "presentationTimeUs"    # J
    .param p5, "frameDurationNs"    # J
    .param p7, "frameIndex"    # J

    .line 222
    move-object/from16 v7, p0

    move-wide/from16 v8, p3

    move-wide/from16 v10, p7

    iget-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastPresentationTimeUs:J

    cmp-long v0, v8, v0

    if-eqz v0, :cond_0

    .line 223
    iget-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastAdjustedFrameIndex:J

    iput-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedFrameIndex:J

    .line 224
    iget-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastAdjustedReleaseTimeNs:J

    iput-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedReleaseTimeNs:J

    .line 225
    iget-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastPresentationTimeUs:J

    iput-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedPresentationTimeUs:J

    .line 226
    iget-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingVsyncHysteresisOffsetNs:J

    iput-wide v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastVsyncHysteresisOffsetNs:J

    .line 230
    :cond_0
    move-wide/from16 v0, p1

    .line 232
    .local v0, "adjustedReleaseTimeNs":J
    iget-wide v2, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedFrameIndex:J

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_3

    .line 234
    cmp-long v2, p5, v3

    if-eqz v2, :cond_1

    .line 235
    iget-wide v5, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedFrameIndex:J

    sub-long v5, v10, v5

    mul-long v5, v5, p5

    long-to-float v2, v5

    iget v5, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->playbackSpeed:F

    div-float/2addr v2, v5

    float-to-long v5, v2

    .local v5, "elapsedReleaseTimeSinceLastFrameNs":J
    goto :goto_0

    .line 238
    .end local v5    # "elapsedReleaseTimeSinceLastFrameNs":J
    :cond_1
    iget-wide v5, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedPresentationTimeUs:J

    sub-long v5, v8, v5

    const-wide/16 v12, 0x3e8

    mul-long/2addr v5, v12

    long-to-float v2, v5

    iget v5, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->playbackSpeed:F

    div-float/2addr v2, v5

    float-to-long v5, v2

    .line 241
    .restart local v5    # "elapsedReleaseTimeSinceLastFrameNs":J
    :goto_0
    iget-wide v12, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->lastAdjustedReleaseTimeNs:J

    add-long/2addr v12, v5

    .line 243
    .local v12, "candidateAdjustedReleaseTimeNs":J
    move-wide/from16 v14, p1

    invoke-static {v14, v15, v12, v13}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->adjustmentAllowed(JJ)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 244
    move-wide v0, v12

    goto :goto_2

    .line 246
    :cond_2
    invoke-direct/range {p0 .. p0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->resetAdjustment()V

    goto :goto_1

    .line 232
    .end local v5    # "elapsedReleaseTimeSinceLastFrameNs":J
    .end local v12    # "candidateAdjustedReleaseTimeNs":J
    :cond_3
    move-wide/from16 v14, p1

    .line 249
    :goto_1
    move-wide v12, v0

    .end local v0    # "adjustedReleaseTimeNs":J
    .local v12, "adjustedReleaseTimeNs":J
    :goto_2
    iput-wide v10, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastAdjustedFrameIndex:J

    .line 250
    iput-wide v12, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastAdjustedReleaseTimeNs:J

    .line 251
    iput-wide v8, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->pendingLastPresentationTimeUs:J

    .line 253
    iget-object v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    if-nez v0, :cond_4

    .line 254
    return-wide v12

    .line 256
    :cond_4
    iget-object v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    iget-wide v5, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->sampledVsyncTimeNs:J

    .line 257
    .local v5, "sampledVsyncTimeNs":J
    iget-object v0, v7, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    iget-wide v1, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->vsyncDurationNs:J

    .line 258
    .local v1, "vsyncDurationNs":J
    cmp-long v0, v5, v3

    if-eqz v0, :cond_6

    cmp-long v0, v1, v3

    if-nez v0, :cond_5

    move-wide/from16 v16, v1

    move-wide/from16 v18, v5

    goto :goto_3

    .line 262
    :cond_5
    nop

    .line 263
    move-object/from16 v0, p0

    move-wide/from16 v16, v1

    .end local v1    # "vsyncDurationNs":J
    .local v16, "vsyncDurationNs":J
    move-wide v1, v12

    move-wide v3, v5

    move-wide/from16 v18, v5

    .end local v5    # "sampledVsyncTimeNs":J
    .local v18, "sampledVsyncTimeNs":J
    move-wide/from16 v5, v16

    invoke-direct/range {v0 .. v6}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->findClosestVsyncAndUpdateHysteresis(JJJ)J

    move-result-wide v0

    .line 266
    .local v0, "snappedTimeNs":J
    const-wide/16 v2, 0x50

    mul-long v2, v2, v16

    const-wide/16 v4, 0x64

    div-long/2addr v2, v4

    sub-long v2, v0, v2

    return-wide v2

    .line 258
    .end local v0    # "snappedTimeNs":J
    .end local v16    # "vsyncDurationNs":J
    .end local v18    # "sampledVsyncTimeNs":J
    .restart local v1    # "vsyncDurationNs":J
    .restart local v5    # "sampledVsyncTimeNs":J
    :cond_6
    move-wide/from16 v16, v1

    move-wide/from16 v18, v5

    .line 259
    .end local v1    # "vsyncDurationNs":J
    .end local v5    # "sampledVsyncTimeNs":J
    .restart local v16    # "vsyncDurationNs":J
    .restart local v18    # "sampledVsyncTimeNs":J
    :goto_3
    return-wide v12
.end method

.method public onPlaybackSpeed(F)V
    .locals 1
    .param p1, "playbackSpeed"    # F

    .line 174
    iput p1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->playbackSpeed:F

    .line 175
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->updateSurfacePlaybackFrameRate(Z)V

    .line 176
    return-void
.end method

.method public onPositionReset()V
    .locals 0

    .line 165
    invoke-direct {p0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->resetAdjustment()V

    .line 166
    return-void
.end method

.method public onStarted()V
    .locals 3

    .line 134
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->started:Z

    .line 135
    invoke-direct {p0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->resetAdjustment()V

    .line 136
    iget-boolean v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSamplerBuilt:Z

    if-nez v1, :cond_1

    .line 137
    iget-object v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->context:Landroid/content/Context;

    invoke-static {v1}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->access$000(Landroid/content/Context;)Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    move-result-object v1

    iput-object v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    .line 138
    iget-object v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    if-eqz v1, :cond_0

    .line 139
    iget-object v1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    iget-object v2, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSamplerListener:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;

    iput-object v2, v1, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->listener:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;

    .line 141
    :cond_0
    iput-boolean v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSamplerBuilt:Z

    .line 143
    :cond_1
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    if-eqz v0, :cond_2

    .line 144
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->register()V

    .line 146
    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->updateSurfacePlaybackFrameRate(Z)V

    .line 147
    return-void
.end method

.method public onStopped()V
    .locals 1

    .line 193
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->started:Z

    .line 194
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->unregister()V

    .line 197
    :cond_0
    invoke-direct {p0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->clearSurfaceFrameRate()V

    .line 198
    return-void
.end method

.method public onSurfaceChanged(Landroid/view/Surface;)V
    .locals 1
    .param p1, "surface"    # Landroid/view/Surface;

    .line 155
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    if-ne v0, p1, :cond_0

    .line 156
    return-void

    .line 158
    :cond_0
    invoke-direct {p0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->clearSurfaceFrameRate()V

    .line 159
    iput-object p1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surface:Landroid/view/Surface;

    .line 160
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->updateSurfacePlaybackFrameRate(Z)V

    .line 161
    return-void
.end method

.method public setChangeFrameRateStrategy(I)V
    .locals 1
    .param p1, "changeFrameRateStrategy"    # I

    .line 125
    iget v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->changeFrameRateStrategy:I

    if-ne v0, p1, :cond_0

    .line 126
    return-void

    .line 128
    :cond_0
    iput p1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->changeFrameRateStrategy:I

    .line 129
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->updateSurfacePlaybackFrameRate(Z)V

    .line 130
    return-void
.end method

.method public setSurfaceMediaFrameRate(F)V
    .locals 1
    .param p1, "surfaceMediaFrameRate"    # F

    .line 184
    iget v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfaceMediaFrameRate:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    .line 185
    return-void

    .line 187
    :cond_0
    iput p1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->surfaceMediaFrameRate:F

    .line 188
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->updateSurfacePlaybackFrameRate(Z)V

    .line 189
    return-void
.end method

.method setVSyncSamplerListener(Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;)V
    .locals 1
    .param p1, "listener"    # Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;

    .line 277
    iput-object p1, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSamplerListener:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;

    .line 278
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    if-eqz v0, :cond_0

    .line 279
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    iput-object p1, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->listener:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSamplerListener;

    .line 281
    :cond_0
    return-void
.end method

.method public setVsyncData(JJ)V
    .locals 1
    .param p1, "vsyncSampleTimeNs"    # J
    .param p3, "vsyncDurationNs"    # J

    .line 271
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    iput-wide p1, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->sampledVsyncTimeNs:J

    .line 272
    iget-object v0, p0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper;->vsyncSampler:Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;

    iput-wide p3, v0, Landroidx/media3/exoplayer/video/VideoFrameReleaseHelper$VSyncSampler;->vsyncDurationNs:J

    .line 273
    return-void
.end method
