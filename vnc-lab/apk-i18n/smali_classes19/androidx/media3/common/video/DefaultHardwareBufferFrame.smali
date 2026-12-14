.class public final Landroidx/media3/common/video/DefaultHardwareBufferFrame;
.super Ljava/lang/Object;
.source "DefaultHardwareBufferFrame.java"

# interfaces
.implements Landroidx/media3/common/video/HardwareBufferFrame;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;
    }
.end annotation


# instance fields
.field private final contentTimeUs:J

.field private final format:Landroidx/media3/common/Format;

.field private final hardwareBuffer:Landroid/hardware/HardwareBuffer;

.field private final internalImage:Ljava/lang/Object;

.field private final metadata:Lcom/google/common/collect/ImmutableMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;)V
    .locals 2
    .param p1, "builder"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    invoke-static {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->access$600(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;)Landroid/hardware/HardwareBuffer;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    .line 104
    invoke-static {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->access$700(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;)Landroidx/media3/common/Format;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->format:Landroidx/media3/common/Format;

    .line 105
    invoke-static {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->access$800(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;)Lcom/google/common/collect/ImmutableMap;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->metadata:Lcom/google/common/collect/ImmutableMap;

    .line 106
    invoke-static {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->access$900(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->contentTimeUs:J

    .line 107
    invoke-static {p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;->access$1000(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->internalImage:Ljava/lang/Object;

    .line 108
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;Landroidx/media3/common/video/DefaultHardwareBufferFrame$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;
    .param p2, "x1"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame$1;

    .line 31
    invoke-direct {p0, p1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame;-><init>(Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;)V

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)Landroid/hardware/HardwareBuffer;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    .line 31
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    return-object v0
.end method

.method static synthetic access$100(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)Landroidx/media3/common/Format;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    .line 31
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->format:Landroidx/media3/common/Format;

    return-object v0
.end method

.method static synthetic access$200(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)Lcom/google/common/collect/ImmutableMap;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    .line 31
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->metadata:Lcom/google/common/collect/ImmutableMap;

    return-object v0
.end method

.method static synthetic access$300(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    .line 31
    iget-wide v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->contentTimeUs:J

    return-wide v0
.end method

.method static synthetic access$400(Landroidx/media3/common/video/DefaultHardwareBufferFrame;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/common/video/DefaultHardwareBufferFrame;

    .line 31
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->internalImage:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public buildUpon()Landroidx/media3/common/video/HardwareBufferFrame$Builder;
    .locals 2

    .line 133
    new-instance v0, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/common/video/DefaultHardwareBufferFrame$Builder;-><init>(Landroidx/media3/common/video/DefaultHardwareBufferFrame;Landroidx/media3/common/video/DefaultHardwareBufferFrame$1;)V

    return-object v0
.end method

.method public getContentTimeUs()J
    .locals 2

    .line 122
    iget-wide v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->contentTimeUs:J

    return-wide v0
.end method

.method public getFormat()Landroidx/media3/common/Format;
    .locals 1

    .line 112
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->format:Landroidx/media3/common/Format;

    return-object v0
.end method

.method public getHardwareBuffer()Landroid/hardware/HardwareBuffer;
    .locals 1

    .line 128
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->hardwareBuffer:Landroid/hardware/HardwareBuffer;

    return-object v0
.end method

.method public getInternalImage()Ljava/lang/Object;
    .locals 1

    .line 138
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->internalImage:Ljava/lang/Object;

    return-object v0
.end method

.method public getMetadata()Lcom/google/common/collect/ImmutableMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 117
    iget-object v0, p0, Landroidx/media3/common/video/DefaultHardwareBufferFrame;->metadata:Lcom/google/common/collect/ImmutableMap;

    return-object v0
.end method
