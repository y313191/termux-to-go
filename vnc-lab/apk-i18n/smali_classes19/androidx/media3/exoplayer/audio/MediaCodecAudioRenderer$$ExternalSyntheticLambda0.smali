.class public final synthetic Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/ThrowingRunnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;

.field public final synthetic f$1:Ljava/nio/ByteBuffer;

.field public final synthetic f$2:J

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;Ljava/nio/ByteBuffer;JI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;

    iput-object p2, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$1:Ljava/nio/ByteBuffer;

    iput-wide p3, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$2:J

    iput p5, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;

    iget-object v1, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$1:Ljava/nio/ByteBuffer;

    iget-wide v2, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$2:J

    iget v4, p0, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer$$ExternalSyntheticLambda0;->f$3:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;->lambda$processOutputBuffer$0$androidx-media3-exoplayer-audio-MediaCodecAudioRenderer(Ljava/nio/ByteBuffer;JI)V

    return-void
.end method
