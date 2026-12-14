.class final Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;
.super Landroidx/media3/exoplayer/source/ForwardingTimeline;
.source "ClippingMediaSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/source/ClippingMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ClippingTimeline"
.end annotation


# instance fields
.field private final durationUs:J

.field private final endUs:J

.field private final isDynamic:Z

.field private final startUs:J


# direct methods
.method public constructor <init>(Landroidx/media3/common/Timeline;JJZ)V
    .locals 9
    .param p1, "timeline"    # Landroidx/media3/common/Timeline;
    .param p2, "startUs"    # J
    .param p4, "endUs"    # J
    .param p6, "allowUnseekableMedia"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/source/ClippingMediaSource$IllegalClippingException;
        }
    .end annotation

    .line 540
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/source/ForwardingTimeline;-><init>(Landroidx/media3/common/Timeline;)V

    .line 541
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p4, v0

    if-eqz v2, :cond_1

    cmp-long v2, p4, p2

    if-ltz v2, :cond_0

    goto :goto_0

    .line 542
    :cond_0
    new-instance v0, Landroidx/media3/exoplayer/source/ClippingMediaSource$IllegalClippingException;

    const/4 v4, 0x2

    move-object v3, v0

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v3 .. v8}, Landroidx/media3/exoplayer/source/ClippingMediaSource$IllegalClippingException;-><init>(IJJ)V

    throw v0

    .line 545
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroidx/media3/common/Timeline;->getPeriodCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_a

    .line 548
    new-instance v2, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v2}, Landroidx/media3/common/Timeline$Window;-><init>()V

    invoke-virtual {p1, v3, v2}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v2

    .line 549
    .local v2, "window":Landroidx/media3/common/Timeline$Window;
    const-wide/16 v5, 0x0

    invoke-static {v5, v6, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 550
    if-nez p6, :cond_3

    iget-boolean v7, v2, Landroidx/media3/common/Timeline$Window;->isPlaceholder:Z

    if-nez v7, :cond_3

    cmp-long v7, p2, v5

    if-eqz v7, :cond_3

    iget-boolean v7, v2, Landroidx/media3/common/Timeline$Window;->isSeekable:Z

    if-eqz v7, :cond_2

    goto :goto_1

    .line 551
    :cond_2
    new-instance v0, Landroidx/media3/exoplayer/source/ClippingMediaSource$IllegalClippingException;

    invoke-direct {v0, v4}, Landroidx/media3/exoplayer/source/ClippingMediaSource$IllegalClippingException;-><init>(I)V

    throw v0

    .line 553
    :cond_3
    :goto_1
    cmp-long v0, p4, v0

    if-nez v0, :cond_4

    iget-wide v0, v2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    goto :goto_2

    :cond_4
    invoke-static {v5, v6, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_2
    move-wide p4, v0

    .line 554
    iget-wide v0, v2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v5

    if-eqz v0, :cond_6

    .line 555
    iget-wide v0, v2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    cmp-long v0, p4, v0

    if-lez v0, :cond_5

    .line 556
    iget-wide p4, v2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    .line 558
    :cond_5
    cmp-long v0, p2, p4

    if-lez v0, :cond_6

    .line 559
    move-wide p2, p4

    .line 562
    :cond_6
    iput-wide p2, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    .line 563
    iput-wide p4, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->endUs:J

    .line 564
    cmp-long v0, p4, v5

    if-nez v0, :cond_7

    move-wide v0, v5

    goto :goto_3

    :cond_7
    sub-long v0, p4, p2

    :goto_3
    iput-wide v0, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    .line 565
    iget-boolean v0, v2, Landroidx/media3/common/Timeline$Window;->isDynamic:Z

    if-eqz v0, :cond_9

    cmp-long v0, p4, v5

    if-eqz v0, :cond_8

    iget-wide v0, v2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    cmp-long v0, v0, v5

    if-eqz v0, :cond_9

    iget-wide v0, v2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    cmp-long v0, p4, v0

    if-nez v0, :cond_9

    :cond_8
    move v3, v4

    :cond_9
    iput-boolean v3, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->isDynamic:Z

    .line 569
    return-void

    .line 546
    .end local v2    # "window":Landroidx/media3/common/Timeline$Window;
    :cond_a
    new-instance v0, Landroidx/media3/exoplayer/source/ClippingMediaSource$IllegalClippingException;

    invoke-direct {v0, v3}, Landroidx/media3/exoplayer/source/ClippingMediaSource$IllegalClippingException;-><init>(I)V

    throw v0
.end method


# virtual methods
.method public getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;
    .locals 15
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Landroidx/media3/common/Timeline$Period;
    .param p3, "setIds"    # Z

    .line 595
    move-object v0, p0

    move-object/from16 v11, p2

    iget-object v1, v0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->timeline:Landroidx/media3/common/Timeline;

    const/4 v2, 0x0

    move/from16 v12, p3

    invoke-virtual {v1, v2, v11, v12}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;

    .line 596
    invoke-virtual/range {p2 .. p2}, Landroidx/media3/common/Timeline$Period;->getPositionInWindowUs()J

    move-result-wide v1

    iget-wide v3, v0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    sub-long v13, v1, v3

    .line 598
    .local v13, "positionInClippedWindowUs":J
    iget-wide v1, v0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    move-wide v5, v3

    goto :goto_0

    :cond_0
    iget-wide v1, v0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    sub-long/2addr v1, v13

    move-wide v5, v1

    .line 599
    .local v5, "periodDurationUs":J
    :goto_0
    iget-object v2, v11, Landroidx/media3/common/Timeline$Period;->id:Ljava/lang/Object;

    iget-object v3, v11, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    sget-object v9, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    iget-boolean v10, v11, Landroidx/media3/common/Timeline$Period;->isPlaceholder:Z

    const/4 v4, 0x0

    move-object/from16 v1, p2

    move-wide v7, v13

    invoke-virtual/range {v1 .. v10}, Landroidx/media3/common/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJLandroidx/media3/common/AdPlaybackState;Z)Landroidx/media3/common/Timeline$Period;

    move-result-object v1

    return-object v1
.end method

.method public getWindow(ILandroidx/media3/common/Timeline$Window;J)Landroidx/media3/common/Timeline$Window;
    .locals 6
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Landroidx/media3/common/Timeline$Window;
    .param p3, "defaultPositionProjectionUs"    # J

    .line 573
    iget-object v0, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->timeline:Landroidx/media3/common/Timeline;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, v3}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;J)Landroidx/media3/common/Timeline$Window;

    .line 574
    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    iget-wide v2, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    add-long/2addr v0, v2

    iput-wide v0, p2, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    .line 575
    iget-wide v0, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->durationUs:J

    iput-wide v0, p2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    .line 576
    iget-boolean v0, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->isDynamic:Z

    iput-boolean v0, p2, Landroidx/media3/common/Timeline$Window;->isDynamic:Z

    .line 577
    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 578
    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    iget-wide v4, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    .line 579
    nop

    .line 580
    iget-wide v0, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->endUs:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    goto :goto_0

    :cond_0
    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    iget-wide v4, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->endUs:J

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_0
    iput-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    .line 581
    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    iget-wide v4, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    sub-long/2addr v0, v4

    iput-wide v0, p2, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    .line 583
    :cond_1
    iget-wide v0, p0, Landroidx/media3/exoplayer/source/ClippingMediaSource$ClippingTimeline;->startUs:J

    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->usToMs(J)J

    move-result-wide v0

    .line 584
    .local v0, "startMs":J
    iget-wide v4, p2, Landroidx/media3/common/Timeline$Window;->presentationStartTimeMs:J

    cmp-long v4, v4, v2

    if-eqz v4, :cond_2

    .line 585
    iget-wide v4, p2, Landroidx/media3/common/Timeline$Window;->presentationStartTimeMs:J

    add-long/2addr v4, v0

    iput-wide v4, p2, Landroidx/media3/common/Timeline$Window;->presentationStartTimeMs:J

    .line 587
    :cond_2
    iget-wide v4, p2, Landroidx/media3/common/Timeline$Window;->windowStartTimeMs:J

    cmp-long v2, v4, v2

    if-eqz v2, :cond_3

    .line 588
    iget-wide v2, p2, Landroidx/media3/common/Timeline$Window;->windowStartTimeMs:J

    add-long/2addr v2, v0

    iput-wide v2, p2, Landroidx/media3/common/Timeline$Window;->windowStartTimeMs:J

    .line 590
    :cond_3
    return-object p2
.end method
