.class public final Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;
.super Ljava/lang/Object;
.source "AudioProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private periodUid:Ljava/lang/Object;

.field private positionOffsetUs:J

.field private timeline:Landroidx/media3/common/Timeline;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->positionOffsetUs:J

    .line 151
    sget-object v0, Landroidx/media3/common/Timeline;->EMPTY:Landroidx/media3/common/Timeline;

    iput-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->timeline:Landroidx/media3/common/Timeline;

    .line 152
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->periodUid:Ljava/lang/Object;

    .line 153
    return-void
.end method

.method private constructor <init>(Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;)V
    .locals 2
    .param p1, "streamMetadata"    # Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    iget-wide v0, p1, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;->positionOffsetUs:J

    iput-wide v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->positionOffsetUs:J

    .line 157
    iget-object v0, p1, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;->timeline:Landroidx/media3/common/Timeline;

    iput-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->timeline:Landroidx/media3/common/Timeline;

    .line 158
    iget-object v0, p1, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;->periodUid:Ljava/lang/Object;

    iput-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->periodUid:Ljava/lang/Object;

    .line 159
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;Landroidx/media3/common/audio/AudioProcessor$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;
    .param p2, "x1"    # Landroidx/media3/common/audio/AudioProcessor$1;

    .line 143
    invoke-direct {p0, p1}, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;-><init>(Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;)V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;

    .line 143
    iget-wide v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->positionOffsetUs:J

    return-wide v0
.end method

.method static synthetic access$200(Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;)Landroidx/media3/common/Timeline;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;

    .line 143
    iget-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->timeline:Landroidx/media3/common/Timeline;

    return-object v0
.end method

.method static synthetic access$300(Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;

    .line 143
    iget-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->periodUid:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public build()Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;
    .locals 2

    .line 211
    iget-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->timeline:Landroidx/media3/common/Timeline;

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->periodUid:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 212
    iget-object v0, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->timeline:Landroidx/media3/common/Timeline;

    iget-object v1, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 214
    :cond_1
    new-instance v0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata;-><init>(Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;Landroidx/media3/common/audio/AudioProcessor$1;)V

    return-object v0
.end method

.method public setPeriodUid(Ljava/lang/Object;)Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;
    .locals 0
    .param p1, "periodUid"    # Ljava/lang/Object;

    .line 205
    iput-object p1, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->periodUid:Ljava/lang/Object;

    .line 206
    return-object p0
.end method

.method public setPositionOffsetUs(J)Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;
    .locals 0
    .param p1, "positionOffsetUs"    # J

    .line 176
    iput-wide p1, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->positionOffsetUs:J

    .line 177
    return-object p0
.end method

.method public setTimeline(Landroidx/media3/common/Timeline;)Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;
    .locals 0
    .param p1, "timeline"    # Landroidx/media3/common/Timeline;

    .line 188
    iput-object p1, p0, Landroidx/media3/common/audio/AudioProcessor$StreamMetadata$Builder;->timeline:Landroidx/media3/common/Timeline;

    .line 189
    return-object p0
.end method
