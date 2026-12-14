.class Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;
.super Ljava/lang/Object;
.source "HlsInterstitialsAdsLoader.java"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PlayerListener"
.end annotation


# instance fields
.field private final period:Landroidx/media3/common/Timeline$Period;

.field final synthetic this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;


# direct methods
.method private constructor <init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2030
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2032
    new-instance p1, Landroidx/media3/common/Timeline$Period;

    invoke-direct {p1}, Landroidx/media3/common/Timeline$Period;-><init>()V

    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
    .param p2, "x1"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$1;

    .line 2030
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)V

    return-void
.end method

.method private handleMetadataInternal(Landroidx/media3/common/Metadata;)V
    .locals 14
    .param p1, "metadata"    # Landroidx/media3/common/Metadata;

    .line 2040
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    .line 2041
    .local v0, "player":Landroidx/media3/common/Player;
    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroidx/media3/common/Player;->isPlayingAd()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2044
    :cond_0
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v1

    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentPeriodIndex()I

    move-result v2

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v1, v2, v3}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    .line 2045
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    iget-object v1, v1, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    iget-object v1, v1, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    .line 2046
    .local v1, "adsId":Ljava/lang/Object;
    if-nez v1, :cond_1

    .line 2047
    return-void

    .line 2049
    :cond_1
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1700(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v8

    .line 2050
    .local v8, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-nez v8, :cond_2

    .line 2051
    return-void

    .line 2053
    :cond_2
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroidx/media3/common/MediaItem;

    .line 2054
    .local v9, "currentMediaItem":Landroidx/media3/common/MediaItem;
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentAdGroupIndex()I

    move-result v10

    .line 2055
    .local v10, "currentAdGroupIndex":I
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentAdIndexInAdGroup()I

    move-result v11

    .line 2056
    .local v11, "currentAdIndexInAdGroup":I
    iget-object v12, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    new-instance v13, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda9;

    move-object v2, v13

    move-object v3, v9

    move-object v4, v1

    move v5, v10

    move v6, v11

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda9;-><init>(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILandroidx/media3/common/Metadata;)V

    invoke-static {v12, v13}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/common/util/Consumer;)V

    .line 2060
    return-void

    .line 2042
    .end local v1    # "adsId":Ljava/lang/Object;
    .end local v8    # "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    .end local v9    # "currentMediaItem":Landroidx/media3/common/MediaItem;
    .end local v10    # "currentAdGroupIndex":I
    .end local v11    # "currentAdIndexInAdGroup":I
    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic lambda$handleMetadataInternal$1(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILandroidx/media3/common/Metadata;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 6
    .param p0, "currentMediaItem"    # Landroidx/media3/common/MediaItem;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "currentAdGroupIndex"    # I
    .param p3, "currentAdIndexInAdGroup"    # I
    .param p4, "metadata"    # Landroidx/media3/common/Metadata;
    .param p5, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 2058
    move-object v0, p5

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onMetadata(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILandroidx/media3/common/Metadata;)V

    return-void
.end method

.method static synthetic lambda$markAdAsPlayedAndNotifyListeners$9(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 0
    .param p0, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "adGroupIndex"    # I
    .param p3, "adIndexInAdGroup"    # I
    .param p4, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 2200
    invoke-interface {p4, p0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onAdCompleted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic lambda$onPlaybackStateChanged$7(Landroidx/media3/common/Player;Ljava/lang/Object;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 3
    .param p0, "player"    # Landroidx/media3/common/Player;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 2180
    nop

    .line 2181
    invoke-interface {p0}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/MediaItem;

    .line 2183
    invoke-interface {p0}, Landroidx/media3/common/Player;->getCurrentAdGroupIndex()I

    move-result v1

    .line 2184
    invoke-interface {p0}, Landroidx/media3/common/Player;->getCurrentAdIndexInAdGroup()I

    move-result v2

    .line 2180
    invoke-interface {p2, v0, p1, v1, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onAdStarted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic lambda$onPositionDiscontinuity$3(Landroidx/media3/common/Player$PositionInfo;Ljava/lang/Object;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 3
    .param p0, "newPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 2119
    iget-object v0, p0, Landroidx/media3/common/Player$PositionInfo;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 2120
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/MediaItem;

    iget v1, p0, Landroidx/media3/common/Player$PositionInfo;->adGroupIndex:I

    iget v2, p0, Landroidx/media3/common/Player$PositionInfo;->adIndexInAdGroup:I

    .line 2119
    invoke-interface {p2, v0, p1, v1, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onAdStarted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic lambda$onPositionDiscontinuity$4(Landroidx/media3/common/Player$PositionInfo;Ljava/lang/Object;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 3
    .param p0, "newPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 2144
    iget-object v0, p0, Landroidx/media3/common/Player$PositionInfo;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 2145
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/MediaItem;

    iget v1, p0, Landroidx/media3/common/Player$PositionInfo;->adGroupIndex:I

    iget v2, p0, Landroidx/media3/common/Player$PositionInfo;->adIndexInAdGroup:I

    .line 2144
    invoke-interface {p2, v0, p1, v1, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onAdStarted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    return-void
.end method

.method static synthetic lambda$onPositionDiscontinuity$5(Landroidx/media3/common/Player$PositionInfo;Ljava/lang/Object;Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;)V
    .locals 3
    .param p0, "oldPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p1, "adsId"    # Ljava/lang/Object;
    .param p2, "listener"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;

    .line 2154
    iget-object v0, p0, Landroidx/media3/common/Player$PositionInfo;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 2155
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/MediaItem;

    iget v1, p0, Landroidx/media3/common/Player$PositionInfo;->adGroupIndex:I

    iget v2, p0, Landroidx/media3/common/Player$PositionInfo;->adIndexInAdGroup:I

    .line 2154
    invoke-interface {p2, v0, p1, v1, v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;->onAdSkipped(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    return-void
.end method

.method private markAdAsPlayedAndNotifyListeners(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V
    .locals 4
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I

    .line 2192
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1700(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v0

    .line 2193
    .local v0, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v0, :cond_0

    .line 2194
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    .line 2195
    .local v1, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    invoke-virtual {v1, p3}, Landroidx/media3/common/AdPlaybackState;->getAdGroup(I)Landroidx/media3/common/AdPlaybackState$AdGroup;

    move-result-object v2

    iget-object v2, v2, Landroidx/media3/common/AdPlaybackState$AdGroup;->states:[I

    aget v2, v2, p4

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 2197
    invoke-virtual {v1, p3, p4}, Landroidx/media3/common/AdPlaybackState;->withPlayedAd(II)Landroidx/media3/common/AdPlaybackState;

    move-result-object v1

    .line 2198
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v2, p2, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1900(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)Z

    .line 2199
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    new-instance v3, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda3;

    invoke-direct {v3, p1, p2, p3, p4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    invoke-static {v2, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/common/util/Consumer;)V

    .line 2203
    .end local v1    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    :cond_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onMetadata$0$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$PlayerListener(Landroidx/media3/common/Metadata;)V
    .locals 0
    .param p1, "metadata"    # Landroidx/media3/common/Metadata;

    .line 2036
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->handleMetadataInternal(Landroidx/media3/common/Metadata;)V

    return-void
.end method

.method synthetic lambda$onPlaybackStateChanged$8$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$PlayerListener(I)V
    .locals 5
    .param p1, "playbackState"    # I

    .line 2168
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    .line 2169
    .local v0, "player":Landroidx/media3/common/Player;
    const/4 v1, 0x3

    if-ne p1, v1, :cond_2

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroidx/media3/common/Player;->isPlayingAd()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2172
    :cond_0
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v1

    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentPeriodIndex()I

    move-result v2

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v1, v2, v3}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    .line 2173
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    iget-object v1, v1, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    iget-object v1, v1, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    .line 2174
    .local v1, "adsId":Ljava/lang/Object;
    if-eqz v1, :cond_1

    .line 2175
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1700(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v2

    .line 2176
    .local v2, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-eqz v2, :cond_1

    invoke-static {v2}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$2000(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2177
    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$2002(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Z)Z

    .line 2178
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    new-instance v4, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, v1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/common/Player;Ljava/lang/Object;)V

    invoke-static {v3, v4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/common/util/Consumer;)V

    .line 2187
    .end local v2    # "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    :cond_1
    return-void

    .line 2170
    .end local v1    # "adsId":Ljava/lang/Object;
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$onPositionDiscontinuity$6$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$PlayerListener(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V
    .locals 24
    .param p1, "oldPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p2, "newPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p3, "reason"    # I

    .line 2081
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    iget-object v4, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v4

    if-eqz v4, :cond_b

    iget-object v4, v1, Landroidx/media3/common/Player$PositionInfo;->mediaItem:Landroidx/media3/common/MediaItem;

    if-eqz v4, :cond_b

    iget-object v4, v2, Landroidx/media3/common/Player$PositionInfo;->mediaItem:Landroidx/media3/common/MediaItem;

    if-eqz v4, :cond_b

    const/4 v4, 0x4

    if-eq v3, v4, :cond_b

    const/4 v4, 0x6

    if-eq v3, v4, :cond_b

    const/4 v4, 0x5

    if-ne v3, v4, :cond_0

    goto/16 :goto_4

    .line 2090
    :cond_0
    iget-object v4, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v4}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1600(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v4

    invoke-interface {v4}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v4

    .line 2091
    .local v4, "currentTimeline":Landroidx/media3/common/Timeline;
    iget v5, v2, Landroidx/media3/common/Player$PositionInfo;->periodIndex:I

    iget-object v6, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v4, v5, v6}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    .line 2092
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    iget-object v13, v5, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    .line 2093
    .local v13, "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    iget-object v14, v13, Landroidx/media3/common/AdPlaybackState;->adsId:Ljava/lang/Object;

    .line 2094
    .local v14, "adsId":Ljava/lang/Object;
    if-nez v14, :cond_1

    .line 2095
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$2100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)V

    .line 2096
    return-void

    .line 2098
    :cond_1
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1700(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;

    move-result-object v5

    invoke-virtual {v5, v14}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AdsMediaSourceSessionManager;->getSession(Ljava/lang/Object;)Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;

    move-result-object v15

    .line 2099
    .local v15, "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    if-nez v15, :cond_2

    .line 2102
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$2100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)V

    .line 2103
    return-void

    .line 2105
    :cond_2
    const/4 v11, -0x1

    if-nez v3, :cond_5

    .line 2106
    iget v5, v1, Landroidx/media3/common/Player$PositionInfo;->adGroupIndex:I

    if-eq v5, v11, :cond_3

    .line 2107
    iget-object v5, v1, Landroidx/media3/common/Player$PositionInfo;->mediaItem:Landroidx/media3/common/MediaItem;

    iget v6, v1, Landroidx/media3/common/Player$PositionInfo;->adGroupIndex:I

    iget v7, v1, Landroidx/media3/common/Player$PositionInfo;->adIndexInAdGroup:I

    invoke-direct {v0, v5, v14, v6, v7}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->markAdAsPlayedAndNotifyListeners(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V

    .line 2113
    :cond_3
    iget v5, v2, Landroidx/media3/common/Player$PositionInfo;->adIndexInAdGroup:I

    if-eq v5, v11, :cond_a

    .line 2114
    invoke-static {v15}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$2000(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 2115
    const/4 v5, 0x0

    invoke-static {v15, v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;->access$2002(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;Z)Z

    .line 2117
    :cond_4
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    new-instance v6, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda5;

    invoke-direct {v6, v2, v14}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/common/Player$PositionInfo;Ljava/lang/Object;)V

    invoke-static {v5, v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/common/util/Consumer;)V

    goto/16 :goto_3

    .line 2125
    :cond_5
    const/4 v5, 0x1

    if-eq v3, v5, :cond_8

    const/4 v5, 0x2

    if-ne v3, v5, :cond_6

    goto :goto_1

    .line 2150
    :cond_6
    iget v5, v1, Landroidx/media3/common/Player$PositionInfo;->adGroupIndex:I

    if-eq v5, v11, :cond_7

    const/4 v5, 0x3

    if-ne v3, v5, :cond_7

    .line 2152
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    new-instance v6, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda7;

    invoke-direct {v6, v1, v14}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda7;-><init>(Landroidx/media3/common/Player$PositionInfo;Ljava/lang/Object;)V

    invoke-static {v5, v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/common/util/Consumer;)V

    goto :goto_3

    .line 2150
    :cond_7
    :goto_0
    goto :goto_3

    .line 2127
    :cond_8
    :goto_1
    iget-wide v5, v2, Landroidx/media3/common/Player$PositionInfo;->contentPositionMs:J

    invoke-static {v5, v6}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v9

    .line 2128
    .local v9, "windowPositionUs":J
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    iget v6, v2, Landroidx/media3/common/Player$PositionInfo;->periodIndex:I

    .line 2129
    invoke-static {v5, v9, v10, v4, v6}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$2200(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;JLandroidx/media3/common/Timeline;I)J

    move-result-wide v16

    .line 2131
    .local v16, "assetListWindowPositionUs":J
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    iget v8, v2, Landroidx/media3/common/Player$PositionInfo;->mediaItemIndex:I

    iget-object v6, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->period:Landroidx/media3/common/Timeline$Period;

    iget-wide v6, v6, Landroidx/media3/common/Timeline$Period;->positionInWindowUs:J

    neg-long v6, v6

    .line 2136
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v12, v16, v18

    if-eqz v12, :cond_9

    .line 2137
    move-wide/from16 v18, v16

    goto :goto_2

    .line 2138
    :cond_9
    move-wide/from16 v18, v9

    .line 2131
    :goto_2
    move-wide/from16 v20, v6

    move-object v6, v14

    move-object v7, v4

    move-wide/from16 v22, v9

    .end local v9    # "windowPositionUs":J
    .local v22, "windowPositionUs":J
    move-wide/from16 v9, v20

    move v3, v11

    move-wide/from16 v11, v18

    invoke-static/range {v5 .. v12}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$2300(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Ljava/lang/Object;Landroidx/media3/common/Timeline;IJJ)V

    .line 2139
    iget v5, v1, Landroidx/media3/common/Player$PositionInfo;->adIndexInAdGroup:I

    if-ne v5, v3, :cond_7

    iget v5, v2, Landroidx/media3/common/Player$PositionInfo;->adIndexInAdGroup:I

    if-eq v5, v3, :cond_7

    .line 2142
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    new-instance v5, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda6;

    invoke-direct {v5, v2, v14}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/common/Player$PositionInfo;Ljava/lang/Object;)V

    invoke-static {v3, v5}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1800(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;Landroidx/media3/common/util/Consumer;)V

    goto :goto_0

    .line 2160
    .end local v16    # "assetListWindowPositionUs":J
    .end local v22    # "windowPositionUs":J
    :cond_a
    :goto_3
    return-void

    .line 2087
    .end local v4    # "currentTimeline":Landroidx/media3/common/Timeline;
    .end local v13    # "adPlaybackState":Landroidx/media3/common/AdPlaybackState;
    .end local v14    # "adsId":Ljava/lang/Object;
    .end local v15    # "session":Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$HlsAdSession;
    :cond_b
    :goto_4
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$2100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)V

    .line 2088
    return-void
.end method

.method synthetic lambda$onTimelineChanged$2$androidx-media3-exoplayer-hls-HlsInterstitialsAdsLoader$PlayerListener(Landroidx/media3/common/Timeline;)V
    .locals 1
    .param p1, "timeline"    # Landroidx/media3/common/Timeline;

    .line 2067
    invoke-virtual {p1}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2068
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$2100(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)V

    .line 2070
    :cond_0
    return-void
.end method

.method public onMetadata(Landroidx/media3/common/Metadata;)V
    .locals 2
    .param p1, "metadata"    # Landroidx/media3/common/Metadata;

    .line 2036
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda8;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;Landroidx/media3/common/Metadata;)V

    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->postOrRun(Landroid/os/Handler;Ljava/lang/Runnable;)Z

    .line 2037
    return-void
.end method

.method public onPlaybackStateChanged(I)V
    .locals 2
    .param p1, "playbackState"    # I

    .line 2165
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    .line 2166
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;I)V

    .line 2165
    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->postOrRun(Landroid/os/Handler;Ljava/lang/Runnable;)Z

    .line 2188
    return-void
.end method

.method public onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V
    .locals 2
    .param p1, "oldPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p2, "newPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p3, "reason"    # I

    .line 2078
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    .line 2079
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V

    .line 2078
    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->postOrRun(Landroid/os/Handler;Ljava/lang/Runnable;)Z

    .line 2161
    return-void
.end method

.method public onTimelineChanged(Landroidx/media3/common/Timeline;I)V
    .locals 2
    .param p1, "timeline"    # Landroidx/media3/common/Timeline;
    .param p2, "reason"    # I

    .line 2064
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;->this$0:Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;

    .line 2065
    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;->access$1500(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$PlayerListener;Landroidx/media3/common/Timeline;)V

    .line 2064
    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->postOrRun(Landroid/os/Handler;Ljava/lang/Runnable;)Z

    .line 2071
    return-void
.end method
