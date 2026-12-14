.class public final synthetic Landroidx/media3/exoplayer/video/DefaultVideoSink$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/exoplayer/video/FixedFrameRateEstimator$Listener;


# instance fields
.field public final synthetic f$0:Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/video/DefaultVideoSink$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;

    return-void
.end method


# virtual methods
.method public final onFrameRateEstimateChanged(F)V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/exoplayer/video/DefaultVideoSink$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;

    invoke-static {v0, p1}, Landroidx/media3/exoplayer/video/DefaultVideoSink;->lambda$new$0(Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;F)V

    return-void
.end method
