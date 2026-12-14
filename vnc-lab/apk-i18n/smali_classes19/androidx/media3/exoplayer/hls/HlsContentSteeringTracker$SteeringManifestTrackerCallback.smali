.class Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;
.super Ljava/lang/Object;
.source "HlsContentSteeringTracker.java"

# interfaces
.implements Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SteeringManifestTrackerCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;


# direct methods
.method private constructor <init>(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 325
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
    .param p2, "x1"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$1;

    .line 325
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;-><init>(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)V

    return-void
.end method


# virtual methods
.method public getSteeringQueryParameters()Lcom/google/common/collect/ImmutableMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 329
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$100(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 330
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    .line 332
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$200(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    .line 334
    invoke-static {v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$300(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Landroidx/media3/exoplayer/upstream/BandwidthMeter;

    move-result-object v1

    invoke-interface {v1}, Landroidx/media3/exoplayer/upstream/BandwidthMeter;->getBitrateEstimate()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 330
    const-string v2, "_HLS_pathway"

    const-string v3, "_HLS_throughput"

    invoke-static {v2, v0, v3, v1}, Lcom/google/common/collect/ImmutableMap;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/common/collect/ImmutableMap;

    move-result-object v0

    return-object v0
.end method

.method public onSteeringManifestLoadError(Ljava/io/IOException;Z)V
    .locals 1
    .param p1, "error"    # Ljava/io/IOException;
    .param p2, "canceled"    # Z

    .line 347
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$100(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 348
    if-eqz p2, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$500(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    if-nez v0, :cond_0

    .line 349
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$700(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)V

    .line 351
    :cond_0
    return-void
.end method

.method public onSteeringManifestUpdated(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;)V
    .locals 3
    .param p1, "steeringManifest"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    .line 339
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$100(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 340
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    iget-object v1, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;->pathwayClones:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$400(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Lcom/google/common/collect/ImmutableList;)V

    .line 341
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    iget-object v1, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;->pathwayPriority:Lcom/google/common/collect/ImmutableList;

    invoke-static {v0, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$502(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Lcom/google/common/collect/ImmutableList;)Lcom/google/common/collect/ImmutableList;

    .line 342
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;->this$0:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v0, v1, v2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->access$600(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;J)V

    .line 343
    return-void
.end method
