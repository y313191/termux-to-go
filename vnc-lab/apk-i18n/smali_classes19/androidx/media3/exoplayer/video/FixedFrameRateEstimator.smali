.class public final Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;
.super Ljava/lang/Object;
.source "FixedFrameRateEstimator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;,
        Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;
    }
.end annotation


# static fields
.field public static final CONSECUTIVE_MATCHING_FRAME_DURATIONS_FOR_SYNC:I = 0xf

.field static final MAX_MATCHING_FRAME_DIFFERENCE_NS:J = 0xf4240L

.field private static final MINIMUM_FRAMES_WITHOUT_SYNC_TO_CLEAR_FRAME_RATE_ESTIMATE:I = 0x1e

.field private static final MINIMUM_MATCHING_FRAME_DURATION_FOR_HIGH_CONFIDENCE_NS:J = 0x12a05f200L

.field private static final MINIMUM_MEDIA_FRAME_RATE_CHANGE_FOR_UPDATE_HIGH_CONFIDENCE:F = 0.1f

.field private static final MINIMUM_MEDIA_FRAME_RATE_CHANGE_FOR_UPDATE_LOW_CONFIDENCE:F = 1.0f


# instance fields
.field private candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

.field private candidateMatcherActive:Z

.field private currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

.field private formatFrameRate:F

.field private frameIndex:J

.field private frameRateEstimate:F

.field private framesWithoutSyncCount:I

.field private lastFramePresentationTimeNs:J

.field private final listener:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;)V
    .locals 2
    .param p1, "listener"    # Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->listener:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;

    .line 77
    new-instance v0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-direct {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    .line 78
    new-instance v0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-direct {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    .line 79
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->lastFramePresentationTimeNs:J

    .line 80
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->formatFrameRate:F

    .line 81
    iput v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameRateEstimate:F

    .line 82
    return-void
.end method

.method private updateReportedFrameRate()V
    .locals 8

    .line 100
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->isSynced()Z

    move-result v0

    .line 102
    .local v0, "synced":Z
    if-eqz v0, :cond_0

    .line 103
    iget-object v1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v1}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->getFrameDurationNs()J

    move-result-wide v1

    long-to-double v1, v1

    const-wide v3, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v3, v1

    double-to-float v1, v3

    goto :goto_0

    .line 104
    :cond_0
    iget v1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->formatFrameRate:F

    :goto_0
    nop

    .line 105
    .local v1, "candidateFrameRate":F
    iget v2, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameRateEstimate:F

    cmpl-float v2, v1, v2

    if-nez v2, :cond_1

    .line 106
    return-void

    .line 110
    :cond_1
    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v3, v1, v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_5

    iget v3, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameRateEstimate:F

    cmpl-float v3, v3, v2

    if-eqz v3, :cond_5

    .line 111
    if-eqz v0, :cond_2

    iget-object v2, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    .line 113
    invoke-virtual {v2}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->getMatchingFrameDurationSumNs()J

    move-result-wide v2

    const-wide v6, 0x12a05f200L

    cmp-long v2, v2, v6

    if-ltz v2, :cond_2

    move v2, v4

    goto :goto_1

    :cond_2
    move v2, v5

    .line 116
    .local v2, "candidateIsHighConfidence":Z
    :goto_1
    if-eqz v2, :cond_3

    .line 117
    const v3, 0x3dcccccd    # 0.1f

    goto :goto_2

    .line 118
    :cond_3
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_2
    nop

    .line 119
    .local v3, "minimumChangeForUpdate":F
    iget v6, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameRateEstimate:F

    sub-float v6, v1, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v6, v6, v3

    if-ltz v6, :cond_4

    goto :goto_3

    :cond_4
    move v4, v5

    :goto_3
    move v2, v4

    .line 120
    .end local v3    # "minimumChangeForUpdate":F
    .local v2, "shouldUpdate":Z
    goto :goto_5

    .end local v2    # "shouldUpdate":Z
    :cond_5
    cmpl-float v2, v1, v2

    if-eqz v2, :cond_6

    .line 121
    const/4 v2, 0x1

    .restart local v2    # "shouldUpdate":Z
    goto :goto_5

    .line 123
    .end local v2    # "shouldUpdate":Z
    :cond_6
    iget v2, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->framesWithoutSyncCount:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_7

    goto :goto_4

    :cond_7
    move v4, v5

    :goto_4
    move v2, v4

    .line 127
    .restart local v2    # "shouldUpdate":Z
    :goto_5
    if-eqz v2, :cond_8

    .line 128
    iput v1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameRateEstimate:F

    .line 129
    iget-object v3, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->listener:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;

    iget v4, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameRateEstimate:F

    invoke-interface {v3, v4}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;->onFrameRateEstimateChanged(F)V

    .line 131
    :cond_8
    return-void
.end method


# virtual methods
.method public getFrameDurationNs()J
    .locals 2

    .line 175
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->isSynced()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->getFrameDurationNs()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    :goto_0
    return-wide v0
.end method

.method public getFrameIndex()J
    .locals 2

    .line 183
    iget-wide v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameIndex:J

    return-wide v0
.end method

.method public onFormatChanged(F)V
    .locals 3
    .param p1, "formatFrameRate"    # F

    .line 90
    iput p1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->formatFrameRate:F

    .line 91
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->reset()V

    .line 92
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->reset()V

    .line 93
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcherActive:Z

    .line 94
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->lastFramePresentationTimeNs:J

    .line 95
    iput v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->framesWithoutSyncCount:I

    .line 96
    invoke-direct {p0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->updateReportedFrameRate()V

    .line 97
    return-void
.end method

.method public onNextFrame(J)V
    .locals 7
    .param p1, "framePresentationTimeNs"    # J

    .line 139
    iget-wide v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->lastFramePresentationTimeNs:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    .line 140
    return-void

    .line 142
    :cond_0
    iget-wide v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameIndex:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->frameIndex:J

    .line 143
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->onNextFrame(J)V

    .line 144
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->isSynced()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 145
    iput-boolean v2, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcherActive:Z

    goto :goto_0

    .line 146
    :cond_1
    iget-wide v3, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->lastFramePresentationTimeNs:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v3, v5

    if-eqz v0, :cond_4

    .line 147
    iget-boolean v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcherActive:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->isLastFrameOutlier()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 150
    :cond_2
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->reset()V

    .line 151
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    iget-wide v3, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->lastFramePresentationTimeNs:J

    invoke-virtual {v0, v3, v4}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->onNextFrame(J)V

    .line 153
    :cond_3
    iput-boolean v1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcherActive:Z

    .line 154
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->onNextFrame(J)V

    .line 156
    :cond_4
    :goto_0
    iget-boolean v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcherActive:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->isSynced()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 159
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    .line 160
    .local v0, "previousMatcher":Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;
    iget-object v3, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    iput-object v3, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    .line 161
    iput-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    .line 162
    iput-boolean v2, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->candidateMatcherActive:Z

    .line 164
    .end local v0    # "previousMatcher":Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;
    :cond_5
    iput-wide p1, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->lastFramePresentationTimeNs:J

    .line 165
    iget-object v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->currentMatcher:Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Matcher;->isSynced()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_1

    :cond_6
    iget v0, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->framesWithoutSyncCount:I

    add-int/lit8 v2, v0, 0x1

    :goto_1
    iput v2, p0, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->framesWithoutSyncCount:I

    .line 166
    invoke-direct {p0}, Landroidx/media3/exoplayer/video/FixedFrameRateEstimator;->updateReportedFrameRate()V

    .line 167
    return-void
.end method
