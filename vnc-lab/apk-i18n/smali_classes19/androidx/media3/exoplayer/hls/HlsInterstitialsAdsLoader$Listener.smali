.class public interface abstract Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$Listener;
.super Ljava/lang/Object;
.source "HlsInterstitialsAdsLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public onAdCompleted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I

    .line 538
    return-void
.end method

.method public onAdSkipped(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I

    .line 524
    return-void
.end method

.method public onAdStarted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I

    .line 491
    return-void
.end method

.method public onAssetListLoadCompleted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILandroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetList;Lorg/json/JSONObject;)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I
    .param p5, "assetList"    # Landroidx/media3/exoplayer/hls/HlsInterstitialsAdsLoader$AssetList;
    .param p6, "rawAssetListJson"    # Lorg/json/JSONObject;

    .line 426
    return-void
.end method

.method public onAssetListLoadFailed(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILjava/io/IOException;Z)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I
    .param p5, "ioException"    # Ljava/io/IOException;
    .param p6, "cancelled"    # Z

    .line 447
    return-void
.end method

.method public onAssetListLoadStarted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I

    .line 405
    return-void
.end method

.method public onContentTimelineChanged(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/Timeline;)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "hlsContentTimeline"    # Landroidx/media3/common/Timeline;

    .line 391
    return-void
.end method

.method public onMetadata(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILandroidx/media3/common/Metadata;)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I
    .param p5, "metadata"    # Landroidx/media3/common/Metadata;

    .line 510
    return-void
.end method

.method public onPrepareCompleted(Landroidx/media3/common/MediaItem;Ljava/lang/Object;II)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I

    .line 460
    return-void
.end method

.method public onPrepareError(Landroidx/media3/common/MediaItem;Ljava/lang/Object;IILjava/io/IOException;)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adGroupIndex"    # I
    .param p4, "adIndexInAdGroup"    # I
    .param p5, "exception"    # Ljava/io/IOException;

    .line 478
    return-void
.end method

.method public onStart(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/AdViewProvider;)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adViewProvider"    # Landroidx/media3/common/AdViewProvider;

    .line 378
    return-void
.end method

.method public onStop(Landroidx/media3/common/MediaItem;Ljava/lang/Object;Landroidx/media3/common/AdPlaybackState;)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "adsId"    # Ljava/lang/Object;
    .param p3, "adPlaybackState"    # Landroidx/media3/common/AdPlaybackState;

    .line 549
    return-void
.end method
