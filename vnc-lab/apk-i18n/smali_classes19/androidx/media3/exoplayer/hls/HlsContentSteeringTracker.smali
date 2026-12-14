.class public final Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
.super Ljava/lang/Object;
.source "HlsContentSteeringTracker.java"

# interfaces
.implements Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;,
        Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;
    }
.end annotation


# static fields
.field private static final PATHWAY_PARAM:Ljava/lang/String; = "_HLS_pathway"

.field private static final THROUGHPUT_PARAM:Ljava/lang/String; = "_HLS_throughput"


# instance fields
.field private final audioRenditionRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final availablePathwayIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final bandwidthMeter:Landroidx/media3/exoplayer/upstream/BandwidthMeter;

.field private final callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

.field private currentPathwayId:Ljava/lang/String;

.field private currentPathwayPriority:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final excludedPathwayIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroidx/media3/common/util/HandlerWrapper;

.field private isActive:Z

.field private final steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

.field private final subtitleRenditionRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final variantRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final videoRenditionRedundantGroups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;Lcom/google/common/base/Supplier;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;Landroidx/media3/exoplayer/upstream/BandwidthMeter;Landroidx/media3/common/util/Clock;)V
    .locals 3
    .param p1, "dataSourceFactory"    # Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;
    .param p3, "playlistTracker"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;
    .param p4, "callback"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;
    .param p5, "bandwidthMeter"    # Landroidx/media3/exoplayer/upstream/BandwidthMeter;
    .param p6, "clock"    # Landroidx/media3/common/util/Clock;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;",
            "Lcom/google/common/base/Supplier<",
            "Landroidx/media3/exoplayer/util/ReleasableExecutor;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;",
            "Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;",
            "Landroidx/media3/exoplayer/upstream/BandwidthMeter;",
            "Landroidx/media3/common/util/Clock;",
            ")V"
        }
    .end annotation

    .line 124
    .local p2, "downloadExecutorSupplier":Lcom/google/common/base/Supplier;, "Lcom/google/common/base/Supplier<Landroidx/media3/exoplayer/util/ReleasableExecutor;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;)V

    invoke-direct {v0, v1, p2}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;-><init>(Landroidx/media3/datasource/DataSource$Factory;Lcom/google/common/base/Supplier;)V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    .line 129
    iput-object p4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    .line 130
    iput-object p5, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->bandwidthMeter:Landroidx/media3/exoplayer/upstream/BandwidthMeter;

    .line 131
    nop

    .line 132
    const/4 v0, 0x0

    invoke-interface {p3, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    iput-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->variantRedundantGroups:Ljava/util/List;

    .line 133
    nop

    .line 134
    const/4 v1, 0x1

    invoke-interface {p3, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iput-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->videoRenditionRedundantGroups:Ljava/util/List;

    .line 135
    nop

    .line 136
    const/4 v2, 0x2

    invoke-interface {p3, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iput-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->audioRenditionRedundantGroups:Ljava/util/List;

    .line 137
    nop

    .line 138
    const/4 v2, 0x3

    invoke-interface {p3, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iput-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->subtitleRenditionRedundantGroups:Ljava/util/List;

    .line 139
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->variantRedundantGroups:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 140
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->variantRedundantGroups:Ljava/util/List;

    .line 141
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    .line 142
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    .line 143
    invoke-static {}, Landroidx/media3/common/util/Util;->getCurrentOrMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p6, v1, v2}, Landroidx/media3/common/util/Clock;->createHandler(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object v1

    iput-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->handler:Landroidx/media3/common/util/HandlerWrapper;

    .line 144
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->variantRedundantGroups:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPathwayId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 145
    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Z
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    .line 50
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    return v0
.end method

.method static synthetic access$200(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    .line 50
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Landroidx/media3/exoplayer/upstream/BandwidthMeter;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    .line 50
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->bandwidthMeter:Landroidx/media3/exoplayer/upstream/BandwidthMeter;

    return-object v0
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Lcom/google/common/collect/ImmutableList;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
    .param p1, "x1"    # Lcom/google/common/collect/ImmutableList;

    .line 50
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClones(Lcom/google/common/collect/ImmutableList;)V

    return-void
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)Lcom/google/common/collect/ImmutableList;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    .line 50
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    return-object v0
.end method

.method static synthetic access$502(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Lcom/google/common/collect/ImmutableList;)Lcom/google/common/collect/ImmutableList;
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
    .param p1, "x1"    # Lcom/google/common/collect/ImmutableList;

    .line 50
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    return-object p1
.end method

.method static synthetic access$600(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;J)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;
    .param p1, "x1"    # J

    .line 50
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayEvaluationAndUpdate(J)V

    return-void
.end method

.method static synthetic access$700(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;

    .line 50
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->stopInternal()V

    return-void
.end method

.method private expireExclusion(Ljava/lang/String;)V
    .locals 2
    .param p1, "pathwayId"    # Ljava/lang/String;

    .line 195
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 196
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 197
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    if-eqz v0, :cond_0

    .line 198
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayEvaluationAndUpdate(J)V

    .line 200
    :cond_0
    return-void
.end method

.method private getUriBuilder(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;)Landroid/net/Uri$Builder;
    .locals 6
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "uriReplacement"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    .line 298
    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->clearQuery()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 299
    .local v0, "newUrlBuilder":Landroid/net/Uri$Builder;
    iget-object v1, p2, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->host:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 300
    iget-object v1, p2, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 303
    :cond_0
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 305
    .local v1, "combinedParams":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {p1}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 306
    .local v3, "existingParamName":Ljava/lang/String;
    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    .end local v3    # "existingParamName":Ljava/lang/String;
    goto :goto_0

    .line 309
    :cond_1
    iget-object v2, p2, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->params:Lcom/google/common/collect/ImmutableMap;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 311
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 312
    .local v3, "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 313
    .end local v3    # "param":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_1

    .line 314
    :cond_2
    return-object v0
.end method

.method static synthetic lambda$new$0(Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;)Landroidx/media3/datasource/DataSource;
    .locals 1
    .param p0, "dataSourceFactory"    # Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;

    .line 127
    const/16 v0, 0x8

    invoke-interface {p0, v0}, Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;->createDataSource(I)Landroidx/media3/datasource/DataSource;

    move-result-object v0

    return-object v0
.end method

.method private notifyOnCurrentPathwayUpdated(Ljava/lang/String;J)V
    .locals 2
    .param p1, "previousPathwayId"    # Ljava/lang/String;
    .param p2, "previousPathwayExcludeDurationMs"    # J

    .line 319
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;->onCurrentPathwayUpdated(Ljava/lang/String;Ljava/lang/String;J)V

    .line 323
    :cond_0
    return-void
.end method

.method private performPathwayClones(Lcom/google/common/collect/ImmutableList;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;",
            ">;)V"
        }
    .end annotation

    .line 227
    .local p1, "pathwayClones":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;>;"
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;

    .line 228
    .local v1, "pathwayClone":Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    iget-object v3, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    iget-object v3, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->id:Ljava/lang/String;

    .line 229
    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 232
    goto :goto_0

    .line 234
    :cond_1
    new-instance v2, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v2}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 235
    .local v2, "newPlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    new-instance v3, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v3}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 236
    .local v3, "basePlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->variantRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v1, v4, v2, v3}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForVariants(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 238
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->videoRenditionRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v1, v4, v2, v3}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 240
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->audioRenditionRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v1, v4, v2, v3}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 242
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->subtitleRenditionRedundantGroups:Ljava/util/List;

    invoke-direct {p0, v1, v4, v2, v3}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V

    .line 244
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    iget-object v5, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->id:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 245
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    if-eqz v4, :cond_2

    .line 246
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->callback:Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;

    iget-object v5, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->id:Ljava/lang/String;

    iget-object v6, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    .line 249
    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v7

    .line 250
    invoke-virtual {v3}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v8

    .line 246
    invoke-interface {v4, v5, v6, v7, v8}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$Callback;->onNewPathwayAvailable(Ljava/lang/String;Ljava/lang/String;Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;)V

    .line 252
    .end local v1    # "pathwayClone":Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;
    .end local v2    # "newPlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    .end local v3    # "basePlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    :cond_2
    goto :goto_0

    .line 253
    :cond_3
    return-void
.end method

.method private performPathwayClonesForRenditions(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V
    .locals 6
    .param p1, "pathwayClone"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 281
    .local p2, "renditionRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local p3, "newPlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    .local p4, "basePlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    iget-object v0, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    iget-object v0, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->perRenditionUris:Lcom/google/common/collect/ImmutableMap;

    .line 282
    .local v0, "perRenditionUris":Lcom/google/common/collect/ImmutableMap;, "Lcom/google/common/collect/ImmutableMap<Ljava/lang/String;Landroid/net/Uri;>;"
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 283
    .local v2, "renditionRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    iget-object v3, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    .line 284
    .local v3, "basePathwayId":Ljava/lang/String;
    invoke-virtual {v2, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getPlaylistUrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/Uri;

    .line 287
    .local v4, "basePlaylistUrl":Landroid/net/Uri;
    iget-object v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lcom/google/common/collect/ImmutableMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 288
    iget-object v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/Uri;

    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/Uri;

    goto :goto_1

    .line 289
    :cond_0
    iget-object v5, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    invoke-direct {p0, v4, v5}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->getUriBuilder(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    :goto_1
    nop

    .line 290
    .local v5, "newPlaylistUrl":Landroid/net/Uri;
    if-eqz v5, :cond_1

    .line 291
    invoke-virtual {p3, v5}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 292
    invoke-virtual {p4, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 294
    .end local v2    # "renditionRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .end local v3    # "basePathwayId":Ljava/lang/String;
    .end local v4    # "basePlaylistUrl":Landroid/net/Uri;
    .end local v5    # "newPlaylistUrl":Landroid/net/Uri;
    :cond_1
    goto :goto_0

    .line 295
    :cond_2
    return-void
.end method

.method private performPathwayClonesForVariants(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;Ljava/util/List;Lcom/google/common/collect/ImmutableList$Builder;Lcom/google/common/collect/ImmutableList$Builder;)V
    .locals 6
    .param p1, "pathwayClone"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/google/common/collect/ImmutableList$Builder<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 260
    .local p2, "variantRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local p3, "newPlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    .local p4, "basePlaylistUrls":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroid/net/Uri;>;"
    iget-object v0, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    iget-object v0, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;->perVariantUris:Lcom/google/common/collect/ImmutableMap;

    .line 261
    .local v0, "perVariantUris":Lcom/google/common/collect/ImmutableMap;, "Lcom/google/common/collect/ImmutableMap<Ljava/lang/String;Landroid/net/Uri;>;"
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 262
    .local v2, "variantRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    iget-object v3, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->baseId:Ljava/lang/String;

    .line 263
    .local v3, "basePathwayId":Ljava/lang/String;
    invoke-virtual {v2, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getPlaylistUrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/Uri;

    .line 266
    .local v4, "basePlaylistUrl":Landroid/net/Uri;
    iget-object v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lcom/google/common/collect/ImmutableMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 267
    iget-object v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->stableId:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/Uri;

    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/Uri;

    goto :goto_1

    .line 268
    :cond_0
    iget-object v5, p1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$PathwayClone;->uriReplacement:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;

    invoke-direct {p0, v4, v5}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->getUriBuilder(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest$UriReplacement;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    :goto_1
    nop

    .line 269
    .local v5, "newPlaylistUrl":Landroid/net/Uri;
    if-eqz v5, :cond_1

    .line 270
    invoke-virtual {p3, v5}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 271
    invoke-virtual {p4, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 273
    .end local v2    # "variantRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .end local v3    # "basePathwayId":Ljava/lang/String;
    .end local v4    # "basePlaylistUrl":Landroid/net/Uri;
    .end local v5    # "newPlaylistUrl":Landroid/net/Uri;
    :cond_1
    goto :goto_0

    .line 274
    :cond_2
    return-void
.end method

.method private performPathwayEvaluationAndUpdate(J)V
    .locals 5
    .param p1, "previousPathwayIdExcludeDurationMs"    # J
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "currentPathwayPriority"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 211
    .local v0, "previousPathwayId":Ljava/lang/String;
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 212
    .local v2, "pathwayId":Ljava/lang/String;
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, p1, v3

    if-eqz v3, :cond_0

    .line 213
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 214
    goto :goto_0

    .line 216
    :cond_0
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 217
    iput-object v2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 218
    goto :goto_1

    .line 220
    .end local v2    # "pathwayId":Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 221
    :cond_2
    :goto_1
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 222
    invoke-direct {p0, v0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->notifyOnCurrentPathwayUpdated(Ljava/lang/String;J)V

    .line 224
    :cond_3
    return-void
.end method

.method private stopInternal()V
    .locals 2

    .line 203
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->stop()V

    .line 204
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->handler:Landroidx/media3/common/util/HandlerWrapper;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroidx/media3/common/util/HandlerWrapper;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 205
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    .line 206
    return-void
.end method


# virtual methods
.method public excludeCurrentPathway(J)Z
    .locals 3
    .param p1, "excludeDurationMs"    # J

    .line 171
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayPriority:Lcom/google/common/collect/ImmutableList;

    if-eqz v0, :cond_0

    .line 172
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 173
    .local v0, "previousPathwayId":Ljava/lang/String;
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->performPathwayEvaluationAndUpdate(J)V

    .line 175
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 176
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->excludedPathwayIds:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 177
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->handler:Landroidx/media3/common/util/HandlerWrapper;

    new-instance v2, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Ljava/lang/String;)V

    invoke-interface {v1, v2, p1, p2}, Landroidx/media3/common/util/HandlerWrapper;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 178
    const/4 v1, 0x1

    return v1

    .line 181
    .end local v0    # "previousPathwayId":Ljava/lang/String;
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isActive()Z
    .locals 1

    .line 186
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    return v0
.end method

.method synthetic lambda$excludeCurrentPathway$1$androidx-media3-exoplayer-hls-HlsContentSteeringTracker(Ljava/lang/String;)V
    .locals 0
    .param p1, "previousPathwayId"    # Ljava/lang/String;

    .line 177
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->expireExclusion(Ljava/lang/String;)V

    return-void
.end method

.method public start(Landroid/net/Uri;Ljava/lang/String;Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;)V
    .locals 3
    .param p1, "initialSteeringManifestUri"    # Landroid/net/Uri;
    .param p2, "initialPathwayId"    # Ljava/lang/String;
    .param p3, "eventDispatcher"    # Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    .line 158
    if-eqz p2, :cond_0

    .line 159
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->availablePathwayIds:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 160
    iput-object p2, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->currentPathwayId:Ljava/lang/String;

    .line 162
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->isActive:Z

    .line 163
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->notifyOnCurrentPathwayUpdated(Ljava/lang/String;J)V

    .line 165
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->steeringManifestTracker:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;

    invoke-direct {v1, p0, v2}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$SteeringManifestTrackerCallback;-><init>(Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker$1;)V

    invoke-virtual {v0, p1, v1, p3}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->start(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;)V

    .line 167
    return-void
.end method

.method public stop()V
    .locals 0

    .line 191
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsContentSteeringTracker;->stopInternal()V

    .line 192
    return-void
.end method
