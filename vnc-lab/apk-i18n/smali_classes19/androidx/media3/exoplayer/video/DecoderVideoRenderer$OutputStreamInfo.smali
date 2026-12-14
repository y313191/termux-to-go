.class final Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;
.super Ljava/lang/Object;
.source "DecoderVideoRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/video/DecoderVideoRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OutputStreamInfo"
.end annotation


# instance fields
.field private durationUs:J

.field private final previousStreamLastBufferTimeUs:J

.field private streamFlags:I

.field private final streamOffsetUs:J


# direct methods
.method private constructor <init>(JJJI)V
    .locals 0
    .param p1, "previousStreamLastBufferTimeUs"    # J
    .param p3, "streamOffsetUs"    # J
    .param p5, "durationUs"    # J
    .param p7, "streamFlags"    # I

    .line 1120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1121
    iput-wide p1, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->previousStreamLastBufferTimeUs:J

    .line 1122
    iput-wide p3, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->streamOffsetUs:J

    .line 1123
    iput-wide p5, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->durationUs:J

    .line 1124
    iput p7, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->streamFlags:I

    .line 1125
    return-void
.end method

.method synthetic constructor <init>(JJJILandroidx/media3/exoplayer/video/DecoderVideoRenderer$1;)V
    .locals 0
    .param p1, "x0"    # J
    .param p3, "x1"    # J
    .param p5, "x2"    # J
    .param p7, "x3"    # I
    .param p8, "x4"    # Landroidx/media3/exoplayer/video/DecoderVideoRenderer$1;

    .line 1109
    invoke-direct/range {p0 .. p7}, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;-><init>(JJJI)V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;

    .line 1109
    iget-wide v0, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->durationUs:J

    return-wide v0
.end method

.method static synthetic access$102(Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;J)J
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;
    .param p1, "x1"    # J

    .line 1109
    iput-wide p1, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->durationUs:J

    return-wide p1
.end method

.method static synthetic access$200(Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;

    .line 1109
    iget-wide v0, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->previousStreamLastBufferTimeUs:J

    return-wide v0
.end method

.method static synthetic access$302(Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;I)I
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;
    .param p1, "x1"    # I

    .line 1109
    iput p1, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->streamFlags:I

    return p1
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;

    .line 1109
    iget-wide v0, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->streamOffsetUs:J

    return-wide v0
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;)Z
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;

    .line 1109
    invoke-direct {p0}, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->isDurationStrict()Z

    move-result v0

    return v0
.end method

.method private isDurationStrict()Z
    .locals 2

    .line 1128
    iget v0, p0, Landroidx/media3/exoplayer/video/DecoderVideoRenderer$OutputStreamInfo;->streamFlags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
