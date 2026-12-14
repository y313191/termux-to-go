.class public final Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;
.super Ljava/lang/Object;
.source "AudioSink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/audio/AudioSink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AudioSinkConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
    }
.end annotation


# instance fields
.field public final format:Landroidx/media3/common/Format;

.field public final mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

.field public final outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

.field public final preferredBufferSizeOverride:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public final timeline:Landroidx/media3/common/Timeline;


# direct methods
.method private constructor <init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)V
    .locals 1
    .param p1, "builder"    # Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    invoke-static {p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->access$000(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Landroidx/media3/common/Format;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->format:Landroidx/media3/common/Format;

    .line 223
    invoke-static {p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->access$100(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->preferredBufferSizeOverride:I

    .line 224
    invoke-static {p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->access$200(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Lcom/google/common/primitives/ImmutableIntArray;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    .line 225
    invoke-static {p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->access$300(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Landroidx/media3/common/Timeline;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->timeline:Landroidx/media3/common/Timeline;

    .line 226
    invoke-static {p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;->access$400(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    .line 227
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;Landroidx/media3/exoplayer/audio/AudioSink$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
    .param p2, "x1"    # Landroidx/media3/exoplayer/audio/AudioSink$1;

    .line 181
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;-><init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;)V

    return-void
.end method


# virtual methods
.method public buildUpon()Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;
    .locals 2

    .line 231
    new-instance v0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig$Builder;-><init>(Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;Landroidx/media3/exoplayer/audio/AudioSink$1;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 236
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 237
    return v0

    .line 239
    :cond_0
    instance-of v1, p1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 240
    return v2

    .line 242
    :cond_1
    move-object v1, p1

    check-cast v1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;

    .line 243
    .local v1, "that":Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;
    iget v3, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->preferredBufferSizeOverride:I

    iget v4, v1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->preferredBufferSizeOverride:I

    if-ne v3, v4, :cond_2

    iget-object v3, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->format:Landroidx/media3/common/Format;

    iget-object v4, v1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->format:Landroidx/media3/common/Format;

    .line 244
    invoke-virtual {v3, v4}, Landroidx/media3/common/Format;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    iget-object v4, v1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    .line 245
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->timeline:Landroidx/media3/common/Timeline;

    iget-object v4, v1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->timeline:Landroidx/media3/common/Timeline;

    .line 246
    invoke-virtual {v3, v4}, Landroidx/media3/common/Timeline;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    iget-object v4, v1, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    .line 247
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    .line 243
    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 4

    .line 252
    iget-object v0, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->format:Landroidx/media3/common/Format;

    invoke-virtual {v0}, Landroidx/media3/common/Format;->hashCode()I

    move-result v0

    .line 253
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->preferredBufferSizeOverride:I

    add-int/2addr v1, v2

    .line 254
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->outputChannelMapping:Lcom/google/common/primitives/ImmutableIntArray;

    invoke-virtual {v2}, Lcom/google/common/primitives/ImmutableIntArray;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    .line 255
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v2}, Landroidx/media3/common/Timeline;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 256
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Landroidx/media3/exoplayer/audio/AudioSink$AudioSinkConfig;->mediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;

    invoke-virtual {v2}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v0, v3

    .line 257
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method
