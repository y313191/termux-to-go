.class public final Landroidx/media3/exoplayer/hls/offline/HlsDownloader;
.super Landroidx/media3/exoplayer/offline/SegmentDownloader;
.source "HlsDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/hls/offline/HlsDownloader$Factory;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/media3/exoplayer/offline/SegmentDownloader<",
        "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
        ">;"
    }
.end annotation


# instance fields
.field private final manifestParser:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/common/MediaItem;Landroidx/media3/datasource/cache/CacheDataSource$Factory;)V
    .locals 1
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "cacheDataSourceFactory"    # Landroidx/media3/datasource/cache/CacheDataSource$Factory;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 167
    new-instance v0, Landroidx/media3/exoplayer/hls/offline/HlsDownloader$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;-><init>(Landroidx/media3/common/MediaItem;Landroidx/media3/datasource/cache/CacheDataSource$Factory;Ljava/util/concurrent/Executor;)V

    .line 168
    return-void
.end method

.method public constructor <init>(Landroidx/media3/common/MediaItem;Landroidx/media3/datasource/cache/CacheDataSource$Factory;Ljava/util/concurrent/Executor;)V
    .locals 11
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "cacheDataSourceFactory"    # Landroidx/media3/datasource/cache/CacheDataSource$Factory;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 176
    new-instance v2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;

    invoke-direct {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;-><init>()V

    const-wide/16 v7, 0x0

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v5, 0x4e20

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v10}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;-><init>(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroidx/media3/datasource/cache/CacheDataSource$Factory;Ljava/util/concurrent/Executor;JJJ)V

    .line 184
    return-void
.end method

.method private constructor <init>(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroidx/media3/datasource/cache/CacheDataSource$Factory;Ljava/util/concurrent/Executor;JJJ)V
    .locals 0
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p3, "cacheDataSourceFactory"    # Landroidx/media3/datasource/cache/CacheDataSource$Factory;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "maxMergedSegmentStartTimeDiffMs"    # J
    .param p7, "startPositionUs"    # J
    .param p9, "durationUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/MediaItem;",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
            ">;",
            "Landroidx/media3/datasource/cache/CacheDataSource$Factory;",
            "Ljava/util/concurrent/Executor;",
            "JJJ)V"
        }
    .end annotation

    .line 211
    .local p2, "manifestParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    invoke-direct/range {p0 .. p10}, Landroidx/media3/exoplayer/offline/SegmentDownloader;-><init>(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroidx/media3/datasource/cache/CacheDataSource$Factory;Ljava/util/concurrent/Executor;JJJ)V

    .line 219
    iput-object p2, p0, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->manifestParser:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    .line 220
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroidx/media3/datasource/cache/CacheDataSource$Factory;Ljava/util/concurrent/Executor;JJJLandroidx/media3/exoplayer/hls/offline/HlsDownloader$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/common/MediaItem;
    .param p2, "x1"    # Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;
    .param p3, "x2"    # Landroidx/media3/datasource/cache/CacheDataSource$Factory;
    .param p4, "x3"    # Ljava/util/concurrent/Executor;
    .param p5, "x4"    # J
    .param p7, "x5"    # J
    .param p9, "x6"    # J
    .param p11, "x7"    # Landroidx/media3/exoplayer/hls/offline/HlsDownloader$1;

    .line 68
    invoke-direct/range {p0 .. p10}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;-><init>(Landroidx/media3/common/MediaItem;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroidx/media3/datasource/cache/CacheDataSource$Factory;Ljava/util/concurrent/Executor;JJJ)V

    return-void
.end method

.method private addMediaPlaylistDataSpecs(Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/media3/datasource/DataSpec;",
            ">;)V"
        }
    .end annotation

    .line 283
    .local p1, "mediaPlaylistUrls":Ljava/util/List;, "Ljava/util/List<Landroid/net/Uri;>;"
    .local p2, "out":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/datasource/DataSpec;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 284
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    invoke-static {v1}, Landroidx/media3/exoplayer/offline/SegmentDownloader;->getCompressibleDataSpec(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 286
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private addSegment(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;Ljava/util/HashSet;Ljava/util/ArrayList;)V
    .locals 11
    .param p1, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p2, "segment"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;",
            "Ljava/util/HashSet<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;",
            ">;)V"
        }
    .end annotation

    .line 293
    .local p3, "seenEncryptionKeyUris":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    .local p4, "out":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;>;"
    iget-object v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    .line 294
    .local v0, "baseUri":Ljava/lang/String;
    iget-wide v1, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-wide v3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    add-long/2addr v1, v3

    .line 295
    .local v1, "startTimeUs":J
    iget-object v3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 296
    iget-object v3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    invoke-static {v0, v3}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 297
    .local v3, "keyUri":Landroid/net/Uri;
    invoke-virtual {p3, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 298
    new-instance v4, Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;

    invoke-static {v3}, Landroidx/media3/exoplayer/offline/SegmentDownloader;->getCompressibleDataSpec(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec;

    move-result-object v5

    invoke-direct {v4, v1, v2, v5}, Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;-><init>(JLandroidx/media3/datasource/DataSpec;)V

    invoke-virtual {p4, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 301
    .end local v3    # "keyUri":Landroid/net/Uri;
    :cond_0
    iget-object v3, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->url:Ljava/lang/String;

    invoke-static {v0, v3}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 302
    .local v3, "segmentUri":Landroid/net/Uri;
    new-instance v10, Landroidx/media3/datasource/DataSpec;

    iget-wide v6, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->byteRangeOffset:J

    iget-wide v8, p2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->byteRangeLength:J

    move-object v4, v10

    move-object v5, v3

    invoke-direct/range {v4 .. v9}, Landroidx/media3/datasource/DataSpec;-><init>(Landroid/net/Uri;JJ)V

    .line 303
    .local v4, "dataSpec":Landroidx/media3/datasource/DataSpec;
    new-instance v5, Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;

    invoke-direct {v5, v1, v2, v4}, Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;-><init>(JLandroidx/media3/datasource/DataSpec;)V

    invoke-virtual {p4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 304
    return-void
.end method


# virtual methods
.method protected getSegments(Landroidx/media3/datasource/DataSource;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;Z)Ljava/util/List;
    .locals 24
    .param p1, "dataSource"    # Landroidx/media3/datasource/DataSource;
    .param p2, "manifest"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;
    .param p3, "removing"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/datasource/DataSource;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;",
            "Z)",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 225
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move/from16 v3, p3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v0

    .line 226
    .local v4, "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    sget-object v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->EMPTY:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 227
    .local v0, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    instance-of v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    if-eqz v5, :cond_0

    .line 228
    move-object v0, v2

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 229
    iget-object v5, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->mediaPlaylistUrls:Ljava/util/List;

    invoke-direct {v1, v5, v4}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->addMediaPlaylistDataSpecs(Ljava/util/List;Ljava/util/List;)V

    move-object v5, v0

    goto :goto_0

    .line 231
    :cond_0
    iget-object v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;->baseUri:Ljava/lang/String;

    .line 232
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {v5}, Landroidx/media3/exoplayer/offline/SegmentDownloader;->getCompressibleDataSpec(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec;

    move-result-object v5

    .line 231
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v5, v0

    .line 236
    .end local v0    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .local v5, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    :goto_0
    iget-object v0, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->variableDefinitions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 237
    new-instance v0, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;

    const/4 v6, 0x0

    invoke-direct {v0, v5, v6}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParser;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)V

    goto :goto_1

    .line 238
    :cond_1
    iget-object v0, v1, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->manifestParser:Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;

    :goto_1
    move-object v6, v0

    .line 240
    .local v6, "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v0

    .line 241
    .local v7, "segments":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v8, v0

    .line 242
    .local v8, "seenEncryptionKeyUris":Ljava/util/HashSet;, "Ljava/util/HashSet<Landroid/net/Uri;>;"
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroidx/media3/datasource/DataSpec;

    .line 243
    .local v10, "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    new-instance v0, Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;

    const-wide/16 v11, 0x0

    invoke-direct {v0, v11, v12, v10}, Landroidx/media3/exoplayer/offline/SegmentDownloader$Segment;-><init>(JLandroidx/media3/datasource/DataSpec;)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    nop

    .line 248
    move-object/from16 v13, p1

    :try_start_0
    invoke-virtual {v1, v13, v6, v10, v3}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->getManifest(Landroidx/media3/datasource/DataSource;Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;Landroidx/media3/datasource/DataSpec;Z)Landroidx/media3/exoplayer/offline/FilterableManifest;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 255
    .local v0, "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    nop

    .line 256
    const/4 v14, 0x0

    .line 257
    .local v14, "lastInitSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    iget-object v15, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 258
    .local v15, "hlsSegments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    if-eqz v3, :cond_2

    goto :goto_3

    :cond_2
    iget-wide v11, v1, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->startPositionUs:J

    .line 259
    .local v11, "startPositionUs":J
    :goto_3
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    if-eqz v3, :cond_3

    move-wide/from16 v4, v16

    goto :goto_4

    .end local v4    # "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .end local v5    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .local v18, "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .local v19, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    :cond_3
    iget-wide v4, v1, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->durationUs:J

    .line 260
    .local v4, "durationUs":J
    :goto_4
    const/16 v20, 0x0

    move/from16 v2, v20

    .local v2, "i":I
    :goto_5
    move-object/from16 v20, v6

    .end local v6    # "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    .local v20, "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v6

    if-ge v2, v6, :cond_7

    .line 261
    invoke-interface {v15, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 262
    .local v6, "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    move-object/from16 v21, v9

    move-object/from16 v22, v10

    .end local v10    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    .local v22, "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    iget-wide v9, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    move/from16 v23, v2

    .end local v2    # "i":I
    .local v23, "i":I
    iget-wide v2, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    add-long/2addr v9, v2

    .line 263
    .local v9, "segmentStartTimeUs":J
    iget-wide v2, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->durationUs:J

    add-long/2addr v2, v9

    cmp-long v2, v2, v11

    if-gtz v2, :cond_4

    .line 265
    goto :goto_6

    .line 267
    :cond_4
    cmp-long v2, v4, v16

    if-eqz v2, :cond_5

    add-long v2, v11, v4

    cmp-long v2, v9, v2

    if-ltz v2, :cond_5

    .line 269
    goto :goto_7

    .line 271
    :cond_5
    iget-object v2, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->initializationSegment:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 272
    .local v2, "initSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    if-eqz v2, :cond_6

    if-eq v2, v14, :cond_6

    .line 273
    move-object v14, v2

    .line 274
    invoke-direct {v1, v0, v2, v8, v7}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->addSegment(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;Ljava/util/HashSet;Ljava/util/ArrayList;)V

    .line 276
    :cond_6
    invoke-direct {v1, v0, v6, v8, v7}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->addSegment(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;Ljava/util/HashSet;Ljava/util/ArrayList;)V

    .line 260
    .end local v2    # "initSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .end local v6    # "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .end local v9    # "segmentStartTimeUs":J
    :goto_6
    add-int/lit8 v2, v23, 0x1

    move/from16 v3, p3

    move-object/from16 v6, v20

    move-object/from16 v9, v21

    move-object/from16 v10, v22

    .end local v23    # "i":I
    .local v2, "i":I
    goto :goto_5

    .end local v22    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local v10    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    :cond_7
    move/from16 v23, v2

    move-object/from16 v21, v9

    move-object/from16 v22, v10

    .line 278
    .end local v0    # "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .end local v2    # "i":I
    .end local v4    # "durationUs":J
    .end local v10    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    .end local v11    # "startPositionUs":J
    .end local v14    # "lastInitSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .end local v15    # "hlsSegments":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;>;"
    :goto_7
    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v9, v21

    goto/16 :goto_2

    .line 249
    .end local v18    # "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .end local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v20    # "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    .local v4, "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .restart local v5    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .local v6, "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    .restart local v10    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    :catch_0
    move-exception v0

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v21, v9

    move-object/from16 v22, v10

    .line 250
    .end local v4    # "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .end local v5    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v6    # "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    .end local v10    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    .local v0, "e":Ljava/io/IOException;
    .restart local v18    # "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .restart local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v20    # "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    .restart local v22    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    if-eqz p3, :cond_8

    .line 254
    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v9, v21

    goto/16 :goto_2

    .line 251
    :cond_8
    throw v0

    .line 279
    .end local v0    # "e":Ljava/io/IOException;
    .end local v18    # "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .end local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v20    # "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    .end local v22    # "mediaPlaylistDataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local v4    # "mediaPlaylistDataSpecs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/datasource/DataSpec;>;"
    .restart local v5    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v6    # "mediaPlaylistParser":Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser<Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;>;"
    :cond_9
    return-object v7
.end method

.method protected bridge synthetic getSegments(Landroidx/media3/datasource/DataSource;Landroidx/media3/exoplayer/offline/FilterableManifest;Z)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 67
    check-cast p2, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/media3/exoplayer/hls/offline/HlsDownloader;->getSegments(Landroidx/media3/datasource/DataSource;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;Z)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
