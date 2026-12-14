.class public final Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
.super Ljava/lang/Object;
.source "HlsInterstitialsAdsLoader.java"

# interfaces
.implements Landroidx/media3/exoplayer/source/ads/AdsLoader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$LoaderCallback;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceFactory;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Asset;,
        Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetList;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HlsInterstitiaAdsLoader"

.field private static final TARGET_DURATION_MULTIPLIER:I = 0x3


# instance fields
.field private final adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

.field private final dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

.field private final handler:Landroid/os/Handler;

.field private isReleased:Z

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private loader:Landroidx/media3/exoplayer/upstream/Loader;

.field private pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

.field private player:Landroidx/media3/exoplayer/ExoPlayer;

.field private final playerListener:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;

.field private final resumptionStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Landroidx/media3/common/AdPlaybackState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 574
    new-instance v0, Landroidx/media3/datasource/DefaultDataSource$Factory;

    invoke-direct {v0, p1}, Landroidx/media3/datasource/DefaultDataSource$Factory;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 575
    return-void
.end method

.method public constructor <init>(Landroidx/media3/datasource/DataSource$Factory;)V
    .locals 2
    .param p1, "dataSourceFactory"    # Landroidx/media3/datasource/DataSource$Factory;

    .line 582
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 583
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

    .line 584
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$1;)V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->playerListener:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;

    .line 585
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-direct {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    .line 586
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    .line 587
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->listeners:Ljava/util/List;

    .line 588
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Looper;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->handler:Landroid/os/Handler;

    .line 589
    return-void
.end method

.method static synthetic access$1500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    .line 122
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/ExoPlayer;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    .line 122
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    return-object v0
.end method

.method static synthetic access$1700(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    .line 122
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    return-object v0
.end method

.method static synthetic access$1800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/common/util/Consumer;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
    .param p1, "x1"    # Landroidx/media3/common/util/Consumer;

    .line 122
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyListeners(Landroidx/media3/common/util/Consumer;)V

    return-void
.end method

.method static synthetic access$1900(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
    .param p1, "x1"    # Ljava/lang/Object;
    .param p2, "x2"    # Landroidx/media3/common/AdPlaybackState;

    .line 122
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$2100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    .line 122
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->cancelPendingAssetListResolutionMessage()V

    return-void
.end method

.method static synthetic access$2200(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;JLandroidx/media3/common/Timeline;I)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
    .param p1, "x1"    # J
    .param p3, "x2"    # Landroidx/media3/common/Timeline;
    .param p4, "x3"    # I

    .line 122
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getUnresolvedAssetListWindowPositionForContentPositionUs(JLandroidx/media3/common/Timeline;I)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$2300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;Landroidx/media3/common/Timeline;IJJ)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
    .param p1, "x1"    # Ljava/lang/Object;
    .param p2, "x2"    # Landroidx/media3/common/Timeline;
    .param p3, "x3"    # I
    .param p4, "x4"    # J
    .param p6, "x5"    # J

    .line 122
    invoke-direct/range {p0 .. p7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->maybeExecuteOrSetNextAssetListResolutionMessage(Ljava/lang/Object;Landroidx/media3/common/Timeline;IJJ)V

    return-void
.end method

.method static synthetic access$2700(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;II)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
    .param p1, "x1"    # Ljava/lang/Object;
    .param p2, "x2"    # I
    .param p3, "x3"    # I

    .line 122
    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyAssetResolutionFailed(Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic access$3000(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;JILandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
    .param p1, "x1"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p2, "x2"    # J
    .param p4, "x3"    # I
    .param p5, "x4"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p6, "x5"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 122
    invoke-direct/range {p0 .. p6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getResumeOffsetUsOrDeferSnapInResolution(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;JILandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)J

    move-result-wide v0

    return-wide v0
.end method

.method private cancelPendingAssetListResolutionMessage()V
    .locals 1

    .line 1492
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

    if-eqz v0, :cond_0

    .line 1493
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/PlayerMessage;->cancel()Landroidx/media3/exoplayer/PlayerMessage;

    .line 1494
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

    .line 1496
    :cond_0
    return-void
.end method

.method private filterAndSortWithResolvedStartPositions(Lcom/google/common/collect/ImmutableList;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JZ)Landroid/util/LongSparseArray;
    .locals 6
    .param p2, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p3, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p4, "windowDefaultPositionUs"    # J
    .param p6, "isLive"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;",
            ">;",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;",
            "JZ)",
            "Landroid/util/LongSparseArray<",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;",
            ">;>;"
        }
    .end annotation

    .line 1702
    .local p1, "interstitials":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    .line 1703
    .local v0, "filteredInterstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1704
    invoke-virtual {p1, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    .line 1705
    .local v2, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    invoke-static {p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$1100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/util/Set;

    move-result-object v3

    iget-object v4, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    if-eqz p6, :cond_0

    iget-object v3, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->cue:Ljava/util/List;

    .line 1706
    const-string v4, "POST"

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1707
    goto :goto_2

    .line 1709
    :cond_0
    nop

    .line 1710
    invoke-static {v2, p3, p4, p5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialStartTimeUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;J)J

    move-result-wide v3

    .line 1712
    .local v3, "resolvedStartTimeUs":J
    invoke-virtual {v0, v3, v4}, Landroid/util/LongSparseArray;->indexOfKey(J)I

    move-result v5

    if-gez v5, :cond_1

    .line 1713
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    goto :goto_1

    .line 1714
    :cond_1
    invoke-virtual {v0, v3, v4}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    :goto_1
    nop

    .line 1715
    .local v5, "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    invoke-virtual {v0, v3, v4, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 1716
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1703
    .end local v2    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .end local v3    # "resolvedStartTimeUs":J
    .end local v5    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1718
    .end local v1    # "i":I
    :cond_3
    return-object v0
.end method

.method private getAdPlaybackState()Landroidx/media3/common/AdPlaybackState;
    .locals 7

    .line 1145
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1146
    return-object v1

    .line 1148
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1149
    .local v0, "player":Landroidx/media3/common/Player;
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v2

    .line 1150
    .local v2, "timeline":Landroidx/media3/common/Timeline;
    invoke-virtual {v2}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1151
    return-object v1

    .line 1153
    :cond_1
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentPeriodIndex()I

    move-result v3

    .line 1154
    .local v3, "periodIndex":I
    new-instance v4, Landroidx/media3/common/Timeline$Period;

    invoke-direct {v4}, Landroidx/media3/common/Timeline$Period;-><init>()V

    invoke-virtual {v2, v3, v4}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    move-result-object v4

    .line 1156
    .local v4, "period":Landroidx/media3/common/Timeline$Period;
    iget-object v5, v4, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    iget-object v5, v5, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    if-eqz v5, :cond_2

    .line 1157
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    iget-object v6, v4, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    iget-object v6, v6, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v5

    goto :goto_0

    .line 1158
    :cond_2
    move-object v5, v1

    :goto_0
    nop

    .line 1159
    .local v5, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v5, :cond_3

    invoke-static {v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    :cond_3
    return-object v1
.end method

.method static getClosestSegmentBoundaryUs(JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)J
    .locals 12
    .param p0, "unixTimeUs"    # J
    .param p2, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 1992
    iget-wide v0, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    sub-long v0, p0, v0

    .line 1993
    .local v0, "positionInPlaylistUs":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_6

    iget-object v2, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 1995
    :cond_0
    iget-wide v2, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    .line 1996
    iget-wide v2, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v4, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long/2addr v2, v4

    return-wide v2

    .line 2000
    :cond_1
    const/4 v2, 0x0

    .line 2001
    .local v2, "left":I
    iget-object v3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 2002
    .local v3, "right":I
    const/4 v4, 0x0

    .line 2004
    .local v4, "closestIndex":I
    :goto_0
    if-gt v2, v3, :cond_4

    .line 2005
    sub-int v5, v3, v2

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v2

    .line 2006
    .local v5, "mid":I
    iget-object v6, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 2007
    .local v6, "midSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    iget-wide v7, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    .line 2008
    .local v7, "segmentStart":J
    iget-wide v9, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->durationUs:J

    add-long/2addr v9, v7

    .line 2010
    .local v9, "segmentEnd":J
    cmp-long v11, v0, v7

    if-ltz v11, :cond_2

    cmp-long v11, v0, v9

    if-gtz v11, :cond_2

    .line 2012
    move v4, v5

    .line 2013
    goto :goto_2

    .line 2014
    :cond_2
    cmp-long v11, v0, v7

    if-gez v11, :cond_3

    .line 2015
    move v4, v5

    .line 2016
    add-int/lit8 v3, v5, -0x1

    goto :goto_1

    .line 2018
    :cond_3
    move v4, v5

    .line 2019
    add-int/lit8 v2, v5, 0x1

    .line 2021
    .end local v5    # "mid":I
    .end local v6    # "midSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .end local v7    # "segmentStart":J
    .end local v9    # "segmentEnd":J
    :goto_1
    goto :goto_0

    .line 2023
    :cond_4
    :goto_2
    iget-object v5, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 2025
    .local v5, "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    iget-wide v6, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    sub-long v6, v0, v6

    iget-wide v8, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    iget-wide v10, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->durationUs:J

    add-long/2addr v8, v10

    sub-long v8, v0, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-gez v6, :cond_5

    .line 2026
    iget-wide v6, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v8, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    add-long/2addr v6, v8

    goto :goto_3

    .line 2027
    :cond_5
    iget-wide v6, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v8, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    add-long/2addr v6, v8

    iget-wide v8, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->durationUs:J

    add-long/2addr v6, v8

    .line 2024
    :goto_3
    return-wide v6

    .line 1994
    .end local v2    # "left":I
    .end local v3    # "right":I
    .end local v4    # "closestIndex":I
    .end local v5    # "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    :cond_6
    :goto_4
    iget-wide v2, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    return-wide v2
.end method

.method private static getInterstitialById(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .locals 3
    .param p0, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p1, "interstitialId"    # Ljava/lang/String;

    .line 1980
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->interstitials:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1981
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->interstitials:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v1, v0}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    .line 1982
    .local v1, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    iget-object v2, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1983
    return-object v1

    .line 1980
    .end local v1    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1986
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getLoader()Landroidx/media3/exoplayer/upstream/Loader;
    .locals 2

    .line 1526
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    if-nez v0, :cond_0

    .line 1527
    new-instance v0, Landroidx/media3/exoplayer/upstream/Loader;

    const-string v1, "HLS-interstitials"

    invoke-direct {v0, v1}, Landroidx/media3/exoplayer/upstream/Loader;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    .line 1529
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    return-object v0
.end method

.method private static getLowestValidAdGroupInsertionIndex(Landroidx/media3/common/AdPlaybackState;)I
    .locals 5
    .param p0, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;

    .line 1900
    iget v0, p0, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    add-int/lit8 v0, v0, -0x1

    .line 1901
    .local v0, "adGroupIndex":I
    :goto_0
    iget v1, p0, Landroidx/media3/common/AdPlaybackState;->removedAdGroupCount:I

    if-lt v0, v1, :cond_2

    .line 1903
    invoke-virtual {p0, v0}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v1

    iget-object v1, v1, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget v4, v1, v3

    .line 1904
    .local v4, "state":I
    if-eqz v4, :cond_0

    .line 1905
    add-int/lit8 v1, v0, 0x1

    return v1

    .line 1903
    .end local v4    # "state":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1902
    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1910
    .end local v0    # "adGroupIndex":I
    :cond_2
    iget v0, p0, Landroidx/media3/common/AdPlaybackState;->removedAdGroupCount:I

    return v0
.end method

.method private getNextAssetResolution(Ljava/lang/Object;J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;
    .locals 9
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "periodPositionUs"    # J

    .line 1471
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 1472
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1473
    return-object v1

    .line 1475
    :cond_0
    invoke-virtual {v0, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->getNextUnresolvedAssetListData(J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    move-result-object v2

    .line 1476
    .local v2, "assetListData":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;
    if-eqz v2, :cond_1

    .line 1477
    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;

    .line 1478
    invoke-static {v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$900(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)J

    move-result-wide v4

    .line 1479
    invoke-static {v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$1000(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)J

    move-result-wide v6

    new-instance v8, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda5;

    invoke-direct {v8, p0, v0, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)V

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;-><init>(JJLjava/lang/Runnable;)V

    .line 1477
    return-object v1

    .line 1488
    :cond_1
    return-object v1
.end method

.method private getResumeOffsetUsOrDeferSnapInResolution(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;JILandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)J
    .locals 8
    .param p1, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p2, "interstitialDurationUs"    # J
    .param p4, "adGroupIndex"    # I
    .param p5, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p6, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 1882
    iget-wide v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 1883
    iget-wide v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    return-wide v0

    .line 1885
    :cond_0
    cmp-long v0, p2, v2

    if-eqz v0, :cond_1

    move-wide v0, p2

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    .line 1886
    .local v0, "resumeOffsetUs":J
    :goto_0
    iget-object v2, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->snapTypes:Lcom/google/common/collect/ImmutableList;

    const-string v3, "IN"

    invoke-virtual {v2, v3}, Lcom/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1887
    iget-wide v2, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->startDateUnixUs:J

    add-long/2addr v2, v0

    .line 1888
    .local v2, "resumeTimeUs":J
    iget-wide v4, p5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v6, p5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long/2addr v4, v6

    cmp-long v4, v2, v4

    if-gez v4, :cond_2

    .line 1889
    nop

    .line 1890
    invoke-static {p1, p2, p3, p5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialResumeOffsetUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)J

    move-result-wide v0

    goto :goto_1

    .line 1893
    :cond_2
    invoke-virtual {p6, v2, v3, p4, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->addPendingSnapInResolution(JILandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;)V

    .line 1896
    .end local v2    # "resumeTimeUs":J
    :cond_3
    :goto_1
    return-wide v0
.end method

.method private getUnresolvedAssetListWindowPositionForContentPositionUs(JLandroidx/media3/common/Timeline;I)J
    .locals 16
    .param p1, "contentPositionUs"    # J
    .param p3, "timeline"    # Landroidx/media3/common/Timeline;
    .param p4, "periodIndex"    # I

    .line 1500
    move-object/from16 v0, p3

    new-instance v1, Landroidx/media3/common/Timeline$Period;

    invoke-direct {v1}, Landroidx/media3/common/Timeline$Period;-><init>()V

    move/from16 v2, p4

    invoke-virtual {v0, v2, v1}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    move-result-object v1

    .line 1501
    .local v1, "period":Landroidx/media3/common/Timeline$Period;
    iget-wide v3, v1, Landroidx/media3/common/Timeline$Period;->positionInWindowUs:J

    sub-long v3, p1, v3

    .line 1502
    .local v3, "periodPositionUs":J
    iget-object v5, v1, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    .line 1503
    .local v5, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    iget-object v6, v5, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v6, :cond_0

    .line 1504
    return-wide v7

    .line 1506
    :cond_0
    invoke-virtual {v5, v3, v4, v7, v8}, Landroidx/media3/common/AdPlaybackState;->getAdGroupIndexForPositionUs(JJ)I

    move-result v6

    .line 1507
    .local v6, "adGroupIndex":I
    const/4 v9, -0x1

    if-eq v6, v9, :cond_1

    .line 1509
    invoke-virtual {v5, v6}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v9

    .line 1510
    .local v9, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    move-object/from16 v10, p0

    iget-object v11, v10, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    iget-object v12, v5, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-virtual {v11, v12}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v11

    .line 1511
    .local v11, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v11, :cond_2

    iget-object v12, v11, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    iget-wide v13, v9, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 1512
    iget v7, v1, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    new-instance v8, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v8}, Landroidx/media3/common/Timeline$Window;-><init>()V

    invoke-virtual {v0, v7, v8}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v7

    .line 1513
    .local v7, "window":Landroidx/media3/common/Timeline$Window;
    iget-wide v12, v9, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    iget-wide v14, v7, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    sub-long/2addr v12, v14

    return-wide v12

    .line 1507
    .end local v7    # "window":Landroidx/media3/common/Timeline$Window;
    .end local v9    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    .end local v11    # "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    :cond_1
    move-object/from16 v10, p0

    .line 1516
    :cond_2
    return-wide v7
.end method

.method private insertOrUpdateInterstitialInAdGroup(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/common/AdPlaybackState;IJLandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;
    .locals 26
    .param p1, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p2, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p3, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p4, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;
    .param p5, "adGroupIndex"    # I
    .param p6, "playlistTargetDurationUs"    # J
    .param p8, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 1799
    move-object/from16 v8, p3

    move-object/from16 v7, p4

    move/from16 v9, p5

    invoke-virtual/range {p4 .. p5}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v10

    .line 1800
    .local v10, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-virtual {v10, v0}, Landroidx/media3/common/AdPlaybackState$AdGroup;->getIndexOfAdId(Ljava/lang/String;)I

    move-result v0

    .line 1801
    .local v0, "adIndexInAdGroup":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1803
    return-object v7

    .line 1807
    :cond_0
    iget v1, v10, Landroidx/media3/common/AdPlaybackState$AdGroup;->count:I

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 1809
    .end local v0    # "adIndexInAdGroup":I
    .local v11, "adIndexInAdGroup":I
    nop

    .line 1810
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v8, v12, v13}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialDurationUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;J)J

    move-result-wide v14

    .line 1812
    .local v14, "interstitialDurationUs":J
    const/4 v0, 0x1

    if-nez v11, :cond_1

    .line 1813
    new-array v1, v0, [J

    move-object v6, v1

    .local v1, "adDurations":[J
    goto :goto_0

    .line 1815
    .end local v1    # "adDurations":[J
    :cond_1
    iget-object v1, v10, Landroidx/media3/common/AdPlaybackState$AdGroup;->durationsUs:[J

    .line 1816
    .local v1, "previousDurations":[J
    array-length v3, v1

    add-int/2addr v3, v0

    new-array v3, v3, [J

    .line 1817
    .local v3, "adDurations":[J
    array-length v4, v1

    invoke-static {v1, v2, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v6, v3

    .line 1819
    .end local v1    # "previousDurations":[J
    .end local v3    # "adDurations":[J
    .local v6, "adDurations":[J
    :goto_0
    array-length v1, v6

    sub-int/2addr v1, v0

    iget-wide v2, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->playoutLimitUs:J

    aput-wide v2, v6, v1

    .line 1820
    nop

    .line 1821
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-wide v2, v14

    move/from16 v4, p5

    move-object/from16 v5, p1

    move-object v12, v6

    .end local v6    # "adDurations":[J
    .local v12, "adDurations":[J
    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getResumeOffsetUsOrDeferSnapInResolution(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;JILandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)J

    move-result-wide v18

    .line 1823
    .local v18, "resumeOffsetIncrementUs":J
    iget-wide v0, v10, Landroidx/media3/common/AdPlaybackState$AdGroup;->contentResumeOffsetUs:J

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    add-long v4, v0, v18

    .line 1824
    .local v4, "resumeOffsetUs":J
    add-int/lit8 v0, v11, 0x1

    .line 1826
    invoke-virtual {v7, v9, v0}, Landroidx/media3/common/AdPlaybackState;->withAdCount(II)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    iget-object v1, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    .line 1827
    invoke-virtual {v0, v9, v11, v1}, Landroidx/media3/common/AdPlaybackState;->withAdId(IILjava/lang/String;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 1828
    invoke-virtual {v0, v9, v12}, Landroidx/media3/common/AdPlaybackState;->withAdDurationsUs(I[J)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 1829
    invoke-virtual {v0, v9, v4, v5}, Landroidx/media3/common/AdPlaybackState;->withContentResumeOffsetUs(IJ)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 1830
    .end local p4    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    iget-wide v1, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->skipControlDurationUs:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v6

    if-nez v1, :cond_3

    iget-wide v1, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->skipControlOffsetUs:J

    cmp-long v1, v1, v6

    if-nez v1, :cond_3

    iget-object v1, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->skipControlLabelId:Ljava/lang/String;

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v13, v0

    goto :goto_2

    .line 1835
    :cond_3
    :goto_1
    new-instance v1, Landroidx/media3/common/AdPlaybackState$SkipInfo;

    iget-wide v2, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->skipControlOffsetUs:J

    iget-wide v6, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->skipControlDurationUs:J

    iget-object v13, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->skipControlLabelId:Ljava/lang/String;

    move-object/from16 v20, v1

    move-wide/from16 v21, v2

    move-wide/from16 v23, v6

    move-object/from16 v25, v13

    invoke-direct/range {v20 .. v25}, Landroidx/media3/common/AdPlaybackState$SkipInfo;-><init>(JJLjava/lang/String;)V

    .line 1836
    invoke-virtual {v0, v9, v11, v1}, Landroidx/media3/common/AdPlaybackState;->withAdSkipInfo(IILandroidx/media3/common/AdPlaybackState$SkipInfo;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    move-object v13, v0

    .line 1845
    .end local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v13, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :goto_2
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->assetUri:Landroid/net/Uri;

    if-eqz v0, :cond_4

    .line 1846
    new-instance v0, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v0}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    iget-object v1, v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->assetUri:Landroid/net/Uri;

    .line 1851
    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    .line 1852
    const-string v1, "application/x-mpegURL"

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setMimeType(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    .line 1853
    invoke-virtual {v0}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v0

    .line 1847
    invoke-virtual {v13, v9, v11, v0}, Landroidx/media3/common/AdPlaybackState;->withAvailableAdMediaItem(IILandroidx/media3/common/MediaItem;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v13

    move-wide/from16 v16, v4

    goto :goto_3

    .line 1855
    :cond_4
    iget-wide v6, v10, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    move-object/from16 v0, p8

    move-object/from16 v1, p3

    move/from16 v2, p5

    move v3, v11

    move-wide/from16 v16, v4

    .end local v4    # "resumeOffsetUs":J
    .local v16, "resumeOffsetUs":J
    move-wide v4, v6

    move-wide/from16 v6, p6

    invoke-virtual/range {v0 .. v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->addUnresolvedAssetList(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;IIJJ)V

    .line 1858
    :goto_3
    return-object v13
.end method

.method private static isHlsMediaItem(Landroidx/media3/common/MediaItem;)Z
    .locals 3
    .param p0, "mediaItem"    # Landroidx/media3/common/MediaItem;

    .line 1574
    iget-object v0, p0, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/MediaItem$LocalConfiguration;

    .line 1575
    .local v0, "localConfiguration":Landroidx/media3/common/MediaItem$LocalConfiguration;
    iget-object v1, v0, Landroidx/media3/common/MediaItem$LocalConfiguration;->mimeType:Ljava/lang/String;

    const-string v2, "application/x-mpegURL"

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v0, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    .line 1576
    invoke-static {v1}, Landroidx/media3/common/util/Util;->inferContentType(Landroid/net/Uri;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 1575
    :goto_1
    return v1
.end method

.method private static isLiveMediaItem(Landroidx/media3/common/MediaItem;Landroidx/media3/common/Timeline;)Z
    .locals 4
    .param p0, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p1, "timeline"    # Landroidx/media3/common/Timeline;

    .line 1559
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/media3/common/Timeline;->getFirstWindowIndex(Z)I

    move-result v1

    .line 1560
    .local v1, "windowIndex":I
    new-instance v2, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v2}, Landroidx/media3/common/Timeline$Window;-><init>()V

    .line 1561
    .local v2, "window":Landroidx/media3/common/Timeline$Window;
    :goto_0
    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    .line 1562
    invoke-virtual {p1, v1, v2}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    .line 1563
    iget-object v3, v2, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    invoke-virtual {v3, p0}, Landroidx/media3/common/MediaItem;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1564
    invoke-virtual {v2}, Landroidx/media3/common/Timeline$Window;->isLive()Z

    move-result v0

    return v0

    .line 1566
    :cond_0
    nop

    .line 1567
    invoke-virtual {p1, v1, v0, v0}, Landroidx/media3/common/Timeline;->getNextWindowIndex(IIZ)I

    move-result v1

    goto :goto_0

    .line 1570
    :cond_1
    return v0
.end method

.method static synthetic lambda$handleContentTimelineChanged$7(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Ljava/lang/Object;Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 1
    .param p0, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "timeline"    # Landroidx/media3/common/Timeline;
    .param p3, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 1294
    invoke-virtual {p0}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    invoke-interface {p3, v0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onContentTimelineChanged(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/Timeline;)V

    return-void
.end method

.method static synthetic lambda$handlePrepareComplete$8(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Ljava/lang/Object;IILandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 1
    .param p0, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I
    .param p4, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 1306
    nop

    .line 1307
    invoke-virtual {p0}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    .line 1306
    invoke-interface {p4, v0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onPrepareCompleted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic lambda$handlePrepareError$9(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Ljava/lang/Object;IILjava/io/IOException;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 6
    .param p0, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I
    .param p4, "exception"    # Ljava/io/IOException;
    .param p5, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 1325
    nop

    .line 1326
    invoke-virtual {p0}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v1

    .line 1325
    move-object v0, p5

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onPrepareError(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILjava/io/IOException;)V

    return-void
.end method

.method static synthetic lambda$maybeExecuteOrSetNextAssetListResolutionMessage$12(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;ILjava/lang/Object;)V
    .locals 0
    .param p0, "nextAssetResolution"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;
    .param p1, "messageType"    # I
    .param p2, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 1461
    invoke-virtual {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;->run()V

    return-void
.end method

.method static synthetic lambda$setWithAssetListResetAsync$1(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "handler"    # Landroid/os/Handler;
    .param p1, "resetTask"    # Ljava/lang/Runnable;

    .line 1058
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$setWithAssetListResetAsync$4(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .param p0, "handler"    # Landroid/os/Handler;
    .param p1, "resetTask"    # Ljava/lang/Runnable;

    .line 1108
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$start$6(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/AdViewProvider;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 0
    .param p0, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adViewProvider"    # Landroidx/media3/common/AdViewProvider;
    .param p3, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 1198
    invoke-interface {p3, p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onStart(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/AdViewProvider;)V

    return-void
.end method

.method static synthetic lambda$startLoadingAssetList$11(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 4
    .param p0, "assetListData"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;
    .param p1, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 1408
    nop

    .line 1409
    invoke-static {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$2800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)Landroidx/media3/common/MediaItem;

    move-result-object v0

    .line 1410
    invoke-static {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$2400(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)Ljava/lang/Object;

    move-result-object v1

    .line 1411
    invoke-static {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$2500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)I

    move-result v2

    .line 1412
    invoke-static {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$2600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)I

    move-result v3

    .line 1408
    invoke-interface {p1, v0, v1, v2, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onAssetListLoadStarted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic lambda$stop$10(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Landroidx/media3/common/AdPlaybackState;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 3
    .param p0, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p1, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;
    .param p2, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 1355
    nop

    .line 1356
    invoke-virtual {p0}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    .line 1357
    invoke-virtual {p0}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getAdsId()Ljava/lang/Object;

    move-result-object v1

    .line 1358
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/AdPlaybackState;

    .line 1355
    invoke-interface {p2, v0, v1, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onStop(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)V

    return-void
.end method

.method private mapInterstitialsForLive(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/common/AdPlaybackState;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;JJ)Landroidx/media3/common/AdPlaybackState;
    .locals 25
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p3, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;
    .param p4, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p5, "windowPositionInFirstPeriodUs"    # J
    .param p7, "windowDefaultPositionUs"    # J

    .line 1586
    move-object/from16 v9, p2

    iget-object v1, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->interstitials:Lcom/google/common/collect/ImmutableList;

    .line 1587
    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p2

    move-wide/from16 v4, p7

    invoke-direct/range {v0 .. v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->filterAndSortWithResolvedStartPositions(Lcom/google/common/collect/ImmutableList;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JZ)Landroid/util/LongSparseArray;

    move-result-object v10

    .line 1593
    .local v10, "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    const/4 v0, 0x0

    move v11, v0

    move-object/from16 v0, p3

    .end local p3    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v11, "i":I
    :goto_0
    invoke-virtual {v10}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-ge v11, v1, :cond_8

    .line 1594
    invoke-virtual {v10, v11}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v12

    .line 1595
    .local v12, "startDateUnixUs":J
    invoke-virtual {v10, v12, v13}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Ljava/util/List;

    .line 1596
    .local v14, "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    const/4 v1, 0x0

    move v15, v1

    .local v15, "j":I
    :goto_1
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v1

    if-ge v15, v1, :cond_7

    .line 1597
    invoke-interface {v14, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    .line 1598
    .local v8, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    iget-wide v1, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    sub-long v16, v12, v1

    .line 1599
    .local v16, "positionInPlaylistWindowUs":J
    const-wide/16 v1, 0x0

    cmp-long v1, v16, v1

    if-ltz v1, :cond_6

    iget-wide v1, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    const-wide/16 v3, 0x3

    iget-wide v5, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->targetDurationUs:J

    mul-long/2addr v5, v3

    add-long/2addr v1, v5

    cmp-long v1, v1, v16

    if-gez v1, :cond_0

    .line 1605
    move-object/from16 v20, v10

    goto/16 :goto_5

    .line 1607
    :cond_0
    add-long v6, p5, v16

    .line 1608
    .local v6, "timeUs":J
    iget v1, v0, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    add-int/lit8 v1, v1, -0x1

    .line 1609
    .local v1, "insertionIndex":I
    const/4 v2, 0x1

    .line 1610
    .local v2, "isNewAdGroup":Z
    iget v3, v0, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    add-int/lit8 v3, v3, -0x2

    .line 1611
    .local v3, "adGroupIndex":I
    :goto_2
    iget v4, v0, Landroidx/media3/common/AdPlaybackState;->removedAdGroupCount:I

    if-lt v3, v4, :cond_3

    .line 1613
    invoke-virtual {v0, v3}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v4

    .line 1614
    .local v4, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    move v5, v1

    move/from16 p3, v2

    .end local v1    # "insertionIndex":I
    .end local v2    # "isNewAdGroup":Z
    .local v5, "insertionIndex":I
    .local p3, "isNewAdGroup":Z
    iget-wide v1, v4, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    cmp-long v1, v1, v6

    if-nez v1, :cond_1

    .line 1616
    move v1, v3

    .line 1617
    .end local v5    # "insertionIndex":I
    .restart local v1    # "insertionIndex":I
    const/4 v2, 0x0

    .line 1618
    .end local p3    # "isNewAdGroup":Z
    .restart local v2    # "isNewAdGroup":Z
    move v5, v1

    move/from16 v18, v2

    goto :goto_3

    .line 1619
    .end local v1    # "insertionIndex":I
    .end local v2    # "isNewAdGroup":Z
    .restart local v5    # "insertionIndex":I
    .restart local p3    # "isNewAdGroup":Z
    :cond_1
    iget-wide v1, v4, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    cmp-long v1, v1, v6

    if-gez v1, :cond_2

    .line 1621
    add-int/lit8 v1, v3, 0x1

    .line 1622
    .end local v5    # "insertionIndex":I
    .restart local v1    # "insertionIndex":I
    move/from16 v18, p3

    move v5, v1

    goto :goto_3

    .line 1625
    .end local v1    # "insertionIndex":I
    .restart local v5    # "insertionIndex":I
    :cond_2
    move v1, v3

    .line 1612
    .end local v4    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    .end local v5    # "insertionIndex":I
    .restart local v1    # "insertionIndex":I
    add-int/lit8 v3, v3, -0x1

    move/from16 v2, p3

    goto :goto_2

    .line 1611
    .end local p3    # "isNewAdGroup":Z
    .restart local v2    # "isNewAdGroup":Z
    :cond_3
    move v5, v1

    move/from16 p3, v2

    .end local v1    # "insertionIndex":I
    .end local v2    # "isNewAdGroup":Z
    .restart local v5    # "insertionIndex":I
    .restart local p3    # "isNewAdGroup":Z
    move/from16 v18, p3

    .line 1627
    .end local v3    # "adGroupIndex":I
    .end local p3    # "isNewAdGroup":Z
    .local v18, "isNewAdGroup":Z
    :goto_3
    if-eqz v18, :cond_5

    .line 1628
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getLowestValidAdGroupInsertionIndex(Landroidx/media3/common/AdPlaybackState;)I

    move-result v1

    if-ge v5, v1, :cond_4

    .line 1629
    const-string v1, "HlsInterstitiaAdsLoader"

    const-string v2, "Skipping insertion of interstitial attempted to be inserted behind an already initialized ad group."

    invoke-static {v1, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1633
    move-object/from16 v20, v10

    goto :goto_5

    .line 1635
    :cond_4
    invoke-virtual {v0, v5, v6, v7}, Landroidx/media3/common/AdPlaybackState;->withNewAdGroup(IJ)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    move-object/from16 v19, v0

    goto :goto_4

    .line 1627
    :cond_5
    move-object/from16 v19, v0

    .line 1637
    .end local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v19, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :goto_4
    iget-wide v3, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->targetDurationUs:J

    .line 1638
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    move-wide/from16 v20, v3

    move-object v3, v8

    move-object/from16 v4, v19

    move/from16 v22, v5

    .end local v5    # "insertionIndex":I
    .local v22, "insertionIndex":I
    move-wide/from16 v23, v6

    .end local v6    # "timeUs":J
    .local v23, "timeUs":J
    move-wide/from16 v6, v20

    move-object/from16 v20, v10

    move-object v10, v8

    .end local v8    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .local v10, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .local v20, "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    move-object/from16 v8, p4

    invoke-direct/range {v0 .. v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->insertOrUpdateInterstitialInAdGroup(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/common/AdPlaybackState;IJLandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 1646
    .end local v19    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .restart local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-static/range {p4 .. p4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$1100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1599
    .end local v18    # "isNewAdGroup":Z
    .end local v20    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    .end local v22    # "insertionIndex":I
    .end local v23    # "timeUs":J
    .restart local v8    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .local v10, "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    :cond_6
    move-object/from16 v20, v10

    move-object v10, v8

    .line 1596
    .end local v8    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .end local v10    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    .end local v16    # "positionInPlaylistWindowUs":J
    .restart local v20    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    :goto_5
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v10, v20

    goto/16 :goto_1

    .end local v20    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    .restart local v10    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    :cond_7
    move-object/from16 v20, v10

    .line 1593
    .end local v10    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    .end local v12    # "startDateUnixUs":J
    .end local v14    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    .end local v15    # "j":I
    .restart local v20    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    .line 1649
    .end local v11    # "i":I
    .end local v20    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    .restart local v10    # "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    :cond_8
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    invoke-direct {v1, v0, v9, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->maybeResolvePendingSnapInResolutions(Landroidx/media3/common/AdPlaybackState;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v3

    return-object v3
.end method

.method private mapInterstitialsForVod(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/common/AdPlaybackState;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;JJJ)Landroidx/media3/common/AdPlaybackState;
    .locals 28
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p3, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;
    .param p4, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p5, "windowDurationUs"    # J
    .param p7, "windowPositionInFirstPeriodUs"    # J
    .param p9, "defaultPositionUs"    # J

    .line 1729
    move-object/from16 v9, p2

    move-object/from16 v7, p3

    iget v0, v7, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    iget v1, v7, Landroidx/media3/common/AdPlaybackState;->removedAdGroupCount:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 1730
    iget-object v1, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->interstitials:Lcom/google/common/collect/ImmutableList;

    .line 1731
    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p2

    move-wide/from16 v4, p7

    invoke-direct/range {v0 .. v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->filterAndSortWithResolvedStartPositions(Lcom/google/common/collect/ImmutableList;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JZ)Landroid/util/LongSparseArray;

    move-result-object v10

    .line 1737
    .local v10, "interstitials":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;>;"
    iget-wide v0, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    add-long v11, v0, p7

    .line 1738
    .local v11, "clippedWindowStartTimeUs":J
    add-long v13, v11, p5

    .line 1739
    .local v13, "clippedWindowEndTimeUs":J
    const/4 v0, 0x0

    move v15, v0

    .end local p3    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v7, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v15, "i":I
    :goto_1
    invoke-virtual {v10}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    if-ge v15, v0, :cond_9

    .line 1740
    invoke-virtual {v10, v15}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v5

    .line 1741
    .local v5, "startDateUnixUs":J
    invoke-virtual {v10, v5, v6}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/util/List;

    .line 1742
    .local v8, "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    const/4 v0, 0x0

    move-object/from16 v27, v7

    move v7, v0

    move-object/from16 v0, v27

    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v7, "j":I
    :goto_2
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_8

    .line 1743
    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    .line 1744
    .local v4, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    nop

    .line 1745
    move-wide/from16 v2, p9

    invoke-static {v4, v9, v2, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialStartTimeUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;J)J

    move-result-wide v16

    .line 1746
    .local v16, "interstitialStartTimeUs":J
    cmp-long v1, v16, v11

    if-gez v1, :cond_1

    iget-object v1, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->cue:Ljava/util/List;

    .line 1747
    const-string v2, "PRE"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1749
    move-wide/from16 v16, v11

    goto :goto_3

    .line 1750
    :cond_1
    cmp-long v1, v16, v13

    if-lez v1, :cond_2

    iget-object v1, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->cue:Ljava/util/List;

    .line 1751
    const-string v2, "POST"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1753
    move-wide/from16 v16, v13

    goto :goto_3

    .line 1754
    :cond_2
    cmp-long v1, v16, v11

    if-ltz v1, :cond_7

    cmp-long v1, v13, v16

    if-gez v1, :cond_3

    .line 1758
    move-wide/from16 v18, v5

    move/from16 v26, v7

    move-object/from16 v24, v8

    goto/16 :goto_6

    .line 1761
    :cond_3
    :goto_3
    cmp-long v1, v13, v16

    if-nez v1, :cond_4

    .line 1762
    const-wide/high16 v1, -0x8000000000000000L

    goto :goto_4

    .line 1763
    :cond_4
    iget-wide v1, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    sub-long v1, v16, v1

    :goto_4
    move-wide v2, v1

    .line 1764
    .local v2, "timeUs":J
    move-wide/from16 v18, v5

    .end local v5    # "startDateUnixUs":J
    .local v18, "startDateUnixUs":J
    iget-wide v5, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    .line 1765
    invoke-virtual {v0, v2, v3, v5, v6}, Landroidx/media3/common/AdPlaybackState;->getAdGroupIndexForPositionUs(JJ)I

    move-result v1

    .line 1766
    .local v1, "adGroupIndex":I
    const/4 v5, -0x1

    if-ne v1, v5, :cond_5

    .line 1768
    iget v1, v0, Landroidx/media3/common/AdPlaybackState;->removedAdGroupCount:I

    .line 1769
    iget v5, v0, Landroidx/media3/common/AdPlaybackState;->removedAdGroupCount:I

    .line 1770
    invoke-virtual {v0, v5, v2, v3}, Landroidx/media3/common/AdPlaybackState;->withNewAdGroup(IJ)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    move-object/from16 v20, v0

    move/from16 v21, v1

    goto :goto_5

    .line 1771
    :cond_5
    invoke-virtual {v0, v1}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v5

    iget-wide v5, v5, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    cmp-long v5, v5, v2

    if-eqz v5, :cond_6

    .line 1773
    add-int/lit8 v1, v1, 0x1

    .line 1774
    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/common/AdPlaybackState;->withNewAdGroup(IJ)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    move-object/from16 v20, v0

    move/from16 v21, v1

    goto :goto_5

    .line 1771
    :cond_6
    move-object/from16 v20, v0

    move/from16 v21, v1

    .line 1776
    .end local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v1    # "adGroupIndex":I
    .local v20, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v21, "adGroupIndex":I
    :goto_5
    iget-wide v5, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->targetDurationUs:J

    .line 1777
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v22, v2

    .end local v2    # "timeUs":J
    .local v22, "timeUs":J
    move-object/from16 v2, p1

    move-object v3, v4

    move-object v9, v4

    .end local v4    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .local v9, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    move-object/from16 v4, v20

    move-wide/from16 v24, v5

    move/from16 v5, v21

    move/from16 v26, v7

    .end local v7    # "j":I
    .local v26, "j":I
    move-wide/from16 v6, v24

    move-object/from16 v24, v8

    .end local v8    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    .local v24, "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    move-object/from16 v8, p4

    invoke-direct/range {v0 .. v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->insertOrUpdateInterstitialInAdGroup(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/common/AdPlaybackState;IJLandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 1785
    .end local v20    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .restart local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-static/range {p4 .. p4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$1100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1754
    .end local v9    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .end local v18    # "startDateUnixUs":J
    .end local v21    # "adGroupIndex":I
    .end local v22    # "timeUs":J
    .end local v24    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    .end local v26    # "j":I
    .restart local v4    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .restart local v5    # "startDateUnixUs":J
    .restart local v7    # "j":I
    .restart local v8    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    :cond_7
    move-object v9, v4

    move-wide/from16 v18, v5

    move/from16 v26, v7

    move-object/from16 v24, v8

    .line 1742
    .end local v4    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .end local v5    # "startDateUnixUs":J
    .end local v7    # "j":I
    .end local v8    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    .end local v16    # "interstitialStartTimeUs":J
    .restart local v18    # "startDateUnixUs":J
    .restart local v24    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    .restart local v26    # "j":I
    :goto_6
    add-int/lit8 v7, v26, 0x1

    move-object/from16 v9, p2

    move-wide/from16 v5, v18

    move-object/from16 v8, v24

    .end local v26    # "j":I
    .restart local v7    # "j":I
    goto/16 :goto_2

    .end local v18    # "startDateUnixUs":J
    .end local v24    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    .restart local v5    # "startDateUnixUs":J
    .restart local v8    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    :cond_8
    move-wide/from16 v18, v5

    move/from16 v26, v7

    move-object/from16 v24, v8

    .line 1739
    .end local v5    # "startDateUnixUs":J
    .end local v7    # "j":I
    .end local v8    # "interstitialsAtSameStartTime":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;>;"
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v9, p2

    move-object v7, v0

    goto/16 :goto_1

    .line 1788
    .end local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v15    # "i":I
    .local v7, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :cond_9
    return-object v7
.end method

.method private maybeExecuteOrSetNextAssetListResolutionMessage(Ljava/lang/Object;Landroidx/media3/common/Timeline;IJJ)V
    .locals 19
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "contentTimeline"    # Landroidx/media3/common/Timeline;
    .param p3, "windowIndex"    # I
    .param p4, "positionInFirstPeriodUs"    # J
    .param p6, "windowPositionUs"    # J

    .line 1421
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    if-eqz v3, :cond_0

    iget-object v3, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    invoke-virtual {v3}, Landroidx/media3/exoplayer/upstream/Loader;->isLoading()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1422
    return-void

    .line 1424
    :cond_0
    invoke-direct/range {p0 .. p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->cancelPendingAssetListResolutionMessage()V

    .line 1425
    new-instance v3, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v3}, Landroidx/media3/common/Timeline$Window;-><init>()V

    move/from16 v4, p3

    invoke-virtual {v2, v4, v3}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v3

    .line 1426
    .local v3, "window":Landroidx/media3/common/Timeline$Window;
    add-long v5, p4, p6

    .line 1427
    .local v5, "currentPeriodPositionUs":J
    invoke-direct {v0, v1, v5, v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getNextAssetResolution(Ljava/lang/Object;J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;

    move-result-object v7

    .line 1428
    .local v7, "nextAssetResolution":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;
    if-nez v7, :cond_1

    .line 1429
    return-void

    .line 1433
    :cond_1
    iget-wide v8, v7, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;->adStartTimeUs:J

    const-wide v10, 0x7fffffffffffffffL

    cmp-long v8, v8, v10

    if-eqz v8, :cond_2

    .line 1434
    iget-wide v8, v7, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;->adStartTimeUs:J

    goto :goto_0

    .line 1435
    :cond_2
    iget-wide v8, v3, Landroidx/media3/common/Timeline$Window;->durationUs:J

    :goto_0
    nop

    .line 1437
    .local v8, "resolutionStartTimeUs":J
    nop

    .line 1441
    invoke-static {v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;->access$800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;)J

    move-result-wide v10

    const-wide/16 v12, 0x3

    mul-long/2addr v10, v12

    sub-long v10, v8, v10

    .line 1438
    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 1442
    sub-long v10, v8, v5

    const-wide/32 v12, 0x30d40

    cmp-long v10, v10, v12

    if-gez v10, :cond_3

    .line 1444
    invoke-virtual {v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;->run()V

    move-wide v15, v5

    move-wide/from16 v17, v8

    goto/16 :goto_2

    .line 1446
    :cond_3
    sub-long v10, v8, p4

    .line 1447
    .local v10, "messagePositionUs":J
    iget-object v12, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v12, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v12

    .line 1448
    .local v12, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    invoke-static {v12}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    invoke-static {v13}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v13

    .line 1449
    .local v13, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    new-instance v14, Landroidx/media3/common/Timeline$Period;

    invoke-direct {v14}, Landroidx/media3/common/Timeline$Period;-><init>()V

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v14}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    move-result-object v14

    .line 1450
    .local v14, "period":Landroidx/media3/common/Timeline$Period;
    iget-wide v1, v14, Landroidx/media3/common/Timeline$Period;->durationUs:J

    .line 1451
    invoke-virtual {v13, v8, v9, v1, v2}, Landroidx/media3/common/AdPlaybackState;->getAdGroupIndexForPositionUs(JJ)I

    move-result v1

    .line 1452
    .local v1, "adGroupIndexForResolutionStartTime":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_4

    .line 1453
    invoke-virtual {v13, v1}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v2

    .line 1454
    .local v2, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    move-wide v15, v5

    .end local v5    # "currentPeriodPositionUs":J
    .local v15, "currentPeriodPositionUs":J
    iget-wide v4, v2, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    move-wide/from16 v17, v8

    .end local v8    # "resolutionStartTimeUs":J
    .local v17, "resolutionStartTimeUs":J
    iget-wide v8, v2, Landroidx/media3/common/AdPlaybackState$AdGroup;->contentResumeOffsetUs:J

    add-long/2addr v4, v8

    .line 1456
    .local v4, "resumePositionOfPreviousAd":J
    sub-long v8, v4, p4

    .line 1457
    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    goto :goto_1

    .line 1452
    .end local v2    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    .end local v4    # "resumePositionOfPreviousAd":J
    .end local v15    # "currentPeriodPositionUs":J
    .end local v17    # "resolutionStartTimeUs":J
    .restart local v5    # "currentPeriodPositionUs":J
    .restart local v8    # "resolutionStartTimeUs":J
    :cond_4
    move-wide v15, v5

    move-wide/from16 v17, v8

    .line 1459
    .end local v5    # "currentPeriodPositionUs":J
    .end local v8    # "resolutionStartTimeUs":J
    .restart local v15    # "currentPeriodPositionUs":J
    .restart local v17    # "resolutionStartTimeUs":J
    :goto_1
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1460
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/ExoPlayer;

    new-instance v4, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda11;

    invoke-direct {v4, v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda11;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$RunnableAtPosition;)V

    .line 1461
    invoke-interface {v2, v4}, Landroidx/media3/exoplayer/ExoPlayer;->createMessage(Landroidx/media3/exoplayer/PlayerMessage$Target;)Landroidx/media3/exoplayer/PlayerMessage;

    move-result-object v2

    iget-object v4, v3, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 1462
    invoke-virtual {v2, v4}, Landroidx/media3/exoplayer/PlayerMessage;->setPayload(Ljava/lang/Object;)Landroidx/media3/exoplayer/PlayerMessage;

    move-result-object v2

    .line 1463
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Looper;

    invoke-virtual {v2, v4}, Landroidx/media3/exoplayer/PlayerMessage;->setLooper(Landroid/os/Looper;)Landroidx/media3/exoplayer/PlayerMessage;

    move-result-object v2

    .line 1464
    invoke-static {v10, v11}, Landroidx/media3/common/util/Util;->usToMs(J)J

    move-result-wide v4

    const-wide/16 v8, 0x0

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Landroidx/media3/exoplayer/PlayerMessage;->setPosition(J)Landroidx/media3/exoplayer/PlayerMessage;

    move-result-object v2

    iput-object v2, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

    .line 1465
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

    invoke-virtual {v2}, Landroidx/media3/exoplayer/PlayerMessage;->send()Landroidx/media3/exoplayer/PlayerMessage;

    .line 1467
    .end local v1    # "adGroupIndexForResolutionStartTime":I
    .end local v10    # "messagePositionUs":J
    .end local v12    # "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .end local v13    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v14    # "period":Landroidx/media3/common/Timeline$Period;
    :goto_2
    return-void
.end method

.method private maybeResolvePendingSnapInResolutions(Landroidx/media3/common/AdPlaybackState;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;
    .locals 18
    .param p1, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;
    .param p2, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p3, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 1654
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    iget-wide v2, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v4, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long/2addr v2, v4

    .line 1655
    .local v2, "endOfPlaylistUs":J
    iget-object v4, v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->pendingSnapInResolutions:Ljava/util/TreeMap;

    .line 1656
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Ljava/util/TreeMap;->headMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;

    move-result-object v4

    .line 1657
    .local v4, "headMap":Ljava/util/NavigableMap;, "Ljava/util/NavigableMap<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;>;"
    invoke-interface {v4}, Ljava/util/NavigableMap;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1658
    return-object p1

    .line 1660
    :cond_0
    invoke-interface {v4}, Ljava/util/NavigableMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object/from16 v6, p1

    .line 1661
    .end local p1    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v5, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;>;>;"
    .local v6, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 1662
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 1663
    .local v7, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;>;"
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;

    .line 1666
    .local v8, "pendingSnapInResolution":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;
    nop

    .line 1667
    invoke-static {v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;->access$1200(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getInterstitialById(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    move-result-object v9

    .line 1668
    .local v9, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    if-eqz v9, :cond_3

    .line 1670
    iget-object v10, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-static {v1, v10}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$1300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;)J

    move-result-wide v10

    .line 1671
    .local v10, "adDurationsUs":J
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v14, v10, v12

    if-nez v14, :cond_1

    .line 1672
    const-wide/16 v14, 0x0

    invoke-static {v9, v14, v15}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialDurationUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;J)J

    move-result-wide v10

    .line 1675
    :cond_1
    nop

    .line 1676
    invoke-static {v9, v10, v11, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialResumeOffsetUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)J

    move-result-wide v14

    .line 1678
    .local v14, "resolvedResumeOffsetUs":J
    invoke-static {v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;->access$1400(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;)I

    move-result v12

    invoke-virtual {v6, v12}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v12

    .line 1681
    .local v12, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    iget-wide v0, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v16

    if-eqz v0, :cond_2

    .line 1682
    iget-wide v0, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    goto :goto_1

    .line 1683
    :cond_2
    move-wide v0, v10

    :goto_1
    nop

    .line 1685
    .local v0, "oldResumeOffsetIncrementUs":J
    move-wide/from16 v16, v2

    .end local v2    # "endOfPlaylistUs":J
    .local v16, "endOfPlaylistUs":J
    iget-wide v2, v12, Landroidx/media3/common/AdPlaybackState$AdGroup;->contentResumeOffsetUs:J

    sub-long/2addr v2, v0

    add-long/2addr v2, v14

    .line 1687
    .local v2, "correctedAdGroupContentResumeOffsetUs":J
    nop

    .line 1689
    invoke-static {v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;->access$1400(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;)I

    move-result v13

    .line 1688
    invoke-virtual {v6, v13, v2, v3}, Landroidx/media3/common/AdPlaybackState;->withContentResumeOffsetUs(IJ)Landroidx/media3/common/AdPlaybackState;

    move-result-object v6

    goto :goto_2

    .line 1668
    .end local v0    # "oldResumeOffsetIncrementUs":J
    .end local v10    # "adDurationsUs":J
    .end local v12    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    .end local v14    # "resolvedResumeOffsetUs":J
    .end local v16    # "endOfPlaylistUs":J
    .local v2, "endOfPlaylistUs":J
    :cond_3
    move-wide/from16 v16, v2

    .line 1691
    .end local v2    # "endOfPlaylistUs":J
    .restart local v16    # "endOfPlaylistUs":J
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    .line 1692
    .end local v7    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;>;"
    .end local v8    # "pendingSnapInResolution":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;
    .end local v9    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-wide/from16 v2, v16

    goto :goto_0

    .line 1693
    .end local v16    # "endOfPlaylistUs":J
    .restart local v2    # "endOfPlaylistUs":J
    :cond_4
    return-object v6
.end method

.method private notifyAssetResolutionFailed(Ljava/lang/Object;II)V
    .locals 2
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I

    .line 1550
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 1551
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v0, :cond_0

    .line 1552
    nop

    .line 1553
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Landroidx/media3/common/AdPlaybackState;->withAdLoadError(II)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    .line 1554
    .local v1, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-direct {p0, p1, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 1556
    .end local v1    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :cond_0
    return-void
.end method

.method private notifyListeners(Landroidx/media3/common/util/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;",
            ">;)V"
        }
    .end annotation

    .line 1520
    .local p1, "callable":Landroidx/media3/common/util/Consumer;, "Landroidx/media3/common/util/Consumer<Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->listeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1521
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->listeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    invoke-interface {p1, v1}, Landroidx/media3/common/util/Consumer;->accept(Ljava/lang/Object;)V

    .line 1520
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1523
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z
    .locals 3
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;

    .line 1533
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 1534
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v0, :cond_1

    .line 1535
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    .line 1536
    .local v1, "oldAdPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-static {v0, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$102(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/common/AdPlaybackState;)Landroidx/media3/common/AdPlaybackState;

    .line 1537
    invoke-virtual {p2, v1}, Landroidx/media3/common/AdPlaybackState;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1538
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1539
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    move-result-object v2

    invoke-interface {v2, p2}, Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;->onAdPlaybackState(Landroidx/media3/common/AdPlaybackState;)V

    .line 1540
    const/4 v2, 0x1

    return v2

    .line 1542
    :cond_0
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v2, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->stopContentSource(Ljava/lang/Object;)Landroidx/media3/common/AdPlaybackState;

    .line 1546
    .end local v1    # "oldAdPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method private removeUnresolvedAssetListOfAdGroup(Landroidx/media3/common/AdPlaybackState;Landroidx/media3/common/AdPlaybackState$AdGroup;)V
    .locals 3
    .param p1, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;
    .param p2, "adGroup"    # Landroidx/media3/common/AdPlaybackState$AdGroup;

    .line 1135
    iget-object v0, p1, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 1136
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    iget-object v1, p1, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 1137
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v0, :cond_1

    .line 1139
    iget-wide v1, p2, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    invoke-virtual {v0, v1, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->removeUnresolvedAssetList(J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    .line 1141
    :cond_1
    return-void
.end method

.method private static resolveInterstitialDurationUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;J)J
    .locals 4
    .param p0, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p1, "defaultDurationUs"    # J

    .line 1915
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->playoutLimitUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 1916
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->playoutLimitUs:J

    return-wide v0

    .line 1917
    :cond_0
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->durationUs:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 1918
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->durationUs:J

    return-wide v0

    .line 1919
    :cond_1
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->endDateUnixUs:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2

    .line 1920
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->endDateUnixUs:J

    iget-wide v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->startDateUnixUs:J

    sub-long/2addr v0, v2

    return-wide v0

    .line 1921
    :cond_2
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->plannedDurationUs:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_3

    .line 1922
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->plannedDurationUs:J

    return-wide v0

    .line 1924
    :cond_3
    return-wide p1
.end method

.method private static resolveInterstitialResumeOffsetUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)J
    .locals 9
    .param p0, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p1, "defaultDurationUs"    # J
    .param p3, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 1942
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->snapTypes:Lcom/google/common/collect/ImmutableList;

    const-string v1, "IN"

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_3

    .line 1944
    iget-wide v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    cmp-long v0, v3, v1

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_0

    .line 1945
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    goto :goto_1

    .line 1946
    :cond_0
    nop

    .line 1948
    cmp-long v0, p1, v1

    if-eqz v0, :cond_1

    .line 1949
    move-wide v0, p1

    goto :goto_0

    .line 1950
    :cond_1
    move-wide v0, v3

    .line 1946
    :goto_0
    invoke-static {p0, v0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialDurationUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;J)J

    move-result-wide v0

    :goto_1
    nop

    .line 1952
    .local v0, "resumeOffsetUs":J
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->snapTypes:Lcom/google/common/collect/ImmutableList;

    const-string v5, "OUT"

    invoke-virtual {v2, v5}, Lcom/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1953
    iget-wide v5, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->startDateUnixUs:J

    invoke-static {v5, v6, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getClosestSegmentBoundaryUs(JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)J

    move-result-wide v5

    goto :goto_2

    .line 1954
    :cond_2
    iget-wide v5, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->startDateUnixUs:J

    :goto_2
    nop

    .line 1955
    .local v5, "startTimeUs":J
    add-long v7, v5, v0

    .line 1957
    invoke-static {v7, v8, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getClosestSegmentBoundaryUs(JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)J

    move-result-wide v7

    sub-long/2addr v7, v5

    .line 1955
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    return-wide v2

    .line 1959
    .end local v0    # "resumeOffsetUs":J
    .end local v5    # "startTimeUs":J
    :cond_3
    iget-wide v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_4

    .line 1960
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->resumeOffsetUs:J

    goto :goto_3

    .line 1961
    :cond_4
    invoke-static {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resolveInterstitialDurationUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;J)J

    move-result-wide v0

    .line 1959
    :goto_3
    return-wide v0
.end method

.method private static resolveInterstitialStartTimeUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;J)J
    .locals 4
    .param p0, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p1, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p2, "defaultPositionUs"    # J

    .line 1929
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->cue:Ljava/util/List;

    const-string v1, "PRE"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1930
    iget-wide v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    add-long/2addr v0, p2

    return-wide v0

    .line 1931
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->cue:Ljava/util/List;

    const-string v1, "POST"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1932
    iget-wide v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v2, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long/2addr v0, v2

    return-wide v0

    .line 1933
    :cond_1
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->snapTypes:Lcom/google/common/collect/ImmutableList;

    const-string v1, "OUT"

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1934
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->startDateUnixUs:J

    invoke-static {v0, v1, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getClosestSegmentBoundaryUs(JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)J

    move-result-wide v0

    return-wide v0

    .line 1936
    :cond_2
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->startDateUnixUs:J

    return-wide v0
.end method

.method private setWithAssetListReset(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;ILandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Z
    .locals 21
    .param p1, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p2, "adGroupIndex"    # I
    .param p3, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 937
    move-object/from16 v8, p0

    move/from16 v9, p2

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne v9, v0, :cond_0

    .line 938
    return v1

    .line 940
    :cond_0
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroidx/media3/common/Player;

    .line 941
    .local v10, "player":Landroidx/media3/common/Player;
    invoke-interface {v10}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroidx/media3/common/MediaItem;

    .line 942
    .local v11, "currentMediaItem":Landroidx/media3/common/MediaItem;
    invoke-static/range {p3 .. p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 944
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    nop

    .line 946
    invoke-virtual {v0, v9, v1}, Landroidx/media3/common/AdPlaybackState;->withRemovedAdsAfterIndex(II)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    .line 947
    invoke-virtual {v1, v9}, Landroidx/media3/common/AdPlaybackState;->withUnavailableAdGroup(I)Landroidx/media3/common/AdPlaybackState;

    move-result-object v12

    .line 948
    .end local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v12, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-virtual {v12, v9}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v13

    .line 949
    .local v13, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    invoke-static/range {p3 .. p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v14

    .line 951
    .local v14, "lastProcessedPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    iget-wide v4, v13, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    .line 956
    invoke-static {v14}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    iget-wide v6, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->targetDurationUs:J

    .line 951
    const/4 v3, 0x0

    move-object/from16 v0, p3

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual/range {v0 .. v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->addUnresolvedAssetList(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;IIJJ)V

    .line 957
    move-object/from16 v15, p1

    iget-object v0, v15, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    move-object/from16 v6, p3

    invoke-static {v6, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$400(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;)V

    .line 958
    invoke-static/range {p3 .. p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v8, v0, v12}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 960
    iget-object v0, v11, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    .line 961
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/MediaItem$LocalConfiguration;

    iget-object v7, v0, Landroidx/media3/common/MediaItem$LocalConfiguration;->adsConfiguration:Landroidx/media3/common/MediaItem$AdsConfiguration;

    .line 962
    .local v7, "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    if-eqz v7, :cond_2

    .line 963
    invoke-static/range {p3 .. p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, v7, Landroidx/media3/common/MediaItem$AdsConfiguration;->adsId:Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 965
    invoke-interface {v10}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v4

    .line 966
    .local v4, "currentTimeline":Landroidx/media3/common/Timeline;
    invoke-interface {v10}, Landroidx/media3/common/Player;->getCurrentMediaItemIndex()I

    move-result v0

    new-instance v1, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v1}, Landroidx/media3/common/Timeline$Window;-><init>()V

    invoke-virtual {v4, v0, v1}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v5

    .line 967
    .local v5, "window":Landroidx/media3/common/Timeline$Window;
    nop

    .line 968
    invoke-static/range {p3 .. p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/lang/Object;

    move-result-object v1

    .line 970
    invoke-interface {v10}, Landroidx/media3/common/Player;->getCurrentMediaItemIndex()I

    move-result v3

    move-object/from16 v16, v7

    .end local v7    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    .local v16, "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    iget-wide v6, v5, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    .line 972
    invoke-interface {v10}, Landroidx/media3/common/Player;->getContentPosition()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v17

    .line 967
    move-object/from16 v0, p0

    move-object v2, v4

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    .end local v4    # "currentTimeline":Landroidx/media3/common/Timeline;
    .end local v5    # "window":Landroidx/media3/common/Timeline$Window;
    .local v19, "currentTimeline":Landroidx/media3/common/Timeline;
    .local v20, "window":Landroidx/media3/common/Timeline$Window;
    move-wide v4, v6

    move-wide/from16 v6, v17

    invoke-direct/range {v0 .. v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->maybeExecuteOrSetNextAssetListResolutionMessage(Ljava/lang/Object;Landroidx/media3/common/Timeline;IJJ)V

    goto :goto_0

    .line 963
    .end local v16    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    .end local v19    # "currentTimeline":Landroidx/media3/common/Timeline;
    .end local v20    # "window":Landroidx/media3/common/Timeline$Window;
    .restart local v7    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    :cond_1
    move-object/from16 v16, v7

    .end local v7    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    .restart local v16    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    goto :goto_0

    .line 962
    .end local v16    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    .restart local v7    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    :cond_2
    move-object/from16 v16, v7

    .line 974
    .end local v7    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    .restart local v16    # "currentAdsConfiguration":Landroidx/media3/common/MediaItem$AdsConfiguration;
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private startLoadingAssetList(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)V
    .locals 6
    .param p1, "assetListData"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    .line 1396
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->cancelPendingAssetListResolutionMessage()V

    .line 1397
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getLoader()Landroidx/media3/exoplayer/upstream/Loader;

    move-result-object v0

    new-instance v1, Landroidx/media3/exoplayer/upstream/ParsingLoadable;

    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->dataSourceFactory:Landroidx/media3/datasource/DataSource$Factory;

    .line 1400
    invoke-interface {v2}, Landroidx/media3/datasource/DataSource$Factory;->createDataSource()Landroidx/media3/datasource/DataSource;

    move-result-object v2

    .line 1401
    invoke-static {p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$700(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    move-result-object v3

    iget-object v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->assetListUri:Landroid/net/Uri;

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    new-instance v4, Landroidx/media3/exoplayer/hls/AssetListParser;

    invoke-direct {v4}, Landroidx/media3/exoplayer/hls/AssetListParser;-><init>()V

    const/4 v5, 0x6

    invoke-direct {v1, v2, v3, v5, v4}, Landroidx/media3/exoplayer/upstream/ParsingLoadable;-><init>(Landroidx/media3/datasource/DataSource;Landroid/net/Uri;ILandroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;)V

    new-instance v2, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$LoaderCallback;

    invoke-direct {v2, p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$LoaderCallback;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)V

    .line 1398
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/exoplayer/upstream/Loader;->startLoading(Landroidx/media3/exoplayer/upstream/Loader$Loadable;Landroidx/media3/exoplayer/upstream/Loader$Callback;I)J

    .line 1406
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda7;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)V

    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyListeners(Landroidx/media3/common/util/Consumer;)V

    .line 1413
    return-void
.end method

.method private validateAdGroupForReset(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/common/AdPlaybackState$AdGroup;)Z
    .locals 5
    .param p1, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p2, "adGroup"    # Landroidx/media3/common/AdPlaybackState$AdGroup;

    .line 1119
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p2, Landroidx/media3/common/AdPlaybackState$AdGroup;->count:I

    const/4 v2, 0x1

    if-ge v0, v1, :cond_3

    .line 1120
    iget-object v1, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    iget-object v3, p2, Landroidx/media3/common/AdPlaybackState$AdGroup;->ids:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    const-string v4, "HlsInterstitiaAdsLoader"

    if-nez v1, :cond_0

    .line 1121
    const-string v1, "only ad groups populated by a single interstitial can be reset"

    invoke-static {v4, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1122
    return v3

    .line 1123
    :cond_0
    iget-object v1, p2, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, v0

    if-eqz v1, :cond_2

    iget-object v1, p2, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, v0

    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 1119
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1125
    :cond_2
    :goto_1
    const-string v1, "an ad group with playable ads can\'t be reset"

    invoke-static {v4, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1127
    return v3

    .line 1130
    .end local v0    # "i":I
    :cond_3
    return v2
.end method


# virtual methods
.method public addAdResumptionState(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;)V
    .locals 2
    .param p1, "adsResumptionState"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;

    .line 692
    iget-object v0, p1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;->adsId:Ljava/lang/String;

    invoke-static {p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;->access$200(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->addAdResumptionState(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)V

    .line 693
    return-void
.end method

.method public addAdResumptionState(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)V
    .locals 2
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;

    .line 710
    invoke-virtual {p2}, Landroidx/media3/common/AdPlaybackState;->endsWithLivePostrollPlaceHolder()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 711
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isStartedContentMediaSource(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 712
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    invoke-virtual {p2}, Landroidx/media3/common/AdPlaybackState;->copy()Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroidx/media3/common/AdPlaybackState;->withAdsId(Ljava/lang/Object;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 714
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Attempting to add an ad resumption state for an adsId that is currently active. adsId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HlsInterstitiaAdsLoader"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 719
    :goto_0
    return-void
.end method

.method public addListener(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 1
    .param p1, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 593
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 594
    return-void
.end method

.method public clearAllAdResumptionStates()V
    .locals 1

    .line 734
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 735
    return-void
.end method

.method public getAdsResumptionStates()Lcom/google/common/collect/ImmutableList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;",
            ">;"
        }
    .end annotation

    .line 652
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 654
    .local v0, "resumptionStatesBuilder":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;>;"
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSessions()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 655
    .local v2, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    invoke-static {v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v3

    .line 656
    .local v3, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    sget-object v4, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    invoke-virtual {v3, v4}, Landroidx/media3/common/AdPlaybackState;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 657
    goto :goto_0

    .line 659
    :cond_0
    invoke-virtual {v3}, Landroidx/media3/common/AdPlaybackState;->endsWithLivePostrollPlaceHolder()Z

    move-result v4

    .line 660
    .local v4, "isLiveStream":Z
    if-nez v4, :cond_1

    iget-object v5, v3, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    instance-of v5, v5, Ljava/lang/String;

    if-eqz v5, :cond_1

    .line 661
    new-instance v5, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;

    iget-object v6, v3, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    .line 662
    invoke-virtual {v3}, Landroidx/media3/common/AdPlaybackState;->copy()Landroidx/media3/common/AdPlaybackState;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsResumptionState;-><init>(Ljava/lang/String;Landroidx/media3/common/AdPlaybackState;)V

    .line 661
    invoke-virtual {v0, v5}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    goto :goto_2

    .line 664
    :cond_1
    nop

    .line 666
    if-eqz v4, :cond_2

    .line 669
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getAdsResumptionStates(): ignoring active ad playback state of live stream. adsId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    .line 672
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getAdsResumptionStates(): ignoring active ad playback state when creating resumption states. `adsId` is not of type String: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-static {v6}, Landroidx/media3/common/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 664
    :goto_1
    const-string v6, "HlsInterstitiaAdsLoader"

    invoke-static {v6, v5}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    .end local v2    # "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .end local v3    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v4    # "isLiveStream":Z
    :goto_2
    goto :goto_0

    .line 675
    :cond_3
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    return-object v1
.end method

.method getAssetListInterstitial(Ljava/lang/Object;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .locals 5
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "id"    # Ljava/lang/String;

    .line 1968
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 1969
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 1970
    .local v2, "lastProcessedPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    :goto_0
    if-nez v2, :cond_1

    .line 1971
    return-object v1

    .line 1973
    :cond_1
    invoke-static {v2, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getInterstitialById(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    move-result-object v3

    .line 1974
    .local v3, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    if-eqz v3, :cond_2

    iget-object v4, v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->assetListUri:Landroid/net/Uri;

    if-eqz v4, :cond_2

    move-object v1, v3

    :cond_2
    return-object v1
.end method

.method public handleContentTimelineChanged(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Landroidx/media3/common/Timeline;)Z
    .locals 24
    .param p1, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p2, "timeline"    # Landroidx/media3/common/Timeline;

    .line 1208
    move-object/from16 v11, p0

    move-object/from16 v12, p2

    invoke-virtual/range {p1 .. p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getAdsId()Ljava/lang/Object;

    move-result-object v13

    .line 1209
    .local v13, "adsId":Ljava/lang/Object;
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, v13}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v14

    .line 1210
    .local v14, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    iget-boolean v0, v11, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1211
    if-eqz v14, :cond_0

    invoke-static {v14}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1212
    invoke-static {v14}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    move-result-object v0

    .line 1213
    .local v0, "eventListener":Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;
    iget-object v2, v11, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    .line 1214
    invoke-virtual {v2, v13}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->stopContentSource(Ljava/lang/Object;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/AdPlaybackState;

    .line 1215
    .local v2, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    sget-object v3, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    invoke-virtual {v2, v3}, Landroidx/media3/common/AdPlaybackState;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1217
    new-instance v3, Landroidx/media3/common/AdPlaybackState;

    new-array v4, v1, [J

    invoke-direct {v3, v13, v4}, Landroidx/media3/common/AdPlaybackState;-><init>(Ljava/lang/Object;[J)V

    invoke-interface {v0, v3}, Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;->onAdPlaybackState(Landroidx/media3/common/AdPlaybackState;)V

    .line 1220
    .end local v0    # "eventListener":Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;
    .end local v2    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :cond_0
    return v1

    .line 1223
    :cond_1
    invoke-static {v14}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 1224
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    sget-object v2, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    invoke-virtual {v0, v2}, Landroidx/media3/common/AdPlaybackState;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1225
    invoke-virtual {v0}, Landroidx/media3/common/AdPlaybackState;->endsWithLivePostrollPlaceHolder()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1227
    return v1

    .line 1230
    :cond_2
    sget-object v2, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    invoke-virtual {v0, v2}, Landroidx/media3/common/AdPlaybackState;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1232
    new-instance v2, Landroidx/media3/common/AdPlaybackState;

    new-array v3, v1, [J

    invoke-direct {v2, v13, v3}, Landroidx/media3/common/AdPlaybackState;-><init>(Ljava/lang/Object;[J)V

    move-object v0, v2

    .line 1233
    invoke-virtual/range {p1 .. p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v2

    invoke-static {v2, v12}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isLiveMediaItem(Landroidx/media3/common/MediaItem;Landroidx/media3/common/Timeline;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1234
    nop

    .line 1235
    invoke-virtual {v0, v1}, Landroidx/media3/common/AdPlaybackState;->withLivePostrollPlaceholderAppended(Z)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    move-object v15, v0

    goto :goto_0

    .line 1233
    :cond_3
    move-object v15, v0

    goto :goto_0

    .line 1230
    :cond_4
    move-object v15, v0

    .line 1239
    .end local v0    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v15, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :goto_0
    new-instance v0, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v0}, Landroidx/media3/common/Timeline$Window;-><init>()V

    invoke-virtual {v12, v1, v0}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v9

    .line 1240
    .local v9, "window":Landroidx/media3/common/Timeline$Window;
    iget-object v0, v9, Landroidx/media3/common/Timeline$Window;->manifest:Ljava/lang/Object;

    instance-of v0, v0, Landroidx/media3/exoplayer/hls/HlsManifest;

    if-eqz v0, :cond_b

    .line 1241
    iget-object v0, v9, Landroidx/media3/common/Timeline$Window;->manifest:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/exoplayer/hls/HlsManifest;

    iget-object v10, v0, Landroidx/media3/exoplayer/hls/HlsManifest;->mediaPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 1242
    .local v10, "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    invoke-static {v14, v10}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$302(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 1243
    iget-object v0, v14, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v7

    .line 1245
    .local v7, "assetListCount":I
    invoke-virtual {v9}, Landroidx/media3/common/Timeline$Window;->isLive()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1246
    iget-object v1, v9, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-wide v5, v9, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    iget-wide v3, v9, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    move-object/from16 v0, p0

    move-object v2, v10

    move-wide/from16 v16, v3

    move-object v3, v15

    move-object v4, v14

    move v12, v7

    .end local v7    # "assetListCount":I
    .local v12, "assetListCount":I
    move-wide/from16 v7, v16

    invoke-direct/range {v0 .. v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->mapInterstitialsForLive(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/common/AdPlaybackState;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;JJ)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    move-object/from16 v19, v10

    move-object/from16 v18, v15

    move-object v15, v9

    goto :goto_1

    .line 1253
    .end local v12    # "assetListCount":I
    .restart local v7    # "assetListCount":I
    :cond_5
    move v12, v7

    .end local v7    # "assetListCount":I
    .restart local v12    # "assetListCount":I
    iget-object v1, v9, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-wide v5, v9, Landroidx/media3/common/Timeline$Window;->durationUs:J

    iget-wide v7, v9, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    iget-wide v3, v9, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    move-object/from16 v0, p0

    move-object v2, v10

    move-wide/from16 v16, v3

    move-object v3, v15

    move-object v4, v14

    move-object/from16 v19, v10

    move-object/from16 v18, v15

    move-object v15, v9

    .end local v9    # "window":Landroidx/media3/common/Timeline$Window;
    .end local v10    # "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .local v15, "window":Landroidx/media3/common/Timeline$Window;
    .local v18, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v19, "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    move-wide/from16 v9, v16

    invoke-direct/range {v0 .. v10}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->mapInterstitialsForVod(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/common/AdPlaybackState;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;JJJ)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    :goto_1
    move-object v8, v0

    .line 1261
    .end local v18    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .local v8, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    iget-object v9, v11, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1262
    .local v9, "player":Landroidx/media3/common/Player;
    iget-object v0, v14, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v0

    if-eq v12, v0, :cond_c

    if-eqz v9, :cond_c

    iget-object v0, v15, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 1264
    invoke-interface {v9}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1266
    invoke-interface {v9}, Landroidx/media3/common/Player;->getCurrentPeriodIndex()I

    move-result v10

    .line 1267
    .local v10, "currentPublicPeriodIndex":I
    invoke-interface {v9}, Landroidx/media3/common/Player;->getContentPosition()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v0

    .line 1268
    .local v0, "contentPositionUs":J
    nop

    .line 1269
    invoke-interface {v9}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v2

    new-instance v3, Landroidx/media3/common/Timeline$Period;

    invoke-direct {v3}, Landroidx/media3/common/Timeline$Period;-><init>()V

    invoke-virtual {v2, v10, v3}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    move-result-object v6

    .line 1270
    .local v6, "publicPeriod":Landroidx/media3/common/Timeline$Period;
    iget-wide v2, v6, Landroidx/media3/common/Timeline$Period;->positionInWindowUs:J

    neg-long v2, v2

    .line 1271
    .local v2, "publicPositionInFirstPeriod":J
    iget-boolean v4, v6, Landroidx/media3/common/Timeline$Period;->isPlaceholder:Z

    if-eqz v4, :cond_a

    .line 1272
    iget-wide v4, v15, Landroidx/media3/common/Timeline$Window;->durationUs:J

    cmp-long v4, v0, v4

    if-ltz v4, :cond_6

    .line 1273
    iget-wide v4, v15, Landroidx/media3/common/Timeline$Window;->durationUs:J

    const-wide/16 v16, 0x1

    sub-long v0, v4, v16

    .line 1275
    :cond_6
    invoke-virtual {v15}, Landroidx/media3/common/Timeline$Window;->isLive()Z

    move-result v4

    if-eqz v4, :cond_7

    iget-wide v4, v15, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    goto :goto_2

    :cond_7
    move-wide v4, v0

    .line 1276
    .local v4, "startPositionUs":J
    :goto_2
    nop

    .line 1278
    invoke-virtual {v15}, Landroidx/media3/common/Timeline$Window;->isLive()Z

    move-result v7

    if-eqz v7, :cond_8

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v22, v0

    move-wide/from16 v0, v16

    move-wide/from16 v16, v22

    goto :goto_3

    :cond_8
    move-wide/from16 v16, v0

    .end local v0    # "contentPositionUs":J
    .local v16, "contentPositionUs":J
    iget-wide v0, v15, Landroidx/media3/common/Timeline$Window;->durationUs:J

    .line 1277
    :goto_3
    invoke-virtual {v8, v4, v5, v0, v1}, Landroidx/media3/common/AdPlaybackState;->getAdGroupIndexForPositionUs(JJ)I

    move-result v0

    .line 1281
    .local v0, "adGroupIndex":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    .line 1282
    invoke-virtual {v8, v0}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v1

    move v7, v0

    .end local v0    # "adGroupIndex":I
    .local v7, "adGroupIndex":I
    iget-wide v0, v1, Landroidx/media3/common/AdPlaybackState$AdGroup;->timeUs:J

    goto :goto_4

    .line 1283
    .end local v7    # "adGroupIndex":I
    .restart local v0    # "adGroupIndex":I
    :cond_9
    move v7, v0

    .end local v0    # "adGroupIndex":I
    .restart local v7    # "adGroupIndex":I
    move-wide v0, v4

    :goto_4
    nop

    .line 1284
    .end local v16    # "contentPositionUs":J
    .local v0, "contentPositionUs":J
    iget-wide v2, v15, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    move-wide/from16 v16, v0

    move-wide/from16 v20, v2

    goto :goto_5

    .line 1271
    .end local v4    # "startPositionUs":J
    .end local v7    # "adGroupIndex":I
    :cond_a
    move-wide/from16 v16, v0

    move-wide/from16 v20, v2

    .line 1286
    .end local v0    # "contentPositionUs":J
    .end local v2    # "publicPositionInFirstPeriod":J
    .restart local v16    # "contentPositionUs":J
    .local v20, "publicPositionInFirstPeriod":J
    :goto_5
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object v1, v13

    move-object/from16 v2, p2

    move-wide/from16 v4, v20

    move-object/from16 v18, v6

    .end local v6    # "publicPeriod":Landroidx/media3/common/Timeline$Period;
    .local v18, "publicPeriod":Landroidx/media3/common/Timeline$Period;
    move-wide/from16 v6, v16

    invoke-direct/range {v0 .. v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->maybeExecuteOrSetNextAssetListResolutionMessage(Ljava/lang/Object;Landroidx/media3/common/Timeline;IJJ)V

    goto :goto_6

    .line 1240
    .end local v8    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v10    # "currentPublicPeriodIndex":I
    .end local v12    # "assetListCount":I
    .end local v16    # "contentPositionUs":J
    .end local v18    # "publicPeriod":Landroidx/media3/common/Timeline$Period;
    .end local v19    # "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .end local v20    # "publicPositionInFirstPeriod":J
    .local v9, "window":Landroidx/media3/common/Timeline$Window;
    .local v15, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :cond_b
    move-object/from16 v18, v15

    move-object v15, v9

    .end local v9    # "window":Landroidx/media3/common/Timeline$Window;
    .local v15, "window":Landroidx/media3/common/Timeline$Window;
    .local v18, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    move-object/from16 v8, v18

    .line 1290
    .end local v18    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .restart local v8    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :cond_c
    :goto_6
    invoke-direct {v11, v13, v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    move-result v0

    .line 1291
    .local v0, "adPlaybackStateUpdated":Z
    iget-object v1, v11, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v1, v13}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isUnsupportedContentMediaSource(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 1292
    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda3;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v1, v2, v13, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Ljava/lang/Object;Landroidx/media3/common/Timeline;)V

    invoke-direct {v11, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyListeners(Landroidx/media3/common/util/Consumer;)V

    goto :goto_7

    .line 1291
    :cond_d
    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 1296
    :goto_7
    return v0
.end method

.method public handlePrepareComplete(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;II)V
    .locals 2
    .param p1, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I

    .line 1302
    invoke-virtual {p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getAdsId()Ljava/lang/Object;

    move-result-object v0

    .line 1303
    .local v0, "adsId":Ljava/lang/Object;
    iget-boolean v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isUnsupportedContentMediaSource(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1304
    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda10;

    invoke-direct {v1, p1, v0, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda10;-><init>(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Ljava/lang/Object;II)V

    invoke-direct {p0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyListeners(Landroidx/media3/common/util/Consumer;)V

    .line 1309
    :cond_0
    return-void
.end method

.method public handlePrepareError(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;IILjava/io/IOException;)V
    .locals 10
    .param p1, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I
    .param p4, "exception"    # Ljava/io/IOException;

    .line 1317
    invoke-virtual {p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getAdsId()Ljava/lang/Object;

    move-result-object v6

    .line 1318
    .local v6, "adsId":Ljava/lang/Object;
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v7

    .line 1319
    .local v7, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    nop

    .line 1320
    invoke-static {v7}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Landroidx/media3/common/AdPlaybackState;->withAdLoadError(II)Landroidx/media3/common/AdPlaybackState;

    move-result-object v8

    .line 1321
    .local v8, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-direct {p0, v6, v8}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 1322
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isUnsupportedContentMediaSource(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1323
    new-instance v9, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda2;

    move-object v0, v9

    move-object v1, p1

    move-object v2, v6

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Ljava/lang/Object;IILjava/io/IOException;)V

    invoke-direct {p0, v9}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyListeners(Landroidx/media3/common/util/Consumer;)V

    .line 1328
    :cond_0
    return-void
.end method

.method public isReleased()Z
    .locals 1

    .line 1390
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    return v0
.end method

.method synthetic lambda$getNextAssetResolution$13$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)V
    .locals 2
    .param p1, "session"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p2, "assetListData"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    .line 1481
    nop

    .line 1482
    invoke-static {p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;->access$900(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->removeUnresolvedAssetList(J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    move-result-object v0

    .line 1483
    .local v0, "resolvedAssetListData":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;
    if-eqz v0, :cond_0

    .line 1484
    invoke-direct {p0, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->startLoadingAssetList(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;)V

    .line 1486
    :cond_0
    return-void
.end method

.method synthetic lambda$setWithAssetListResetAsync$0$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader(Ljava/lang/Object;ILandroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)V
    .locals 2
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .param p3, "completer"    # Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    .line 1046
    :try_start_0
    invoke-virtual {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->setWithAssetListReset(Ljava/lang/Object;I)Z

    move-result v0

    .line 1047
    .local v0, "result":Z
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->set(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1050
    nop

    .end local v0    # "result":Z
    goto :goto_0

    .line 1048
    :catch_0
    move-exception v0

    .line 1049
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {p3, v0}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->setException(Ljava/lang/Throwable;)Z

    .line 1051
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_0
    return-void
.end method

.method synthetic lambda$setWithAssetListResetAsync$2$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader(Ljava/lang/Object;ILandroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;
    .locals 4
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .param p3, "completer"    # Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1042
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda12;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;ILandroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)V

    .line 1053
    .local v0, "resetTask":Ljava/lang/Runnable;
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->handler:Landroid/os/Handler;

    .line 1054
    .local v1, "handler":Landroid/os/Handler;
    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1057
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda13;

    invoke-direct {v2, v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda13;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 1058
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 1057
    invoke-virtual {p3, v2, v3}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->addCancellationListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 1060
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setWithAssetListReset for adsId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " at index="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method synthetic lambda$setWithAssetListResetAsync$3$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader(Ljava/lang/Object;Ljava/lang/String;Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)V
    .locals 2
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "interstitialsId"    # Ljava/lang/String;
    .param p3, "completer"    # Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;

    .line 1096
    :try_start_0
    invoke-virtual {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->setWithAssetListReset(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    .line 1097
    .local v0, "result":Z
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->set(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1100
    nop

    .end local v0    # "result":Z
    goto :goto_0

    .line 1098
    :catch_0
    move-exception v0

    .line 1099
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {p3, v0}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->setException(Ljava/lang/Throwable;)Z

    .line 1101
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_0
    return-void
.end method

.method synthetic lambda$setWithAssetListResetAsync$5$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader(Ljava/lang/Object;Ljava/lang/String;Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)Ljava/lang/Object;
    .locals 4
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "interstitialsId"    # Ljava/lang/String;
    .param p3, "completer"    # Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1092
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;Ljava/lang/String;Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;)V

    .line 1103
    .local v0, "resetTask":Ljava/lang/Runnable;
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->handler:Landroid/os/Handler;

    .line 1104
    .local v1, "handler":Landroid/os/Handler;
    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1107
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 1108
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 1107
    invoke-virtual {p3, v2, v3}, Landroidx/concurrent/futures/CallbackToFutureAdapter$Completer;->addCancellationListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 1110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setWithAssetListReset for adsId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " with interstitialsId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public release()V
    .locals 2

    .line 1372
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isIdle()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1373
    iput-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1375
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->clearAllAdResumptionStates()V

    .line 1376
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->cancelPendingAssetListResolutionMessage()V

    .line 1377
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    if-eqz v0, :cond_1

    .line 1378
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/upstream/Loader;->release()V

    .line 1379
    iput-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->loader:Landroidx/media3/exoplayer/upstream/Loader;

    .line 1381
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    .line 1382
    return-void
.end method

.method public removeAdResumptionState(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "adsId"    # Ljava/lang/Object;

    .line 729
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public removeListener(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 1
    .param p1, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 598
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 599
    return-void
.end method

.method public setPlayer(Landroidx/media3/common/Player;)V
    .locals 5
    .param p1, "player"    # Landroidx/media3/common/Player;

    .line 614
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 615
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    instance-of v2, p1, Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v1

    :goto_1
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 616
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 617
    return-void

    .line 619
    :cond_2
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 620
    .local v2, "localPlayer":Landroidx/media3/common/Player;
    if-eqz v2, :cond_3

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isIdle()Z

    move-result v3

    if-nez v3, :cond_3

    .line 621
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->playerListener:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;

    invoke-interface {v2, v3}, Landroidx/media3/common/Player;->removeListener(Landroidx/media3/common/Player$Listener;)V

    .line 624
    :cond_3
    if-eqz p1, :cond_5

    invoke-interface {p1}, Landroidx/media3/common/Player;->getApplicationLooper()Landroid/os/Looper;

    move-result-object v3

    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->handler:Landroid/os/Handler;

    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v4

    if-ne v3, v4, :cond_4

    goto :goto_2

    :cond_4
    move v3, v0

    goto :goto_3

    :cond_5
    :goto_2
    move v3, v1

    :goto_3
    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 625
    if-eqz p1, :cond_7

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isIdle()Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_4

    :cond_6
    move v1, v0

    :cond_7
    :goto_4
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 626
    move-object v0, p1

    check-cast v0, Landroidx/media3/exoplayer/ExoPlayer;

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 627
    return-void
.end method

.method public varargs setSupportedContentTypes([I)V
    .locals 4
    .param p1, "contentTypes"    # [I

    .line 631
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p1, v1

    .line 632
    .local v2, "contentType":I
    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 633
    return-void

    .line 631
    .end local v2    # "contentType":I
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 636
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public setWithAssetListReset(Ljava/lang/Object;I)Z
    .locals 6
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I

    .line 914
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 915
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 916
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v2

    sget-object v3, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    invoke-virtual {v2, v3}, Landroidx/media3/common/AdPlaybackState;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    if-ltz p2, :cond_2

    .line 918
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v2

    iget v2, v2, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    if-lt p2, v2, :cond_0

    goto :goto_1

    .line 927
    :cond_0
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v2

    .line 928
    .local v2, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-virtual {v2, p2}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v3

    .line 929
    .local v3, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    iget-object v4, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->ids:[Ljava/lang/String;

    aget-object v4, v4, v1

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, p1, v4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getAssetListInterstitial(Ljava/lang/Object;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    move-result-object v4

    .line 930
    .local v4, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    if-eqz v4, :cond_1

    .line 931
    invoke-direct {p0, v4, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->validateAdGroupForReset(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/common/AdPlaybackState$AdGroup;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 932
    invoke-direct {p0, v4, p2, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->setWithAssetListReset(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;ILandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 930
    :goto_0
    return v1

    .line 919
    .end local v2    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v3    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    .end local v4    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    :cond_2
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no ad playback state or ad group found for ads ID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " with adGroupIndex="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HlsInterstitiaAdsLoader"

    invoke-static {v3, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    return v1
.end method

.method public setWithAssetListReset(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 9
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "interstitialsId"    # Ljava/lang/String;

    .line 989
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 990
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    const-string v1, "HlsInterstitiaAdsLoader"

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v3

    sget-object v4, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    invoke-virtual {v3, v4}, Landroidx/media3/common/AdPlaybackState;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    .line 994
    :cond_0
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v3

    .line 995
    .local v3, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-virtual {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getAssetListInterstitial(Ljava/lang/Object;Ljava/lang/String;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    move-result-object v4

    .line 996
    .local v4, "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    if-nez v4, :cond_1

    .line 997
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "asset list interstitial with ID \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\' not found"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 998
    return v2

    .line 1000
    :cond_1
    const/4 v1, -0x1

    .line 1001
    .local v1, "adGroupIndex":I
    iget v5, v3, Landroidx/media3/common/AdPlaybackState;->removedAdGroupCount:I

    .local v5, "i":I
    :goto_0
    iget v6, v3, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    if-ge v5, v6, :cond_4

    .line 1002
    invoke-virtual {v3, v5}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v6

    iget-object v7, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroidx/media3/common/AdPlaybackState$AdGroup;->getIndexOfAdId(Ljava/lang/String;)I

    move-result v6

    .line 1003
    .local v6, "adIndexInAdGroup":I
    const/4 v7, -0x1

    if-eq v6, v7, :cond_3

    .line 1004
    invoke-virtual {v3, v5}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v7

    .line 1005
    .local v7, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    invoke-direct {p0, v4, v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->validateAdGroupForReset(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;Landroidx/media3/common/AdPlaybackState$AdGroup;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 1006
    return v2

    .line 1009
    :cond_2
    move v1, v5

    .line 1010
    goto :goto_1

    .line 1001
    .end local v6    # "adIndexInAdGroup":I
    .end local v7    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1013
    .end local v5    # "i":I
    :cond_4
    :goto_1
    invoke-direct {p0, v4, v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->setWithAssetListReset(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;ILandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Z

    move-result v2

    return v2

    .line 991
    .end local v1    # "adGroupIndex":I
    .end local v3    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v4    # "interstitial":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    :cond_5
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no ad playback state found for ads ID "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 992
    return v2
.end method

.method public setWithAssetListResetAsync(Ljava/lang/Object;I)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I)",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1039
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda9;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;I)V

    invoke-static {v0}, Landroidx/concurrent/futures/CallbackToFutureAdapter;->getFuture(Landroidx/concurrent/futures/CallbackToFutureAdapter$Resolver;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    return-object v0
.end method

.method public setWithAssetListResetAsync(Ljava/lang/Object;Ljava/lang/String;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "interstitialsId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1089
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/concurrent/futures/CallbackToFutureAdapter;->getFuture(Landroidx/concurrent/futures/CallbackToFutureAdapter$Resolver;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    return-object v0
.end method

.method public setWithAvailableAdGroup(I)V
    .locals 7
    .param p1, "adGroupIndex"    # I

    .line 871
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 872
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getAdPlaybackState()Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 873
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    if-eqz v0, :cond_6

    .line 874
    iget v3, v0, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    if-ge p1, v3, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 875
    invoke-virtual {v0, p1}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v3

    .line 876
    .local v3, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    const/4 v4, 0x0

    .local v4, "adIndexInAdGroup":I
    :goto_2
    iget-object v5, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    array-length v5, v5

    if-ge v4, v5, :cond_5

    .line 877
    iget-object v5, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v5, v5, v4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_2

    iget-object v5, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v5, v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_4

    :cond_2
    iget-object v5, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->mediaItems:[Landroidx/media3/common/MediaItem;

    aget-object v5, v5, v4

    if-eqz v5, :cond_4

    .line 880
    iget-object v5, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->mediaItems:[Landroidx/media3/common/MediaItem;

    aget-object v5, v5, v4

    .line 881
    .local v5, "mediaItem":Landroidx/media3/common/MediaItem;
    if-eqz v5, :cond_3

    move v6, v2

    goto :goto_3

    :cond_3
    move v6, v1

    :goto_3
    invoke-static {v6}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 882
    nop

    .line 883
    invoke-virtual {v0, p1, v4, v5}, Landroidx/media3/common/AdPlaybackState;->withAvailableAdMediaItem(IILandroidx/media3/common/MediaItem;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 876
    .end local v5    # "mediaItem":Landroidx/media3/common/MediaItem;
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 886
    .end local v4    # "adIndexInAdGroup":I
    :cond_5
    iget-object v1, v0, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 887
    invoke-direct {p0, v0, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->removeUnresolvedAssetListOfAdGroup(Landroidx/media3/common/AdPlaybackState;Landroidx/media3/common/AdPlaybackState$AdGroup;)V

    .line 889
    .end local v3    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    :cond_6
    return-void
.end method

.method public setWithAvailableAdMediaItem(IILandroidx/media3/common/MediaItem;)V
    .locals 5
    .param p1, "adGroupIndex"    # I
    .param p2, "adIndexInAdGroup"    # I
    .param p3, "mediaItem"    # Landroidx/media3/common/MediaItem;

    .line 838
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 839
    if-eqz p3, :cond_1

    .line 840
    invoke-static {p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isHlsMediaItem(Landroidx/media3/common/MediaItem;)Z

    move-result v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 842
    :cond_1
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getAdPlaybackState()Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 843
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    if-eqz v0, :cond_6

    .line 844
    iget v3, v0, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    if-ge p1, v3, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    move v3, v1

    :goto_1
    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 845
    invoke-virtual {v0, p1}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v3

    .line 846
    .local v3, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    iget v4, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->count:I

    if-ge p2, v4, :cond_3

    move v4, v2

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 847
    if-nez p3, :cond_5

    .line 848
    iget-object v4, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->mediaItems:[Landroidx/media3/common/MediaItem;

    aget-object p3, v4, p2

    .line 849
    if-eqz p3, :cond_4

    move v1, v2

    :cond_4
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 851
    :cond_5
    iget-object v1, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, p2

    if-eq v1, v2, :cond_6

    .line 852
    nop

    .line 853
    invoke-virtual {v0, p1, p2, p3}, Landroidx/media3/common/AdPlaybackState;->withAvailableAdMediaItem(IILandroidx/media3/common/MediaItem;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 854
    iget-object v1, v0, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 855
    invoke-direct {p0, v0, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->removeUnresolvedAssetListOfAdGroup(Landroidx/media3/common/AdPlaybackState;Landroidx/media3/common/AdPlaybackState$AdGroup;)V

    .line 858
    .end local v3    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    :cond_6
    return-void
.end method

.method public setWithSkippedAd(II)V
    .locals 5
    .param p1, "adGroupIndex"    # I
    .param p2, "adIndexInAdGroup"    # I

    .line 776
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 777
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getAdPlaybackState()Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 778
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    if-eqz v0, :cond_5

    .line 779
    iget v3, v0, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    if-ge p1, v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 780
    invoke-virtual {v0, p1}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v3

    .line 781
    .local v3, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    iget v4, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->count:I

    if-ge p2, v4, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 782
    iget-object v1, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, p2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_4

    iget-object v1, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, p2

    const/4 v2, 0x4

    if-ne v1, v2, :cond_3

    goto :goto_3

    .line 793
    :cond_3
    iget-object v1, v3, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v1, v1, p2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5

    .line 794
    invoke-virtual {v0, p1, p2}, Landroidx/media3/common/AdPlaybackState;->withSkippedAd(II)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 795
    iget-object v1, v0, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 796
    invoke-direct {p0, v0, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->removeUnresolvedAssetListOfAdGroup(Landroidx/media3/common/AdPlaybackState;Landroidx/media3/common/AdPlaybackState$AdGroup;)V

    goto :goto_4

    .line 784
    :cond_4
    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ignoring request to set ad for state AD_STATE_SKIPPED for played or failed ad at adGroupIndex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", adIndexInAgGroup="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HlsInterstitiaAdsLoader"

    invoke-static {v2, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 791
    return-void

    .line 799
    .end local v3    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    :cond_5
    :goto_4
    return-void
.end method

.method public setWithSkippedAdGroup(I)V
    .locals 4
    .param p1, "adGroupIndex"    # I

    .line 813
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 814
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->getAdPlaybackState()Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 815
    .local v0, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    if-eqz v0, :cond_2

    .line 816
    iget v3, v0, Landroidx/media3/common/AdPlaybackState;->adGroupCount:I

    if-ge p1, v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 817
    invoke-virtual {v0, p1}, Landroidx/media3/common/AdPlaybackState;->withSkippedAdGroup(I)Landroidx/media3/common/AdPlaybackState;

    move-result-object v0

    .line 818
    invoke-virtual {v0, p1}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v1

    .line 819
    .local v1, "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    iget-object v2, v0, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 820
    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->removeUnresolvedAssetListOfAdGroup(Landroidx/media3/common/AdPlaybackState;Landroidx/media3/common/AdPlaybackState$AdGroup;)V

    .line 822
    .end local v1    # "adGroup":Landroidx/media3/common/AdPlaybackState$AdGroup;
    :cond_2
    return-void
.end method

.method public skipCurrentAd()V
    .locals 2

    .line 743
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 744
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlayingAd()Z

    move-result v0

    if-nez v0, :cond_0

    .line 745
    return-void

    .line 747
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentAdGroupIndex()I

    move-result v0

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentAdIndexInAdGroup()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->setWithSkippedAd(II)V

    .line 748
    return-void
.end method

.method public skipCurrentAdGroup()V
    .locals 1

    .line 756
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 757
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlayingAd()Z

    move-result v0

    if-nez v0, :cond_0

    .line 758
    return-void

    .line 760
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentAdGroupIndex()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->setWithSkippedAdGroup(I)V

    .line 761
    return-void
.end method

.method public start(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Landroidx/media3/datasource/DataSpec;Ljava/lang/Object;Landroidx/media3/common/AdViewProvider;Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;)V
    .locals 4
    .param p1, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p2, "adTagDataSpec"    # Landroidx/media3/datasource/DataSpec;
    .param p3, "adsId"    # Ljava/lang/Object;
    .param p4, "adViewProvider"    # Landroidx/media3/common/AdViewProvider;
    .param p5, "eventListener"    # Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    .line 1169
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1171
    new-instance v0, Landroidx/media3/common/AdPlaybackState;

    new-array v1, v1, [J

    invoke-direct {v0, p3, v1}, Landroidx/media3/common/AdPlaybackState;-><init>(Ljava/lang/Object;[J)V

    invoke-interface {p5, v0}, Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;->onAdPlaybackState(Landroidx/media3/common/AdPlaybackState;)V

    .line 1172
    return-void

    .line 1174
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isStartedContentMediaSource(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1180
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isIdle()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1182
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    const-string v2, "setPlayer(Player) needs to be called"

    invoke-static {v0, v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/ExoPlayer;

    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->playerListener:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;

    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 1184
    :cond_1
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    .line 1185
    invoke-virtual {p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v2

    .line 1184
    invoke-virtual {v0, p3, v2, p5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->startContentSource(Ljava/lang/Object;Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;)V

    .line 1186
    invoke-virtual {p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    .line 1187
    .local v0, "mediaItem":Landroidx/media3/common/MediaItem;
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isHlsMediaItem(Landroidx/media3/common/MediaItem;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1188
    instance-of v1, p3, Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    invoke-interface {v1, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1190
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    invoke-interface {v1, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/AdPlaybackState;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/common/AdPlaybackState;

    invoke-direct {p0, p3, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    goto :goto_0

    .line 1193
    :cond_2
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v1, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v1

    .line 1194
    .local v1, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v1, :cond_3

    .line 1195
    sget-object v2, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    invoke-static {v1, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$102(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/common/AdPlaybackState;)Landroidx/media3/common/AdPlaybackState;

    .line 1198
    .end local v1    # "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    :cond_3
    :goto_0
    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0, p3, p4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/AdViewProvider;)V

    invoke-direct {p0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyListeners(Landroidx/media3/common/util/Consumer;)V

    goto :goto_1

    .line 1200
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported media item. Playing without ads for adsId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "HlsInterstitiaAdsLoader"

    invoke-static {v3, v2}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1201
    new-instance v2, Landroidx/media3/common/AdPlaybackState;

    new-array v1, v1, [J

    invoke-direct {v2, p3, v1}, Landroidx/media3/common/AdPlaybackState;-><init>(Ljava/lang/Object;[J)V

    invoke-direct {p0, p3, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->putAndNotifyAdPlaybackStateUpdate(Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 1202
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v1, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->addUnsupportedContentMediaSource(Ljava/lang/Object;)V

    .line 1204
    :goto_1
    return-void

    .line 1175
    .end local v0    # "mediaItem":Landroidx/media3/common/MediaItem;
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "media item with adsId=\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' already started. Make sure adsIds are unique within the same playlist."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public stop(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;)V
    .locals 7
    .param p1, "adsMediaSource"    # Landroidx/media3/exoplayer/source/ads/AdsMediaSource;
    .param p2, "eventListener"    # Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    .line 1332
    invoke-virtual {p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getAdsId()Ljava/lang/Object;

    move-result-object v0

    .line 1333
    .local v0, "adsId":Ljava/lang/Object;
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isStartedContentMediaSource(Ljava/lang/Object;)Z

    move-result v1

    .line 1334
    .local v1, "isStarted":Z
    if-nez v1, :cond_1

    iget-boolean v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 1335
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    .line 1336
    invoke-virtual {v2, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isUnsupportedContentMediaSource(Ljava/lang/Object;)Z

    move-result v2

    .line 1338
    .local v2, "wasUnsupportedSource":Z
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v3, v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->stopContentSource(Ljava/lang/Object;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v3

    .line 1339
    .local v3, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1340
    .local v4, "player":Landroidx/media3/common/Player;
    if-eqz v4, :cond_2

    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->adsMediaSourceSessionManager:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    invoke-virtual {v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->isIdle()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1341
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->playerListener:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;

    invoke-interface {v4, v5}, Landroidx/media3/common/Player;->removeListener(Landroidx/media3/common/Player$Listener;)V

    .line 1342
    iget-boolean v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    if-eqz v5, :cond_2

    .line 1343
    const/4 v5, 0x0

    iput-object v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1346
    :cond_2
    iget-boolean v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->isReleased:Z

    if-nez v5, :cond_4

    if-nez v2, :cond_4

    .line 1347
    if-eqz v3, :cond_3

    instance-of v5, v0, Ljava/lang/String;

    if-eqz v5, :cond_3

    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    .line 1349
    invoke-interface {v5, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1351
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->resumptionStates:Ljava/util/Map;

    invoke-interface {v5, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1353
    :cond_3
    new-instance v5, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda8;

    invoke-direct {v5, p1, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$$ExternalSyntheticLambda8;-><init>(Landroidx/media3/exoplayer/source/ads/AdsMediaSource;Landroidx/media3/common/AdPlaybackState;)V

    invoke-direct {p0, v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->notifyListeners(Landroidx/media3/common/util/Consumer;)V

    .line 1360
    :cond_4
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

    if-eqz v5, :cond_5

    .line 1362
    invoke-virtual {p1}, Landroidx/media3/exoplayer/source/ads/AdsMediaSource;->getMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v5

    iget-object v6, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->pendingAssetListResolutionMessage:Landroidx/media3/exoplayer/PlayerMessage;

    .line 1363
    invoke-static {v6}, Landroidx/media3/common/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/exoplayer/PlayerMessage;

    invoke-virtual {v6}, Landroidx/media3/exoplayer/PlayerMessage;->getPayload()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/media3/common/MediaItem;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1364
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->cancelPendingAssetListResolutionMessage()V

    .line 1366
    :cond_5
    return-void
.end method
