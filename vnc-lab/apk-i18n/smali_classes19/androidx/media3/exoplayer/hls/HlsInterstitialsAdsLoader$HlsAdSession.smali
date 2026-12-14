.class final Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
.super Ljava/lang/Object;
.source "HlsInterstitialsAdsLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HlsAdSession"
.end annotation


# instance fields
.field private adPlaybackState:Landroidx/media3/common/AdPlaybackState;

.field private final adsId:Ljava/lang/Object;

.field private final assetListDurations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field private awaitingFirstAdToStart:Z

.field private final contentMediaItem:Landroidx/media3/common/MediaItem;

.field private final eventListener:Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

.field private final insertedInterstitialIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastProcessedPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

.field final pendingSnapInResolutions:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Long;",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;",
            ">;"
        }
    .end annotation
.end field

.field final unresolvedAssetLists:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Long;",
            "Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;)V
    .locals 1
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "contentMediaItem"    # Landroidx/media3/common/MediaItem;
    .param p3, "eventListener"    # Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    .line 2225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2218
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    .line 2226
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adsId:Ljava/lang/Object;

    .line 2227
    iput-object p2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->contentMediaItem:Landroidx/media3/common/MediaItem;

    .line 2228
    iput-object p3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->eventListener:Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    .line 2229
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->insertedInterstitialIds:Ljava/util/Set;

    .line 2230
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    .line 2231
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->pendingSnapInResolutions:Ljava/util/TreeMap;

    .line 2232
    sget-object v0, Landroidx/media3/common/AdPlaybackState;->NONE:Landroidx/media3/common/AdPlaybackState;

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    .line 2233
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->awaitingFirstAdToStart:Z

    .line 2234
    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 2207
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    return-object v0
.end method

.method static synthetic access$102(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/common/AdPlaybackState;)Landroidx/media3/common/AdPlaybackState;
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p1, "x1"    # Landroidx/media3/common/AdPlaybackState;

    .line 2207
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    return-object p1
.end method

.method static synthetic access$1100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 2207
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->insertedInterstitialIds:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$1300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;)J
    .locals 2
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 2207
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->getSumOfAssetListDurationsUs(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$2000(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Z
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 2207
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->awaitingFirstAdToStart:Z

    return v0
.end method

.method static synthetic access$2002(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Z)Z
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p1, "x1"    # Z

    .line 2207
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->awaitingFirstAdToStart:Z

    return p1
.end method

.method static synthetic access$2900(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;[J)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # [J

    .line 2207
    invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->setAssetListDurations(Ljava/lang/String;[J)V

    return-void
.end method

.method static synthetic access$300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 2207
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->lastProcessedPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    return-object v0
.end method

.method static synthetic access$302(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p1, "x1"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 2207
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->lastProcessedPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    return-object p1
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 2207
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->removeAssetListDurations(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 2207
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adsId:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    .line 2207
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->eventListener:Landroidx/media3/exoplayer/source/ads/AdsLoader$EventListener;

    return-object v0
.end method

.method private getSumOfAssetListDurationsUs(Ljava/lang/String;)J
    .locals 7
    .param p1, "interstitialId"    # Ljava/lang/String;

    .line 2305
    const-wide/16 v0, 0x0

    .line 2306
    .local v0, "totalDurationUs":J
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    .line 2307
    .local v2, "durations":[J
    if-nez v2, :cond_0

    .line 2308
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v3

    .line 2310
    :cond_0
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-wide v5, v2, v4

    .line 2311
    .local v5, "durationUs":J
    add-long/2addr v0, v5

    .line 2310
    .end local v5    # "durationUs":J
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2313
    :cond_1
    return-wide v0
.end method

.method private removeAssetListDurations(Ljava/lang/String;)V
    .locals 1
    .param p1, "interstitialId"    # Ljava/lang/String;

    .line 2292
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2293
    return-void
.end method

.method private setAssetListDurations(Ljava/lang/String;[J)V
    .locals 1
    .param p1, "interstitialId"    # Ljava/lang/String;
    .param p2, "durations"    # [J

    .line 2280
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->assetListDurations:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2281
    return-void
.end method


# virtual methods
.method addPendingSnapInResolution(JILandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;)V
    .locals 4
    .param p1, "resumeTimeUs"    # J
    .param p3, "adGroupIndex"    # I
    .param p4, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;

    .line 2332
    new-instance v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;

    iget-object v1, p4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;->id:Ljava/lang/String;

    invoke-direct {v0, p3, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;-><init>(ILjava/lang/String;)V

    .line 2335
    .local v0, "pendingSnapInResolution":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->pendingSnapInResolutions:Ljava/util/TreeMap;

    .line 2336
    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 2337
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;>;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2338
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2339
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2340
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 2341
    goto :goto_1

    .line 2343
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PendingSnapInResolution;>;"
    :cond_0
    goto :goto_0

    .line 2344
    :cond_1
    :goto_1
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->pendingSnapInResolutions:Ljava/util/TreeMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2345
    return-void
.end method

.method addUnresolvedAssetList(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;IIJJ)V
    .locals 14
    .param p1, "interstitial"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I
    .param p4, "adGroupTimeUs"    # J
    .param p6, "playlistTargetDurationUs"    # J

    .line 2249
    move-object v0, p0

    const-wide/high16 v1, -0x8000000000000000L

    cmp-long v1, p4, v1

    if-eqz v1, :cond_0

    move-wide/from16 v9, p4

    goto :goto_0

    :cond_0
    const-wide v1, 0x7fffffffffffffffL

    move-wide v9, v1

    .line 2250
    .local v9, "adGroupInsertionTimeUs":J
    :goto_0
    iget-object v1, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    .line 2251
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-instance v13, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    iget-object v4, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->contentMediaItem:Landroidx/media3/common/MediaItem;

    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->adsId:Ljava/lang/Object;

    move-object v3, v13

    move-object v6, p1

    move/from16 v7, p2

    move/from16 v8, p3

    move-wide/from16 v11, p6

    invoke-direct/range {v3 .. v12}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;-><init>(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Interstitial;IIJJ)V

    .line 2250
    invoke-virtual {v1, v2, v13}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2260
    return-void
.end method

.method getNextUnresolvedAssetListData(J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;
    .locals 2
    .param p1, "periodPositionUs"    # J

    .line 2238
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v0

    .line 2239
    .local v0, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Long;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;>;"
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method removeUnresolvedAssetList(J)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;
    .locals 4
    .param p1, "adGroupTimeUs"    # J

    .line 2266
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_0

    :cond_0
    move-wide v0, p1

    .line 2267
    .local v0, "adGroupInsertionTimeUs":J
    :goto_0
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->unresolvedAssetLists:Ljava/util/TreeMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetListData;

    return-object v2
.end method
