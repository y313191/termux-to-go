.class Landroidx/media3/exoplayer/hls/HlsChunkSource;
.super Ljava/lang/Object;
.source "HlsChunkSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/hls/HlsChunkSource$InitializationTrackSelection;,
        Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;,
        Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;,
        Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;,
        Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;
    }
.end annotation


# static fields
.field public static final CHUNK_PUBLICATION_STATE_PRELOAD:I = 0x0

.field public static final CHUNK_PUBLICATION_STATE_PUBLISHED:I = 0x1

.field public static final CHUNK_PUBLICATION_STATE_REMOVED:I = 0x2

.field private static final KEY_CACHE_SIZE:I = 0x4


# instance fields
.field private final cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

.field private final contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

.field private final encryptionDataSource:Landroidx/media3/datasource/DataSource;

.field private final extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

.field private fatalError:Ljava/io/IOException;

.field private independentSegments:Z

.field private isPrimaryTimestampSource:Z

.field private final keyCache:Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

.field private lastChunkRequestRealtimeMs:J

.field private lastPlaylistErrorUrl:Landroid/net/Uri;

.field private liveEdgeInPeriodTimeUs:J

.field private final mediaDataSource:Landroidx/media3/datasource/DataSource;

.field private final muxedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/Format;",
            ">;"
        }
    .end annotation
.end field

.field private nextChunkStuckOnPlaylistUrl:Landroid/net/Uri;

.field private final playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

.field private final playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

.field private final redundantGroupFormats:[Landroidx/media3/common/Format;

.field private final redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

.field private scratchSpace:[B

.field private final timestampAdjusterInitializationTimeoutMs:J

.field private final timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

.field private final trackGroup:Landroidx/media3/common/TrackGroup;

.field private trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;[Landroidx/media3/common/Format;Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;Landroidx/media3/datasource/TransferListener;Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;JLjava/util/List;Landroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/exoplayer/upstream/CmcdConfiguration;)V
    .locals 16
    .param p1, "extractorFactory"    # Landroidx/media3/exoplayer/hls/HlsExtractorFactory;
    .param p2, "playlistTracker"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;
    .param p3, "redundantGroups"    # [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .param p4, "redundantGroupFormats"    # [Landroidx/media3/common/Format;
    .param p5, "dataSourceFactory"    # Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;
    .param p6, "mediaTransferListener"    # Landroidx/media3/datasource/TransferListener;
    .param p7, "timestampAdjusterProvider"    # Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;
    .param p8, "timestampAdjusterInitializationTimeoutMs"    # J
    .param p11, "playerId"    # Landroidx/media3/exoplayer/analytics/PlayerId;
    .param p12, "cmcdConfiguration"    # Landroidx/media3/exoplayer/upstream/CmcdConfiguration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsExtractorFactory;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;",
            "[",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            "[",
            "Landroidx/media3/common/Format;",
            "Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;",
            "Landroidx/media3/datasource/TransferListener;",
            "Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;",
            "J",
            "Ljava/util/List<",
            "Landroidx/media3/common/Format;",
            ">;",
            "Landroidx/media3/exoplayer/analytics/PlayerId;",
            "Landroidx/media3/exoplayer/upstream/CmcdConfiguration;",
            ")V"
        }
    .end annotation

    .line 203
    .local p10, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 204
    move-object/from16 v5, p1

    iput-object v5, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    .line 205
    move-object/from16 v6, p2

    iput-object v6, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 206
    invoke-interface/range {p2 .. p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getContentSteeringTracker()Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    move-result-object v7

    iput-object v7, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    .line 207
    iput-object v1, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 208
    iput-object v2, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroupFormats:[Landroidx/media3/common/Format;

    .line 209
    move-object/from16 v7, p7

    iput-object v7, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

    .line 210
    move-wide/from16 v8, p8

    iput-wide v8, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->timestampAdjusterInitializationTimeoutMs:J

    .line 211
    move-object/from16 v10, p10

    iput-object v10, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->muxedCaptionFormats:Ljava/util/List;

    .line 212
    move-object/from16 v11, p11

    iput-object v11, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

    .line 213
    move-object/from16 v12, p12

    iput-object v12, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

    .line 214
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->lastChunkRequestRealtimeMs:J

    .line 215
    new-instance v15, Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

    const/4 v13, 0x4

    invoke-direct {v15, v13}, Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;-><init>(I)V

    iput-object v15, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->keyCache:Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

    .line 216
    sget-object v13, Landroidx/media3/common/util/Util;->EMPTY_BYTE_ARRAY:[B

    iput-object v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->scratchSpace:[B

    .line 217
    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    .line 218
    const/4 v13, 0x1

    invoke-interface {v3, v13}, Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;->createDataSource(I)Landroidx/media3/datasource/DataSource;

    move-result-object v13

    iput-object v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->mediaDataSource:Landroidx/media3/datasource/DataSource;

    .line 219
    if-eqz v4, :cond_0

    .line 220
    iget-object v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->mediaDataSource:Landroidx/media3/datasource/DataSource;

    invoke-interface {v13, v4}, Landroidx/media3/datasource/DataSource;->addTransferListener(Landroidx/media3/datasource/TransferListener;)V

    .line 222
    :cond_0
    const/4 v13, 0x3

    invoke-interface {v3, v13}, Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;->createDataSource(I)Landroidx/media3/datasource/DataSource;

    move-result-object v13

    iput-object v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->encryptionDataSource:Landroidx/media3/datasource/DataSource;

    .line 223
    new-instance v13, Landroidx/media3/common/TrackGroup;

    invoke-direct {v13, v2}, Landroidx/media3/common/TrackGroup;-><init>([Landroidx/media3/common/Format;)V

    iput-object v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackGroup:Landroidx/media3/common/TrackGroup;

    .line 225
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 226
    .local v13, "initialTrackSelection":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_0
    array-length v15, v1

    if-ge v14, v15, :cond_2

    .line 227
    aget-object v15, v2, v14

    iget v15, v15, Landroidx/media3/common/Format;->roleFlags:I

    and-int/lit16 v15, v15, 0x4000

    if-nez v15, :cond_1

    .line 228
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 226
    :cond_1
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 231
    .end local v14    # "i":I
    :cond_2
    new-instance v14, Landroidx/media3/exoplayer/hls/HlsChunkSource$InitializationTrackSelection;

    iget-object v15, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackGroup:Landroidx/media3/common/TrackGroup;

    .line 232
    invoke-static {v13}, Lcom/google/common/primitives/Ints;->toArray(Ljava/util/Collection;)[I

    move-result-object v1

    invoke-direct {v14, v15, v1}, Landroidx/media3/exoplayer/hls/HlsChunkSource$InitializationTrackSelection;-><init>(Landroidx/media3/common/TrackGroup;[I)V

    iput-object v14, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 233
    return-void
.end method

.method private deactivatePlaylistForSelectedTrack()V
    .locals 3

    .line 1250
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectedIndexInTrackGroup()I

    move-result v0

    .line 1251
    .local v0, "selectedTrackIndex":I
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v2, v2, v0

    .line 1252
    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPlaylistUrl()Landroid/net/Uri;

    move-result-object v2

    .line 1251
    invoke-interface {v1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->deactivatePlaylistForPlayback(Landroid/net/Uri;)V

    .line 1253
    return-void
.end method

.method private getExcludedTrackCount(JZ)I
    .locals 9
    .param p1, "nowMs"    # J
    .param p3, "contentSteeringActive"    # Z

    .line 1037
    invoke-virtual {p0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getTrackSelection()Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    move-result-object v0

    .line 1038
    .local v0, "trackSelection":Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    invoke-interface {v0}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->length()I

    move-result v1

    .line 1039
    .local v1, "numberOfTracks":I
    const/4 v2, 0x0

    .line 1040
    .local v2, "numberOfExcludedTracks":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_6

    .line 1041
    invoke-interface {v0, v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getIndexInTrackGroup(I)I

    move-result v4

    .line 1043
    .local v4, "trackGroupIndex":I
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz p3, :cond_2

    .line 1044
    nop

    .line 1045
    invoke-interface {v0, v3, p1, p2}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->isTrackExcluded(IJ)Z

    move-result v7

    if-nez v7, :cond_0

    iget-object v7, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v8, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v8, v8, v4

    .line 1047
    invoke-virtual {v8}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPlaylistUrl()Landroid/net/Uri;

    move-result-object v8

    .line 1046
    invoke-interface {v7, v8, p1, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->isExcluded(Landroid/net/Uri;J)Z

    move-result v7

    if-eqz v7, :cond_1

    :cond_0
    move v5, v6

    .local v5, "isExcluded":Z
    :cond_1
    goto :goto_1

    .line 1050
    .end local v5    # "isExcluded":Z
    :cond_2
    nop

    .line 1051
    invoke-interface {v0, v3, p1, p2}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->isTrackExcluded(IJ)Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v8, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v8, v8, v4

    .line 1052
    invoke-interface {v7, v8, p1, p2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->isExcluded(Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;J)Z

    move-result v7

    if-eqz v7, :cond_4

    :cond_3
    move v5, v6

    .line 1054
    .restart local v5    # "isExcluded":Z
    :cond_4
    :goto_1
    if-eqz v5, :cond_5

    .line 1055
    add-int/lit8 v2, v2, 0x1

    .line 1040
    .end local v4    # "trackGroupIndex":I
    .end local v5    # "isExcluded":Z
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1058
    .end local v3    # "i":I
    :cond_6
    return v2
.end method

.method private static getFullEncryptionKeyUri(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;)Landroid/net/Uri;
    .locals 2
    .param p0, "playlist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p1, "segmentBase"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    .line 1243
    if-eqz p1, :cond_1

    iget-object v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1246
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v1, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->fullSegmentEncryptionKeyUri:Ljava/lang/String;

    invoke-static {v0, v1}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 1244
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getNextMediaSequenceAndPartIndex(Landroidx/media3/exoplayer/hls/HlsMediaChunk;ZLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JJ)Landroid/util/Pair;
    .locals 18
    .param p1, "previous"    # Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .param p2, "switchingTrack"    # Z
    .param p3, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p4, "startOfPlaylistInPeriodUs"    # J
    .param p6, "loadPositionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsMediaChunk;",
            "Z",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;",
            "JJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1079
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-eqz v1, :cond_4

    if-eqz p2, :cond_0

    goto :goto_3

    .line 1136
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->isLoadCompleted()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1137
    new-instance v5, Landroid/util/Pair;

    .line 1138
    iget v6, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    if-ne v6, v4, :cond_1

    .line 1139
    invoke-virtual/range {p1 .. p1}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->getNextChunkIndex()J

    move-result-wide v6

    goto :goto_0

    .line 1140
    :cond_1
    iget-wide v6, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->chunkIndex:J

    .line 1138
    :goto_0
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 1141
    iget v7, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    if-ne v7, v4, :cond_2

    goto :goto_1

    :cond_2
    iget v4, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    add-int/2addr v4, v3

    :goto_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v5, v6, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    .line 1142
    :cond_3
    new-instance v5, Landroid/util/Pair;

    iget-wide v3, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->chunkIndex:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget v4, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v5, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1136
    :goto_2
    return-object v5

    .line 1080
    :cond_4
    :goto_3
    iget-wide v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->durationUs:J

    add-long v5, p4, v5

    .line 1082
    .local v5, "endOfPlaylistInPeriodUs":J
    if-eqz v1, :cond_6

    iget-boolean v7, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->independentSegments:Z

    if-eqz v7, :cond_5

    goto :goto_4

    :cond_5
    iget-wide v7, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->startTimeUs:J

    goto :goto_5

    :cond_6
    :goto_4
    move-wide/from16 v7, p6

    .line 1083
    .local v7, "targetPositionInPeriodUs":J
    :goto_5
    iget-boolean v9, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-nez v9, :cond_7

    cmp-long v9, v7, v5

    if-ltz v9, :cond_7

    .line 1085
    new-instance v3, Landroid/util/Pair;

    iget-wide v9, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    iget-object v11, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 1086
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    int-to-long v11, v11

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 1087
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v3, v9, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1085
    return-object v3

    .line 1089
    :cond_7
    sub-long v9, v7, p4

    .line 1090
    .local v9, "targetPositionInPlaylistUs":J
    iget-object v4, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 1093
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-object v12, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 1095
    invoke-interface {v12}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->isLive()Z

    move-result v12

    if-eqz v12, :cond_9

    if-nez v1, :cond_8

    goto :goto_6

    :cond_8
    const/4 v12, 0x0

    goto :goto_7

    :cond_9
    :goto_6
    move v12, v3

    .line 1091
    :goto_7
    invoke-static {v4, v11, v3, v12}, Landroidx/media3/common/util/Util;->binarySearchFloor(Ljava/util/List;Ljava/lang/Comparable;ZZ)I

    move-result v3

    .line 1096
    .local v3, "segmentIndexInPlaylist":I
    int-to-long v11, v3

    iget-wide v13, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    add-long/2addr v11, v13

    .line 1097
    .local v11, "mediaSequence":J
    const/4 v4, -0x1

    .line 1098
    .local v4, "partIndex":I
    iget-object v13, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v13}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->isLive()Z

    move-result v13

    if-nez v13, :cond_a

    .line 1100
    new-instance v13, Landroid/util/Pair;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v13, v14, v15}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v13

    .line 1103
    :cond_a
    if-ltz v3, :cond_10

    .line 1106
    iget-object v13, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_c

    .line 1107
    iget-object v13, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 1109
    .local v13, "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    iget-wide v14, v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    iget-wide v0, v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->durationUs:J

    add-long/2addr v14, v0

    cmp-long v0, v9, v14

    if-gez v0, :cond_b

    .line 1110
    iget-object v0, v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    goto :goto_8

    .line 1111
    :cond_b
    iget-object v0, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    :goto_8
    nop

    .line 1112
    .end local v13    # "segment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v0, "parts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    goto :goto_9

    .line 1114
    .end local v0    # "parts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    :cond_c
    iget-object v0, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    .line 1116
    .restart local v0    # "parts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    :goto_9
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v13

    if-ge v1, v13, :cond_f

    .line 1117
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;

    .line 1118
    .local v13, "part":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    iget-wide v14, v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;->relativeStartTimeUs:J

    move/from16 v16, v3

    move/from16 v17, v4

    .end local v3    # "segmentIndexInPlaylist":I
    .end local v4    # "partIndex":I
    .local v16, "segmentIndexInPlaylist":I
    .local v17, "partIndex":I
    iget-wide v3, v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;->durationUs:J

    add-long/2addr v14, v3

    cmp-long v3, v9, v14

    if-gez v3, :cond_e

    .line 1119
    iget-boolean v3, v13, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;->isIndependent:Z

    if-eqz v3, :cond_11

    .line 1120
    move v4, v1

    .line 1124
    .end local v17    # "partIndex":I
    .restart local v4    # "partIndex":I
    nop

    .line 1125
    iget-object v3, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    if-ne v0, v3, :cond_d

    iget-object v3, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d

    .line 1126
    const-wide/16 v14, 0x1

    goto :goto_b

    .line 1127
    :cond_d
    const-wide/16 v14, 0x0

    :goto_b
    add-long/2addr v11, v14

    goto :goto_d

    .line 1116
    .end local v4    # "partIndex":I
    .end local v13    # "part":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    .restart local v17    # "partIndex":I
    :cond_e
    add-int/lit8 v1, v1, 0x1

    move/from16 v3, v16

    move/from16 v4, v17

    goto :goto_a

    .end local v16    # "segmentIndexInPlaylist":I
    .end local v17    # "partIndex":I
    .restart local v3    # "segmentIndexInPlaylist":I
    .restart local v4    # "partIndex":I
    :cond_f
    move/from16 v16, v3

    move/from16 v17, v4

    .end local v3    # "segmentIndexInPlaylist":I
    .end local v4    # "partIndex":I
    .restart local v16    # "segmentIndexInPlaylist":I
    .restart local v17    # "partIndex":I
    goto :goto_c

    .line 1103
    .end local v0    # "parts":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    .end local v1    # "i":I
    .end local v16    # "segmentIndexInPlaylist":I
    .end local v17    # "partIndex":I
    .restart local v3    # "segmentIndexInPlaylist":I
    .restart local v4    # "partIndex":I
    :cond_10
    move/from16 v16, v3

    move/from16 v17, v4

    .line 1133
    .end local v3    # "segmentIndexInPlaylist":I
    .end local v4    # "partIndex":I
    .restart local v16    # "segmentIndexInPlaylist":I
    .restart local v17    # "partIndex":I
    :cond_11
    :goto_c
    move/from16 v4, v17

    .end local v17    # "partIndex":I
    .restart local v4    # "partIndex":I
    :goto_d
    new-instance v0, Landroid/util/Pair;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private static getNextSegmentHolder(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JI)Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    .locals 9
    .param p0, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p1, "nextMediaSequence"    # J
    .param p3, "nextPartIndex"    # I

    .line 681
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    .line 682
    .local v0, "segmentIndexInPlaylist":I
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-ne v0, v1, :cond_2

    .line 683
    if-eq p3, v4, :cond_0

    move v3, p3

    :cond_0
    move v1, v3

    .line 684
    .local v1, "index":I
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 685
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    invoke-direct {v2, v3, p1, p2, v1}, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;JI)V

    goto :goto_0

    .line 686
    :cond_1
    nop

    .line 684
    :goto_0
    return-object v2

    .line 689
    .end local v1    # "index":I
    :cond_2
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 690
    .local v1, "mediaSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    if-ne p3, v4, :cond_3

    .line 691
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    invoke-direct {v2, v1, p1, p2, v4}, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;JI)V

    return-object v2

    .line 694
    :cond_3
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge p3, v5, :cond_4

    .line 696
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    iget-object v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    .line 697
    invoke-interface {v3, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    invoke-direct {v2, v3, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;JI)V

    .line 696
    return-object v2

    .line 698
    :cond_4
    add-int/lit8 v5, v0, 0x1

    iget-object v6, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const-wide/16 v7, 0x1

    if-ge v5, v6, :cond_5

    .line 700
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    add-int/lit8 v5, v0, 0x1

    .line 701
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    add-long/2addr v7, p1

    invoke-direct {v2, v3, v7, v8, v4}, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;JI)V

    .line 700
    return-object v2

    .line 704
    :cond_5
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    .line 706
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    iget-object v4, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    .line 707
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    add-long/2addr v7, p1

    invoke-direct {v2, v4, v7, v8, v3}, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;JI)V

    .line 706
    return-object v2

    .line 710
    :cond_6
    return-object v2
.end method

.method static getSegmentBaseList(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JI)Ljava/util/List;
    .locals 8
    .param p0, "playlist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p1, "mediaSequence"    # J
    .param p3, "partIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;",
            "JI)",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;",
            ">;"
        }
    .end annotation

    .line 919
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    .line 920
    .local v0, "firstSegmentIndexInPlaylist":I
    if-ltz v0, :cond_7

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, v0, :cond_0

    goto/16 :goto_2

    .line 924
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 925
    .local v1, "segmentBases":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;>;"
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, -0x1

    if-ge v0, v2, :cond_4

    .line 926
    if-eq p3, v3, :cond_3

    .line 928
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 929
    .local v2, "firstSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    if-nez p3, :cond_1

    .line 931
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 932
    :cond_1
    iget-object v4, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge p3, v4, :cond_2

    .line 934
    iget-object v4, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    iget-object v5, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface {v4, p3, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 936
    :cond_2
    :goto_0
    add-int/lit8 v0, v0, 0x1

    .line 938
    .end local v2    # "firstSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    :cond_3
    const/4 p3, 0x0

    .line 940
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    iget-object v4, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 941
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v2, v0, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    .line 940
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 944
    :cond_4
    iget-wide v4, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->partTargetDurationUs:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v4, v6

    if-eqz v2, :cond_6

    .line 946
    if-ne p3, v3, :cond_5

    const/4 v2, 0x0

    goto :goto_1

    :cond_5
    move v2, p3

    :goto_1
    move p3, v2

    .line 947
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p3, v2, :cond_6

    .line 948
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    .line 949
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2, p3, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    .line 948
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 952
    :cond_6
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 922
    .end local v1    # "segmentBases":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;>;"
    :cond_7
    :goto_2
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    return-object v1
.end method

.method private static isIndependent(Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)Z
    .locals 1
    .param p0, "segmentBaseHolder"    # Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    .param p1, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 671
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    instance-of v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;

    if-eqz v0, :cond_2

    .line 672
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;

    iget-boolean v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;->isIndependent:Z

    if-nez v0, :cond_1

    iget v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->partIndex:I

    if-nez v0, :cond_0

    iget-boolean v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasIndependentSegments:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0

    .line 675
    :cond_2
    iget-boolean v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasIndependentSegments:Z

    return v0
.end method

.method private maybeCreateEncryptionChunkFor(Landroid/net/Uri;IZLandroidx/media3/exoplayer/upstream/CmcdData$Factory;)Landroidx/media3/exoplayer/source/chunk/Chunk;
    .locals 10
    .param p1, "keyUri"    # Landroid/net/Uri;
    .param p2, "selectedTrackIndex"    # I
    .param p3, "isInitSegment"    # Z
    .param p4, "cmcdDataFactory"    # Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    .line 1208
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1209
    return-object v0

    .line 1212
    :cond_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->keyCache:Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

    invoke-virtual {v1, p1}, Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;->remove(Landroid/net/Uri;)[B

    move-result-object v1

    .line 1213
    .local v1, "encryptionKey":[B
    if-eqz v1, :cond_1

    .line 1217
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->keyCache:Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

    invoke-virtual {v2, p1, v1}, Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;->put(Landroid/net/Uri;[B)[B

    .line 1218
    return-object v0

    .line 1221
    :cond_1
    new-instance v0, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v0}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    .line 1222
    invoke-virtual {v0, p1}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroidx/media3/datasource/DataSpec$Builder;->setFlags(I)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v0

    .line 1223
    .local v0, "dataSpec":Landroidx/media3/datasource/DataSpec;
    if-eqz p4, :cond_3

    .line 1224
    if-eqz p3, :cond_2

    .line 1225
    const-string v2, "i"

    invoke-virtual {p4, v2}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setObjectType(Ljava/lang/String;)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    .line 1227
    :cond_2
    invoke-virtual {p4}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->createCmcdData()Landroidx/media3/exoplayer/upstream/CmcdData;

    move-result-object v2

    .line 1228
    .local v2, "cmcdData":Landroidx/media3/exoplayer/upstream/CmcdData;
    invoke-virtual {v2, v0}, Landroidx/media3/exoplayer/upstream/CmcdData;->addToDataSpec(Landroidx/media3/datasource/DataSpec;)Landroidx/media3/datasource/DataSpec;

    move-result-object v0

    .line 1231
    .end local v2    # "cmcdData":Landroidx/media3/exoplayer/upstream/CmcdData;
    :cond_3
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;

    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->encryptionDataSource:Landroidx/media3/datasource/DataSource;

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroupFormats:[Landroidx/media3/common/Format;

    aget-object v6, v3, p2

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 1235
    invoke-interface {v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectionReason()I

    move-result v7

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 1236
    invoke-interface {v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectionData()Ljava/lang/Object;

    move-result-object v8

    iget-object v9, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->scratchSpace:[B

    move-object v3, v2

    move-object v5, v0

    invoke-direct/range {v3 .. v9}, Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;-><init>(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;Landroidx/media3/common/Format;ILjava/lang/Object;[B)V

    .line 1231
    return-object v2
.end method

.method private resolveTimeToLiveEdgeUs(J)J
    .locals 4
    .param p1, "playbackPositionUs"    # J

    .line 1189
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1190
    .local v0, "resolveTimeToLiveEdgePossible":Z
    :goto_0
    if-eqz v0, :cond_1

    .line 1191
    iget-wide v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    sub-long v2, v1, p1

    goto :goto_1

    .line 1192
    :cond_1
    nop

    .line 1190
    :goto_1
    return-wide v2
.end method

.method private static shouldForceKeepCurrentTrackSelection(ZZLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JILandroidx/media3/exoplayer/hls/HlsMediaChunk;JJ)Z
    .locals 7
    .param p0, "switchingTrack"    # Z
    .param p1, "oldTrackExcluded"    # Z
    .param p2, "playlist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p3, "mediaSequence"    # J
    .param p5, "part"    # I
    .param p6, "previousChunk"    # Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .param p7, "startOfPlaylistInPeriodUs"    # J
    .param p9, "largestReadPositionUs"    # J

    .line 1154
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 1156
    return v0

    .line 1158
    :cond_0
    if-eqz p1, :cond_1

    .line 1160
    return v0

    .line 1162
    :cond_1
    if-nez p6, :cond_2

    .line 1164
    return v0

    .line 1166
    :cond_2
    move-object v1, p2

    iget-wide v2, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v2, p3, v2

    const/4 v3, 0x1

    if-gez v2, :cond_3

    .line 1168
    return v3

    .line 1172
    :cond_3
    invoke-static {p2, p3, p4, p5}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getNextSegmentHolder(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JI)Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    move-result-object v2

    .line 1173
    .local v2, "segmentBaseHolder":Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    if-nez v2, :cond_4

    .line 1175
    return v0

    .line 1177
    :cond_4
    iget-object v4, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-wide v4, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->relativeStartTimeUs:J

    add-long/2addr v4, p7

    .line 1179
    .local v4, "startTimeInPeriodUs":J
    cmp-long v6, v4, p9

    if-gez v6, :cond_5

    .line 1182
    return v3

    .line 1185
    :cond_5
    return v0
.end method

.method private updateLiveEdgeTimeUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)V
    .locals 4
    .param p1, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 1196
    nop

    .line 1197
    iget-boolean v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-eqz v0, :cond_0

    .line 1198
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_0

    .line 1199
    :cond_0
    invoke-virtual {p1}, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->getEndTimeUs()J

    move-result-wide v0

    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v2

    sub-long/2addr v0, v2

    :goto_0
    iput-wide v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->liveEdgeInPeriodTimeUs:J

    .line 1200
    return-void
.end method


# virtual methods
.method public createFallbackOptions(Landroid/net/Uri;)Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;
    .locals 14
    .param p1, "playlistUrl"    # Landroid/net/Uri;

    .line 971
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 972
    .local v0, "nowMs":J
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 973
    invoke-interface {v2, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroup(Landroid/net/Uri;)Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 976
    .local v2, "currentRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->size()I

    move-result v9

    .line 977
    .local v9, "numberOfLocations":I
    const/4 v3, 0x0

    .line 978
    .local v3, "numberOfExcludedLocations":I
    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPlaylistUrls()Lcom/google/common/collect/ImmutableSet;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/common/collect/ImmutableSet;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v4

    move v10, v3

    .end local v3    # "numberOfExcludedLocations":I
    .local v10, "numberOfExcludedLocations":I
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 979
    .local v3, "url":Landroid/net/Uri;
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v5, v3, v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->isExcluded(Landroid/net/Uri;J)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 982
    add-int/lit8 v10, v10, 0x1

    .line 984
    .end local v3    # "url":Landroid/net/Uri;
    :cond_0
    goto :goto_0

    .line 985
    :cond_1
    invoke-virtual {p0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getTrackSelection()Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    move-result-object v3

    invoke-interface {v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->length()I

    move-result v11

    .line 986
    .local v11, "numberOfTracks":I
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    if-eqz v3, :cond_2

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    .line 987
    invoke-interface {v3}, Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;->isActive()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    move v12, v3

    .line 988
    .local v12, "contentSteeringActive":Z
    new-instance v13, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;

    .line 992
    invoke-direct {p0, v0, v1, v12}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getExcludedTrackCount(JZ)I

    move-result v7

    move-object v3, v13

    move v4, v9

    move v5, v10

    move v6, v11

    move v8, v12

    invoke-direct/range {v3 .. v8}, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;-><init>(IIIIZ)V

    .line 988
    return-object v13
.end method

.method public createFallbackOptions(Landroidx/media3/exoplayer/source/chunk/Chunk;)Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;
    .locals 11
    .param p1, "chunk"    # Landroidx/media3/exoplayer/source/chunk/Chunk;

    .line 1002
    instance-of v0, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    if-eqz v0, :cond_0

    .line 1005
    move-object v0, p1

    check-cast v0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    invoke-virtual {p0, v0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->createFallbackOptions(Landroid/net/Uri;)Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;

    move-result-object v0

    return-object v0

    .line 1009
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1010
    .local v0, "nowMs":J
    invoke-virtual {p0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getTrackSelection()Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    move-result-object v2

    invoke-interface {v2}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->length()I

    move-result v2

    .line 1011
    .local v2, "numberOfTracks":I
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    if-eqz v3, :cond_1

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    .line 1012
    invoke-interface {v3}, Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;->isActive()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    move v9, v3

    .line 1013
    .local v9, "contentSteeringActive":Z
    new-instance v10, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;

    .line 1017
    invoke-direct {p0, v0, v1, v9}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getExcludedTrackCount(JZ)I

    move-result v7

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v3, v10

    move v6, v2

    move v8, v9

    invoke-direct/range {v3 .. v8}, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackOptions;-><init>(IIIIZ)V

    .line 1013
    return-object v10
.end method

.method public createMediaChunkIterators(Landroidx/media3/exoplayer/hls/HlsMediaChunk;J)[Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;
    .locals 16
    .param p1, "previous"    # Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .param p2, "loadPositionUs"    # J

    .line 842
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    if-nez v9, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackGroup:Landroidx/media3/common/TrackGroup;

    iget-object v1, v9, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->trackFormat:Landroidx/media3/common/Format;

    invoke-virtual {v0, v1}, Landroidx/media3/common/TrackGroup;->indexOf(Landroidx/media3/common/Format;)I

    move-result v0

    :goto_0
    move v10, v0

    .line 843
    .local v10, "oldTrackIndex":I
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->length()I

    move-result v0

    new-array v11, v0, [Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;

    .line 844
    .local v11, "chunkIterators":[Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;
    const/4 v0, 0x0

    move v12, v0

    .local v12, "i":I
    :goto_1
    array-length v0, v11

    if-ge v12, v0, :cond_3

    .line 845
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0, v12}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getIndexInTrackGroup(I)I

    move-result v13

    .line 846
    .local v13, "trackIndex":I
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v0, v0, v13

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPlaylistUrl()Landroid/net/Uri;

    move-result-object v14

    .line 847
    .local v14, "playlistUrl":Landroid/net/Uri;
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, v14}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->isSnapshotValid(Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 848
    sget-object v0, Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;->EMPTY:Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;

    aput-object v0, v11, v12

    .line 849
    goto :goto_3

    .line 852
    :cond_1
    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 853
    const/4 v1, 0x0

    invoke-interface {v0, v14, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v15

    .line 855
    .local v15, "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    invoke-static {v15}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 856
    iget-wide v2, v15, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v0, v8, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 857
    invoke-interface {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v4

    sub-long v6, v2, v4

    .line 858
    .local v6, "startOfPlaylistInPeriodUs":J
    if-eq v13, v10, :cond_2

    const/4 v0, 0x1

    move v2, v0

    goto :goto_2

    :cond_2
    move v2, v1

    .line 859
    .local v2, "switchingTrack":Z
    :goto_2
    nop

    .line 860
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v3, v15

    move-wide v4, v6

    move-wide v8, v6

    .end local v6    # "startOfPlaylistInPeriodUs":J
    .local v8, "startOfPlaylistInPeriodUs":J
    move-wide/from16 v6, p2

    invoke-direct/range {v0 .. v7}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getNextMediaSequenceAndPartIndex(Landroidx/media3/exoplayer/hls/HlsMediaChunk;ZLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JJ)Landroid/util/Pair;

    move-result-object v0

    .line 862
    .local v0, "chunkMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 863
    .local v3, "chunkMediaSequence":J
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 864
    .local v1, "partIndex":I
    new-instance v5, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;

    iget-object v6, v15, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    .line 868
    invoke-static {v15, v3, v4, v1}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getSegmentBaseList(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JI)Ljava/util/List;

    move-result-object v7

    invoke-direct {v5, v6, v8, v9, v7}, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsMediaPlaylistSegmentIterator;-><init>(Ljava/lang/String;JLjava/util/List;)V

    aput-object v5, v11, v12

    .line 844
    .end local v0    # "chunkMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .end local v1    # "partIndex":I
    .end local v2    # "switchingTrack":Z
    .end local v3    # "chunkMediaSequence":J
    .end local v8    # "startOfPlaylistInPeriodUs":J
    .end local v13    # "trackIndex":I
    .end local v14    # "playlistUrl":Landroid/net/Uri;
    .end local v15    # "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    :goto_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    goto :goto_1

    .line 870
    .end local v12    # "i":I
    :cond_3
    return-object v11
.end method

.method public getAdjustedSeekPositionUs(JLandroidx/media3/exoplayer/SeekParameters;)J
    .locals 20
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Landroidx/media3/exoplayer/SeekParameters;

    .line 300
    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v1}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectedIndex()I

    move-result v1

    .line 303
    .local v1, "selectedIndex":I
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    array-length v2, v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 304
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v4, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 305
    invoke-interface {v5}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectedIndexInTrackGroup()I

    move-result v5

    aget-object v4, v4, v5

    .line 306
    invoke-virtual {v4}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPlaylistUrl()Landroid/net/Uri;

    move-result-object v4

    .line 304
    invoke-interface {v2, v4, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v2

    goto :goto_0

    .line 308
    :cond_0
    const/4 v2, 0x0

    :goto_0
    nop

    .line 310
    .local v2, "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    if-eqz v2, :cond_3

    iget-object v4, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    .line 327
    :cond_1
    iget-wide v4, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v6, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 328
    invoke-interface {v6}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 329
    .local v4, "startOfPlaylistInPeriodUs":J
    sub-long v13, p1, v4

    .line 330
    .local v13, "relativePositionUs":J
    iget-object v6, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 333
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 331
    invoke-static {v6, v7, v3, v3}, Landroidx/media3/common/util/Util;->binarySearchFloor(Ljava/util/List;Ljava/lang/Comparable;ZZ)I

    move-result v15

    .line 336
    .local v15, "segmentIndex":I
    iget-object v6, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v6, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    iget-wide v11, v6, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    .line 337
    .local v11, "firstSyncUs":J
    move-wide v6, v11

    .line 338
    .local v6, "secondSyncUs":J
    iget-boolean v8, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasIndependentSegments:Z

    if-eqz v8, :cond_2

    iget-object v8, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v3

    if-eq v15, v8, :cond_2

    .line 339
    iget-object v3, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    add-int/lit8 v8, v15, 0x1

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    iget-wide v6, v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->relativeStartTimeUs:J

    move-wide/from16 v16, v6

    goto :goto_1

    .line 341
    :cond_2
    move-wide/from16 v16, v6

    .end local v6    # "secondSyncUs":J
    .local v16, "secondSyncUs":J
    :goto_1
    move-object/from16 v6, p3

    move-wide v7, v13

    move-wide v9, v11

    move-wide/from16 v18, v11

    .end local v11    # "firstSyncUs":J
    .local v18, "firstSyncUs":J
    move-wide/from16 v11, v16

    invoke-virtual/range {v6 .. v12}, Landroidx/media3/exoplayer/SeekParameters;->resolveSeekPositionUs(JJJ)J

    move-result-wide v6

    add-long/2addr v6, v4

    return-wide v6

    .line 311
    .end local v4    # "startOfPlaylistInPeriodUs":J
    .end local v13    # "relativePositionUs":J
    .end local v15    # "segmentIndex":I
    .end local v16    # "secondSyncUs":J
    .end local v18    # "firstSyncUs":J
    :cond_3
    :goto_2
    return-wide p1
.end method

.method public getChunkPublicationState(Landroidx/media3/exoplayer/hls/HlsMediaChunk;)I
    .locals 9
    .param p1, "mediaChunk"    # Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    .line 354
    iget v0, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 356
    return v2

    .line 358
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v1, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    .line 360
    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v0

    .line 359
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 362
    .local v0, "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    iget-wide v4, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->chunkIndex:J

    iget-wide v6, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long/2addr v4, v6

    long-to-int v1, v4

    .line 363
    .local v1, "segmentIndexInPlaylist":I
    if-gez v1, :cond_1

    .line 365
    return v2

    .line 368
    :cond_1
    iget-object v4, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_2

    .line 369
    iget-object v4, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    iget-object v4, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    goto :goto_0

    .line 370
    :cond_2
    iget-object v4, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    :goto_0
    nop

    .line 371
    .local v4, "partsInCurrentPlaylist":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    iget v5, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x2

    if-lt v5, v6, :cond_3

    .line 379
    return v7

    .line 381
    :cond_3
    iget v5, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;

    .line 382
    .local v5, "newPart":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    iget-boolean v6, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;->isPreload:Z

    if-eqz v6, :cond_4

    .line 384
    return v3

    .line 386
    :cond_4
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v6, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;->url:Ljava/lang/String;

    invoke-static {v3, v6}, Landroidx/media3/common/util/UriUtil;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 387
    .local v3, "newUri":Landroid/net/Uri;
    iget-object v6, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->dataSpec:Landroidx/media3/datasource/DataSpec;

    iget-object v6, v6, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    .line 388
    .local v6, "mediaChunkUri":Landroid/net/Uri;
    iget-object v8, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

    if-eqz v8, :cond_5

    .line 389
    invoke-static {v6}, Landroidx/media3/exoplayer/upstream/CmcdData;->removeFromUri(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v6

    .line 391
    :cond_5
    invoke-static {v3, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 392
    goto :goto_1

    .line 393
    :cond_6
    move v2, v7

    .line 391
    :goto_1
    return v2
.end method

.method public getNextChunk(Landroidx/media3/exoplayer/LoadingInfo;JJLjava/util/List;ZLandroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;)V
    .locals 60
    .param p1, "loadingInfo"    # Landroidx/media3/exoplayer/LoadingInfo;
    .param p2, "loadPositionUs"    # J
    .param p4, "largestReadPositionUs"    # J
    .param p7, "allowEndOfStream"    # Z
    .param p8, "out"    # Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/LoadingInfo;",
            "JJ",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/HlsMediaChunk;",
            ">;Z",
            "Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;",
            ")V"
        }
    .end annotation

    .line 447
    .local p6, "queue":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/HlsMediaChunk;>;"
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-wide/from16 v13, p2

    move-object/from16 v15, p8

    invoke-interface/range {p6 .. p6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-static/range {p6 .. p6}, Lcom/google/common/collect/Iterables;->getLast(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    :goto_0
    move-object v10, v0

    .line 448
    .local v10, "previous":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    if-nez v10, :cond_1

    const/4 v0, -0x1

    goto :goto_1

    :cond_1
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackGroup:Landroidx/media3/common/TrackGroup;

    iget-object v1, v10, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->trackFormat:Landroidx/media3/common/Format;

    invoke-virtual {v0, v1}, Landroidx/media3/common/TrackGroup;->indexOf(Landroidx/media3/common/Format;)I

    move-result v0

    :goto_1
    move v6, v0

    .line 449
    .local v6, "oldTrackIndex":I
    iget-wide v4, v12, Landroidx/media3/exoplayer/LoadingInfo;->playbackPositionUs:J

    .line 450
    .local v4, "playbackPositionUs":J
    sub-long v0, v13, v4

    .line 451
    .local v0, "bufferedDurationUs":J
    invoke-direct {v11, v4, v5}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->resolveTimeToLiveEdgeUs(J)J

    move-result-wide v2

    .line 452
    .local v2, "timeToLiveEdgeUs":J
    const-wide/16 v8, 0x0

    if-eqz v10, :cond_3

    iget-boolean v7, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->independentSegments:Z

    if-nez v7, :cond_3

    .line 459
    invoke-virtual {v10}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->getDurationUs()J

    move-result-wide v16

    .line 460
    .local v16, "subtractedDurationUs":J
    move-wide/from16 v29, v4

    .end local v4    # "playbackPositionUs":J
    .local v29, "playbackPositionUs":J
    sub-long v4, v0, v16

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 461
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v2, v4

    if-eqz v4, :cond_2

    .line 462
    sub-long v4, v2, v16

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    move-wide v4, v0

    move-wide/from16 v50, v2

    goto :goto_2

    .line 461
    :cond_2
    move-wide v4, v0

    move-wide/from16 v50, v2

    goto :goto_2

    .line 452
    .end local v16    # "subtractedDurationUs":J
    .end local v29    # "playbackPositionUs":J
    .restart local v4    # "playbackPositionUs":J
    :cond_3
    move-wide/from16 v29, v4

    .line 467
    .end local v4    # "playbackPositionUs":J
    .restart local v29    # "playbackPositionUs":J
    move-wide v4, v0

    move-wide/from16 v50, v2

    .end local v0    # "bufferedDurationUs":J
    .end local v2    # "timeToLiveEdgeUs":J
    .local v4, "bufferedDurationUs":J
    .local v50, "timeToLiveEdgeUs":J
    :goto_2
    invoke-virtual {v11, v10, v13, v14}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->createMediaChunkIterators(Landroidx/media3/exoplayer/hls/HlsMediaChunk;J)[Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;

    move-result-object v52

    .line 468
    .local v52, "mediaChunkIterators":[Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;
    const/4 v3, 0x1

    const/4 v1, -0x1

    if-eq v6, v1, :cond_4

    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    iget-object v2, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 472
    invoke-interface {v2, v6}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->indexOf(I)I

    move-result v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 471
    invoke-interface {v0, v2, v7, v8}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->isTrackExcluded(IJ)Z

    move-result v0

    if-eqz v0, :cond_4

    move/from16 v17, v3

    goto :goto_3

    :cond_4
    const/16 v17, 0x0

    .line 473
    .local v17, "oldTrackExcluded":Z
    :goto_3
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    move-object/from16 v18, v0

    move-wide/from16 v19, v29

    move-wide/from16 v21, v4

    move-wide/from16 v23, v50

    move-object/from16 v25, p6

    move-object/from16 v26, v52

    invoke-interface/range {v18 .. v26}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->updateSelectedTrack(JJJLjava/util/List;[Landroidx/media3/exoplayer/source/chunk/MediaChunkIterator;)V

    .line 475
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectedIndexInTrackGroup()I

    move-result v8

    .line 476
    .local v8, "selectedTrackIndex":I
    if-eq v6, v8, :cond_5

    move v2, v3

    goto :goto_4

    :cond_5
    const/4 v2, 0x0

    .line 477
    .local v2, "switchingTrack":Z
    :goto_4
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v0, v0, v8

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPlaylistUrl()Landroid/net/Uri;

    move-result-object v7

    .line 480
    .local v7, "selectedPlaylistUrl":Landroid/net/Uri;
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    if-eqz v0, :cond_6

    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    invoke-interface {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;->isActive()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 481
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v0, v0, v8

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPathwayId()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v35, v0

    goto :goto_5

    .line 482
    :cond_6
    const/16 v35, 0x0

    :goto_5
    nop

    .line 483
    .local v35, "pathwayIdForSelectedPlaylistUrl":Ljava/lang/String;
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, v7}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->isSnapshotValid(Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 484
    iput-object v7, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->playlistUrl:Landroid/net/Uri;

    .line 485
    iput-object v7, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->nextChunkStuckOnPlaylistUrl:Landroid/net/Uri;

    .line 487
    return-void

    .line 490
    :cond_7
    iget-object v0, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 491
    invoke-interface {v0, v7, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v0

    .line 493
    .local v0, "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    iget-boolean v1, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasIndependentSegments:Z

    iput-boolean v1, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->independentSegments:Z

    .line 496
    invoke-direct {v11, v0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->updateLiveEdgeTimeUs(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)V

    .line 499
    move-wide/from16 v18, v4

    .end local v4    # "bufferedDurationUs":J
    .local v18, "bufferedDurationUs":J
    iget-wide v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v1, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v20

    sub-long v33, v3, v20

    .line 500
    .local v33, "startOfPlaylistInPeriodUs":J
    nop

    .line 501
    move-object/from16 v36, v0

    .end local v0    # "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .local v36, "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    move-object/from16 v0, p0

    const/16 v28, -0x1

    move-object v1, v10

    const/4 v4, 0x1

    move-object/from16 v3, v36

    move v12, v4

    move-wide/from16 v13, v18

    move-wide/from16 v53, v29

    .end local v18    # "bufferedDurationUs":J
    .end local v29    # "playbackPositionUs":J
    .local v13, "bufferedDurationUs":J
    .local v53, "playbackPositionUs":J
    move-wide/from16 v4, v33

    move/from16 v55, v6

    move-object v9, v7

    .end local v6    # "oldTrackIndex":I
    .end local v7    # "selectedPlaylistUrl":Landroid/net/Uri;
    .local v9, "selectedPlaylistUrl":Landroid/net/Uri;
    .local v55, "oldTrackIndex":I
    move-wide/from16 v6, p2

    invoke-direct/range {v0 .. v7}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getNextMediaSequenceAndPartIndex(Landroidx/media3/exoplayer/hls/HlsMediaChunk;ZLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JJ)Landroid/util/Pair;

    move-result-object v0

    .line 503
    .local v0, "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v29

    .line 504
    .local v29, "chunkMediaSequence":J
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 505
    .local v1, "partIndex":I
    nop

    .line 506
    move/from16 v16, v2

    move-object/from16 v18, v36

    move-wide/from16 v19, v29

    move/from16 v21, v1

    move-object/from16 v22, v10

    move-wide/from16 v23, v33

    move-wide/from16 v25, p4

    invoke-static/range {v16 .. v26}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->shouldForceKeepCurrentTrackSelection(ZZLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JILandroidx/media3/exoplayer/hls/HlsMediaChunk;JJ)Z

    move-result v16

    .line 515
    .local v16, "shouldForceKeepCurrentTrackSelection":Z
    if-eqz v16, :cond_8

    .line 516
    move/from16 v18, v55

    .line 517
    .end local v8    # "selectedTrackIndex":I
    .local v18, "selectedTrackIndex":I
    iget-object v3, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v3, v3, v18

    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPlaylistUrl()Landroid/net/Uri;

    move-result-object v9

    .line 518
    iget-object v3, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 519
    invoke-interface {v3, v9, v12}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v7

    .line 521
    .end local v36    # "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .local v7, "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    invoke-static {v7}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    iget-wide v3, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->startTimeUs:J

    iget-object v5, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v5}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getInitialStartTimeUs()J

    move-result-wide v5

    sub-long v33, v3, v5

    .line 524
    nop

    .line 525
    const/4 v5, 0x0

    move-object/from16 v3, p0

    move-object v4, v10

    move-object v6, v7

    move-object/from16 v20, v7

    move/from16 v12, v28

    .end local v7    # "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .local v20, "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    move-wide/from16 v7, v33

    move-object/from16 v22, v9

    move-object/from16 v21, v10

    .end local v9    # "selectedPlaylistUrl":Landroid/net/Uri;
    .end local v10    # "previous":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .local v21, "previous":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .local v22, "selectedPlaylistUrl":Landroid/net/Uri;
    move-wide/from16 v9, p2

    invoke-direct/range {v3 .. v10}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getNextMediaSequenceAndPartIndex(Landroidx/media3/exoplayer/hls/HlsMediaChunk;ZLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JJ)Landroid/util/Pair;

    move-result-object v3

    .line 531
    .local v3, "nextMediaSequenceAndPartIndexWithoutAdapting":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v29

    .line 532
    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v9, v1

    move/from16 v8, v18

    move-object/from16 v1, v20

    move-object/from16 v10, v22

    move-wide/from16 v6, v29

    move-wide/from16 v22, v33

    goto :goto_6

    .line 515
    .end local v3    # "nextMediaSequenceAndPartIndexWithoutAdapting":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .end local v18    # "selectedTrackIndex":I
    .end local v20    # "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .end local v21    # "previous":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .end local v22    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v8    # "selectedTrackIndex":I
    .restart local v9    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v10    # "previous":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .restart local v36    # "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    :cond_8
    move-object/from16 v21, v10

    move/from16 v12, v28

    .end local v10    # "previous":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .restart local v21    # "previous":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    move-object v10, v9

    move-wide/from16 v6, v29

    move-wide/from16 v22, v33

    move v9, v1

    move-object/from16 v1, v36

    .line 537
    .end local v29    # "chunkMediaSequence":J
    .end local v33    # "startOfPlaylistInPeriodUs":J
    .end local v36    # "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .local v1, "playlist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .local v6, "chunkMediaSequence":J
    .local v9, "partIndex":I
    .local v10, "selectedPlaylistUrl":Landroid/net/Uri;
    .local v22, "startOfPlaylistInPeriodUs":J
    :goto_6
    move/from16 v4, v55

    .end local v55    # "oldTrackIndex":I
    .local v4, "oldTrackIndex":I
    if-eq v8, v4, :cond_9

    if-eq v4, v12, :cond_9

    .line 538
    iget-object v3, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v3, v3, v4

    .line 539
    .local v3, "oldRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    iget-object v5, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getCurrentPlaylistUrl()Landroid/net/Uri;

    move-result-object v12

    invoke-interface {v5, v12}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->deactivatePlaylistForPlayback(Landroid/net/Uri;)V

    .line 542
    .end local v3    # "oldRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_9
    move v12, v2

    .end local v2    # "switchingTrack":Z
    .local v12, "switchingTrack":Z
    iget-wide v2, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    cmp-long v2, v6, v2

    if-gez v2, :cond_a

    .line 543
    new-instance v2, Landroidx/media3/exoplayer/source/BehindLiveWindowException;

    invoke-direct {v2}, Landroidx/media3/exoplayer/source/BehindLiveWindowException;-><init>()V

    iput-object v2, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    .line 544
    return-void

    .line 548
    :cond_a
    nop

    .line 549
    invoke-static {v1, v6, v7, v9}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getNextSegmentHolder(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JI)Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    move-result-object v2

    .line 550
    .local v2, "segmentBaseHolder":Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    const-wide/16 v24, 0x1

    if-nez v2, :cond_e

    .line 551
    iget-boolean v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    if-nez v3, :cond_b

    .line 553
    iput-object v10, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->playlistUrl:Landroid/net/Uri;

    .line 554
    iput-object v10, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->nextChunkStuckOnPlaylistUrl:Landroid/net/Uri;

    .line 555
    return-void

    .line 556
    :cond_b
    if-nez p7, :cond_d

    iget-object v3, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_c

    move-object/from16 v18, v0

    move-wide/from16 v26, v6

    move/from16 v20, v9

    move-object/from16 v29, v10

    goto :goto_7

    .line 561
    :cond_c
    new-instance v3, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    iget-object v5, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 563
    invoke-static {v5}, Lcom/google/common/collect/Iterables;->getLast(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    move-wide/from16 v26, v6

    .end local v6    # "chunkMediaSequence":J
    .local v26, "chunkMediaSequence":J
    iget-wide v6, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    move-object/from16 v18, v0

    .end local v0    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .local v18, "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    iget-object v0, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    .line 564
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    move/from16 v20, v9

    move-object/from16 v29, v10

    .end local v9    # "partIndex":I
    .end local v10    # "selectedPlaylistUrl":Landroid/net/Uri;
    .local v20, "partIndex":I
    .local v29, "selectedPlaylistUrl":Landroid/net/Uri;
    int-to-long v9, v0

    add-long/2addr v6, v9

    sub-long v6, v6, v24

    const/4 v0, -0x1

    invoke-direct {v3, v5, v6, v7, v0}, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;JI)V

    move-object v2, v3

    const/4 v0, 0x1

    goto :goto_8

    .line 556
    .end local v18    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .end local v20    # "partIndex":I
    .end local v26    # "chunkMediaSequence":J
    .end local v29    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v0    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .restart local v6    # "chunkMediaSequence":J
    .restart local v9    # "partIndex":I
    .restart local v10    # "selectedPlaylistUrl":Landroid/net/Uri;
    :cond_d
    move-object/from16 v18, v0

    move-wide/from16 v26, v6

    move/from16 v20, v9

    move-object/from16 v29, v10

    .line 557
    .end local v0    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .end local v6    # "chunkMediaSequence":J
    .end local v9    # "partIndex":I
    .end local v10    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v18    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .restart local v20    # "partIndex":I
    .restart local v26    # "chunkMediaSequence":J
    .restart local v29    # "selectedPlaylistUrl":Landroid/net/Uri;
    :goto_7
    const/4 v0, 0x1

    iput-boolean v0, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->endOfStream:Z

    .line 558
    return-void

    .line 550
    .end local v18    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .end local v20    # "partIndex":I
    .end local v26    # "chunkMediaSequence":J
    .end local v29    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v0    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .restart local v6    # "chunkMediaSequence":J
    .restart local v9    # "partIndex":I
    .restart local v10    # "selectedPlaylistUrl":Landroid/net/Uri;
    :cond_e
    move-object/from16 v18, v0

    move-wide/from16 v26, v6

    move/from16 v20, v9

    move-object/from16 v29, v10

    const/4 v0, 0x1

    .line 569
    .end local v0    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .end local v6    # "chunkMediaSequence":J
    .end local v9    # "partIndex":I
    .end local v10    # "selectedPlaylistUrl":Landroid/net/Uri;
    .restart local v18    # "nextMediaSequenceAndPartIndex":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    .restart local v20    # "partIndex":I
    .restart local v26    # "chunkMediaSequence":J
    .restart local v29    # "selectedPlaylistUrl":Landroid/net/Uri;
    :goto_8
    const/4 v3, 0x0

    iput-object v3, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->nextChunkStuckOnPlaylistUrl:Landroid/net/Uri;

    .line 571
    const/4 v3, 0x0

    .line 572
    .local v3, "cmcdDataFactory":Landroidx/media3/exoplayer/upstream/CmcdData$Factory;
    iget-object v5, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

    if-eqz v5, :cond_13

    .line 573
    new-instance v5, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    iget-object v6, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

    const-string v7, "h"

    invoke-direct {v5, v6, v7}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;-><init>(Landroidx/media3/exoplayer/upstream/CmcdConfiguration;Ljava/lang/String;)V

    iget-object v6, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 575
    invoke-virtual {v5, v6}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setTrackSelection(Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v5

    .line 576
    const-wide/16 v6, 0x0

    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setBufferedDurationUs(J)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v5

    move v6, v0

    move-object/from16 v0, p1

    iget v7, v0, Landroidx/media3/exoplayer/LoadingInfo;->playbackSpeed:F

    .line 577
    invoke-virtual {v5, v7}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setPlaybackRate(F)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v5

    iget-boolean v7, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->hasEndTag:Z

    .line 578
    xor-int/2addr v7, v6

    invoke-virtual {v5, v7}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setIsLive(Z)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v5

    iget-wide v9, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->lastChunkRequestRealtimeMs:J

    .line 579
    invoke-virtual {v0, v9, v10}, Landroidx/media3/exoplayer/LoadingInfo;->rebufferedSince(J)Z

    move-result v7

    invoke-virtual {v5, v7}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setDidRebuffer(Z)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v5

    .line 580
    invoke-interface/range {p6 .. p6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    invoke-virtual {v5, v7}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setIsBufferEmpty(Z)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v5

    iget-object v7, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-wide v9, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->durationUs:J

    .line 581
    invoke-virtual {v5, v9, v10}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setChunkDurationUs(J)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v3

    .line 583
    iget v5, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->partIndex:I

    const/4 v7, -0x1

    if-ne v5, v7, :cond_f

    .line 584
    iget-wide v9, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->mediaSequence:J

    add-long v9, v9, v24

    goto :goto_9

    .line 585
    :cond_f
    iget-wide v9, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->mediaSequence:J

    :goto_9
    nop

    .line 587
    .local v9, "nextMediaSequence":J
    iget v5, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->partIndex:I

    const/4 v7, -0x1

    if-ne v5, v7, :cond_10

    .line 588
    goto :goto_a

    .line 589
    :cond_10
    iget v5, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->partIndex:I

    add-int/2addr v5, v6

    move v7, v5

    :goto_a
    move v5, v7

    .line 590
    .local v5, "nextPartIndex":I
    nop

    .line 591
    invoke-static {v1, v9, v10, v5}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getNextSegmentHolder(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;JI)Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;

    move-result-object v7

    .line 592
    .local v7, "nextSegmentBaseHolder":Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    if-eqz v7, :cond_12

    .line 593
    iget-object v6, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v0, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->url:Ljava/lang/String;

    invoke-static {v6, v0}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 594
    .local v0, "uri":Landroid/net/Uri;
    iget-object v6, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    move/from16 v55, v4

    .end local v4    # "oldTrackIndex":I
    .restart local v55    # "oldTrackIndex":I
    iget-object v4, v7, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-object v4, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->url:Ljava/lang/String;

    invoke-static {v6, v4}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 595
    .local v4, "nextUri":Landroid/net/Uri;
    invoke-static {v0, v4}, Landroidx/media3/common/util/UriUtil;->getRelativePath(Landroid/net/Uri;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setNextObjectRequest(Ljava/lang/String;)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    .line 597
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v0

    .end local v0    # "uri":Landroid/net/Uri;
    .local v24, "uri":Landroid/net/Uri;
    iget-object v0, v7, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    move-object/from16 v28, v4

    move/from16 v25, v5

    .end local v4    # "nextUri":Landroid/net/Uri;
    .end local v5    # "nextPartIndex":I
    .local v25, "nextPartIndex":I
    .local v28, "nextUri":Landroid/net/Uri;
    iget-wide v4, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->byteRangeOffset:J

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "-"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 598
    .local v0, "nextRangeRequest":Ljava/lang/String;
    iget-object v4, v7, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-wide v4, v4, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->byteRangeLength:J

    const-wide/16 v30, -0x1

    cmp-long v4, v4, v30

    if-eqz v4, :cond_11

    .line 599
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v7, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-wide v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->byteRangeOffset:J

    move-object/from16 v30, v0

    .end local v0    # "nextRangeRequest":Ljava/lang/String;
    .local v30, "nextRangeRequest":Ljava/lang/String;
    iget-object v0, v7, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    move-wide/from16 v31, v9

    .end local v9    # "nextMediaSequence":J
    .local v31, "nextMediaSequence":J
    iget-wide v9, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->byteRangeLength:J

    add-long/2addr v5, v9

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v30    # "nextRangeRequest":Ljava/lang/String;
    .restart local v0    # "nextRangeRequest":Ljava/lang/String;
    goto :goto_b

    .line 598
    .end local v31    # "nextMediaSequence":J
    .restart local v9    # "nextMediaSequence":J
    :cond_11
    move-object/from16 v30, v0

    move-wide/from16 v31, v9

    .line 603
    .end local v9    # "nextMediaSequence":J
    .restart local v31    # "nextMediaSequence":J
    :goto_b
    invoke-virtual {v3, v0}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setNextRangeRequest(Ljava/lang/String;)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    goto :goto_c

    .line 592
    .end local v0    # "nextRangeRequest":Ljava/lang/String;
    .end local v24    # "uri":Landroid/net/Uri;
    .end local v25    # "nextPartIndex":I
    .end local v28    # "nextUri":Landroid/net/Uri;
    .end local v31    # "nextMediaSequence":J
    .end local v55    # "oldTrackIndex":I
    .local v4, "oldTrackIndex":I
    .restart local v5    # "nextPartIndex":I
    .restart local v9    # "nextMediaSequence":J
    :cond_12
    move/from16 v55, v4

    move/from16 v25, v5

    move-wide/from16 v31, v9

    .line 606
    .end local v4    # "oldTrackIndex":I
    .end local v5    # "nextPartIndex":I
    .end local v7    # "nextSegmentBaseHolder":Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    .end local v9    # "nextMediaSequence":J
    .restart local v55    # "oldTrackIndex":I
    :goto_c
    move-object v0, v3

    goto :goto_d

    .line 572
    .end local v55    # "oldTrackIndex":I
    .restart local v4    # "oldTrackIndex":I
    :cond_13
    move/from16 v55, v4

    .end local v4    # "oldTrackIndex":I
    .restart local v55    # "oldTrackIndex":I
    move-object v0, v3

    .line 606
    .end local v3    # "cmcdDataFactory":Landroidx/media3/exoplayer/upstream/CmcdData$Factory;
    .local v0, "cmcdDataFactory":Landroidx/media3/exoplayer/upstream/CmcdData$Factory;
    :goto_d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->lastChunkRequestRealtimeMs:J

    .line 610
    iget-object v3, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-object v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->initializationSegment:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 611
    invoke-static {v1, v3}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getFullEncryptionKeyUri(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;)Landroid/net/Uri;

    move-result-object v9

    .line 612
    .local v9, "initSegmentKeyUri":Landroid/net/Uri;
    nop

    .line 613
    const/4 v3, 0x1

    invoke-direct {v11, v9, v8, v3, v0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->maybeCreateEncryptionChunkFor(Landroid/net/Uri;IZLandroidx/media3/exoplayer/upstream/CmcdData$Factory;)Landroidx/media3/exoplayer/source/chunk/Chunk;

    move-result-object v3

    iput-object v3, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->chunk:Landroidx/media3/exoplayer/source/chunk/Chunk;

    .line 615
    iget-object v3, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->chunk:Landroidx/media3/exoplayer/source/chunk/Chunk;

    if-eqz v3, :cond_14

    .line 616
    return-void

    .line 619
    :cond_14
    iget-object v3, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    invoke-static {v1, v3}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->getFullEncryptionKeyUri(Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;)Landroid/net/Uri;

    move-result-object v10

    .line 620
    .local v10, "mediaSegmentKeyUri":Landroid/net/Uri;
    nop

    .line 621
    const/4 v3, 0x0

    invoke-direct {v11, v10, v8, v3, v0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->maybeCreateEncryptionChunkFor(Landroid/net/Uri;IZLandroidx/media3/exoplayer/upstream/CmcdData$Factory;)Landroidx/media3/exoplayer/source/chunk/Chunk;

    move-result-object v3

    iput-object v3, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->chunk:Landroidx/media3/exoplayer/source/chunk/Chunk;

    .line 623
    iget-object v3, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->chunk:Landroidx/media3/exoplayer/source/chunk/Chunk;

    if-eqz v3, :cond_15

    .line 624
    return-void

    .line 627
    :cond_15
    invoke-static {v2, v1}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->isIndependent(Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;)Z

    move-result v19

    .line 628
    .local v19, "isIndependent":Z
    nop

    .line 629
    move-object/from16 v3, v21

    move/from16 v24, v55

    .end local v55    # "oldTrackIndex":I
    .local v24, "oldTrackIndex":I
    move-wide/from16 v4, p2

    move-wide/from16 v25, v26

    .end local v26    # "chunkMediaSequence":J
    .local v25, "chunkMediaSequence":J
    move-object/from16 v6, v29

    move/from16 v7, v19

    move/from16 v55, v8

    .end local v8    # "selectedTrackIndex":I
    .local v55, "selectedTrackIndex":I
    move-object v8, v2

    move/from16 v57, v12

    move-wide/from16 v58, v13

    move/from16 v56, v20

    move-object/from16 v20, v29

    move-object v12, v9

    move-object v13, v10

    .end local v9    # "initSegmentKeyUri":Landroid/net/Uri;
    .end local v10    # "mediaSegmentKeyUri":Landroid/net/Uri;
    .end local v29    # "selectedPlaylistUrl":Landroid/net/Uri;
    .local v12, "initSegmentKeyUri":Landroid/net/Uri;
    .local v13, "mediaSegmentKeyUri":Landroid/net/Uri;
    .local v20, "selectedPlaylistUrl":Landroid/net/Uri;
    .local v56, "partIndex":I
    .local v57, "switchingTrack":Z
    .local v58, "bufferedDurationUs":J
    move-wide/from16 v9, v22

    invoke-static/range {v3 .. v10}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->shouldSpliceIn(Landroidx/media3/exoplayer/hls/HlsMediaChunk;JLandroid/net/Uri;ZLandroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;J)Z

    move-result v3

    .line 636
    .local v3, "shouldSpliceIn":Z
    if-eqz v3, :cond_16

    iget-boolean v4, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->isPreload:Z

    if-eqz v4, :cond_16

    .line 641
    return-void

    .line 644
    :cond_16
    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    move-object/from16 v27, v4

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->mediaDataSource:Landroidx/media3/datasource/DataSource;

    move-object/from16 v28, v4

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroupFormats:[Landroidx/media3/common/Format;

    aget-object v29, v4, v55

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->muxedCaptionFormats:Ljava/util/List;

    move-object/from16 v36, v4

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 655
    invoke-interface {v4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectionReason()I

    move-result v37

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 656
    invoke-interface {v4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectionData()Ljava/lang/Object;

    move-result-object v38

    iget-boolean v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->isPrimaryTimestampSource:Z

    move/from16 v39, v4

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

    move-object/from16 v40, v4

    iget-wide v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->timestampAdjusterInitializationTimeoutMs:J

    move-wide/from16 v41, v4

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->keyCache:Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

    .line 661
    invoke-virtual {v4, v13}, Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;->get(Landroid/net/Uri;)[B

    move-result-object v44

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->keyCache:Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

    .line 662
    invoke-virtual {v4, v12}, Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;->get(Landroid/net/Uri;)[B

    move-result-object v45

    iget-object v4, v11, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

    move-object/from16 v48, v4

    .line 645
    move-wide/from16 v30, v22

    move-object/from16 v32, v1

    move-object/from16 v33, v2

    move-object/from16 v34, v20

    move-object/from16 v43, v21

    move/from16 v46, v3

    move/from16 v47, v19

    move-object/from16 v49, v0

    invoke-static/range {v27 .. v49}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->createInstance(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;Landroidx/media3/datasource/DataSource;Landroidx/media3/common/Format;JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;Landroid/net/Uri;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;ZLandroidx/media3/exoplayer/hls/TimestampAdjusterProvider;JLandroidx/media3/exoplayer/hls/HlsMediaChunk;[B[BZZLandroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/exoplayer/upstream/CmcdData$Factory;)Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    move-result-object v4

    iput-object v4, v15, Landroidx/media3/exoplayer/hls/HlsChunkSource$HlsChunkHolder;->chunk:Landroidx/media3/exoplayer/source/chunk/Chunk;

    .line 667
    return-void
.end method

.method public getPreferredQueueSize(JLjava/util/List;)I
    .locals 2
    .param p1, "playbackPositionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "+",
            "Landroidx/media3/exoplayer/source/chunk/MediaChunk;",
            ">;)I"
        }
    .end annotation

    .line 887
    .local p3, "queue":Ljava/util/List;, "Ljava/util/List<+Landroidx/media3/exoplayer/source/chunk/MediaChunk;>;"
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    if-nez v0, :cond_1

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 890
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->evaluateQueueSize(JLjava/util/List;)I

    move-result v0

    return v0

    .line 888
    :cond_1
    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getPublishedPartDurationUs(Landroidx/media3/exoplayer/hls/HlsMediaChunk;)J
    .locals 6
    .param p1, "mediaChunk"    # Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    .line 403
    iget v0, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 404
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v1, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    .line 406
    invoke-interface {v0, v1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getPlaylistSnapshot(Landroid/net/Uri;Z)Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    move-result-object v0

    .line 405
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;

    .line 408
    .local v0, "mediaPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    iget-wide v1, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->chunkIndex:J

    iget-wide v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->mediaSequence:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    .line 409
    .local v1, "segmentIndexInPlaylist":I
    if-gez v1, :cond_1

    .line 411
    const-wide/16 v2, 0x0

    return-wide v2

    .line 414
    :cond_1
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 415
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->segments:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    iget-object v2, v2, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->parts:Ljava/util/List;

    goto :goto_1

    .line 416
    :cond_2
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->trailingParts:Ljava/util/List;

    :goto_1
    nop

    .line 417
    .local v2, "partsInCurrentPlaylist":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;>;"
    iget v3, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;

    .line 418
    .local v3, "part":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;
    iget-wide v4, v3, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Part;->durationUs:J

    return-wide v4
.end method

.method public getRedundantGroups()Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation

    .line 1023
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-static {v0}, Lcom/google/common/collect/ImmutableList;->copyOf([Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    return-object v0
.end method

.method public getTrackGroup()Landroidx/media3/common/TrackGroup;
    .locals 1

    .line 252
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackGroup:Landroidx/media3/common/TrackGroup;

    return-object v0
.end method

.method public getTrackSelection()Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    .locals 1

    .line 273
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    return-object v0
.end method

.method public hasIndependentSegments()Z
    .locals 1

    .line 257
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->independentSegments:Z

    return v0
.end method

.method public maybeThrowError()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    if-nez v0, :cond_1

    .line 245
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->lastPlaylistErrorUrl:Landroid/net/Uri;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->lastPlaylistErrorUrl:Landroid/net/Uri;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->nextChunkStuckOnPlaylistUrl:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->lastPlaylistErrorUrl:Landroid/net/Uri;

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->maybeThrowPlaylistRefreshError(Landroid/net/Uri;)V

    .line 248
    :cond_0
    return-void

    .line 243
    :cond_1
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    throw v0
.end method

.method public obtainsChunksForPlaylist(Landroid/net/Uri;)Z
    .locals 6
    .param p1, "playlistUrl"    # Landroid/net/Uri;

    .line 957
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 958
    .local v4, "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v5, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroup(Landroid/net/Uri;)Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 959
    const/4 v0, 0x1

    return v0

    .line 957
    .end local v4    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 962
    :cond_1
    return v2
.end method

.method public onChunkError(Landroidx/media3/exoplayer/source/chunk/Chunk;Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;)Z
    .locals 7
    .param p1, "chunk"    # Landroidx/media3/exoplayer/source/chunk/Chunk;
    .param p2, "fallbackSelection"    # Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;

    .line 791
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 792
    return v0

    .line 796
    :cond_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    invoke-interface {v1}, Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;->isActive()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 797
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    goto :goto_0

    .line 798
    :cond_1
    const/4 v1, 0x0

    :goto_0
    nop

    .line 799
    .local v1, "contentSteeringTracker":Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;
    iget-wide v2, p2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;->exclusionDurationMs:J

    .line 800
    .local v2, "exclusionDurationMs":J
    iget v4, p2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;->type:I

    packed-switch v4, :pswitch_data_0

    .line 828
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid fallback selection type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;->type:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 815
    :pswitch_0
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackGroup:Landroidx/media3/common/TrackGroup;

    iget-object v5, p1, Landroidx/media3/exoplayer/source/chunk/Chunk;->trackFormat:Landroidx/media3/common/Format;

    invoke-virtual {v4, v5}, Landroidx/media3/common/TrackGroup;->indexOf(Landroidx/media3/common/Format;)I

    move-result v4

    .line 816
    .local v4, "trackGroupIndex":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_2

    .line 817
    return v0

    .line 819
    :cond_2
    iget-object v6, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v6, v4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->indexOf(I)I

    move-result v6

    .line 820
    .local v6, "trackSelectionIndex":I
    if-ne v6, v5, :cond_3

    .line 821
    return v0

    .line 825
    :cond_3
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0, v6, v2, v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->excludeTrack(IJ)Z

    move-result v0

    return v0

    .line 802
    .end local v4    # "trackGroupIndex":I
    .end local v6    # "trackSelectionIndex":I
    :pswitch_1
    if-eqz v1, :cond_4

    .line 803
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->clearTrackExclusions()V

    .line 804
    invoke-interface {v1, v2, v3}, Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;->excludeCurrentPathway(J)Z

    move-result v0

    return v0

    .line 806
    :cond_4
    instance-of v4, p1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    if-eqz v4, :cond_5

    .line 807
    move-object v0, p1

    check-cast v0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    .line 811
    .local v0, "mediaChunk":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v5, v0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    invoke-interface {v4, v5, v2, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->excludeMediaPlaylist(Landroid/net/Uri;J)Z

    move-result v4

    return v4

    .line 813
    .end local v0    # "mediaChunk":Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    :cond_5
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onChunkLoadCompleted(Landroidx/media3/exoplayer/source/chunk/Chunk;)V
    .locals 4
    .param p1, "chunk"    # Landroidx/media3/exoplayer/source/chunk/Chunk;

    .line 720
    instance-of v0, p1, Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;

    if-eqz v0, :cond_0

    .line 721
    move-object v0, p1

    check-cast v0, Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;

    .line 722
    .local v0, "encryptionKeyChunk":Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;
    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;->getDataHolder()[B

    move-result-object v1

    iput-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->scratchSpace:[B

    .line 723
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->keyCache:Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;

    iget-object v2, v0, Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;->dataSpec:Landroidx/media3/datasource/DataSpec;

    iget-object v2, v2, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;->getResult()[B

    move-result-object v3

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-virtual {v1, v2, v3}, Landroidx/media3/exoplayer/hls/FullSegmentEncryptionKeyCache;->put(Landroid/net/Uri;[B)[B

    .line 725
    .end local v0    # "encryptionKeyChunk":Landroidx/media3/exoplayer/hls/HlsChunkSource$EncryptionKeyChunk;
    :cond_0
    return-void
.end method

.method public onPlaylistError(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;)Z
    .locals 8
    .param p1, "playlistUrl"    # Landroid/net/Uri;
    .param p2, "fallbackSelection"    # Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;

    .line 737
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->lastPlaylistErrorUrl:Landroid/net/Uri;

    .line 738
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 739
    return v0

    .line 743
    :cond_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    invoke-interface {v1}, Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;->isActive()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 744
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->contentSteeringTracker:Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;

    goto :goto_0

    .line 745
    :cond_1
    const/4 v1, 0x0

    :goto_0
    nop

    .line 746
    .local v1, "contentSteeringTracker":Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;
    iget-wide v2, p2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;->exclusionDurationMs:J

    .line 747
    .local v2, "exclusionDurationMs":J
    iget v4, p2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;->type:I

    packed-switch v4, :pswitch_data_0

    .line 776
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid fallback selection type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p2, Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$FallbackSelection;->type:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 756
    :pswitch_0
    const/4 v4, -0x1

    .line 757
    .local v4, "trackGroupIndex":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    iget-object v6, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    array-length v6, v6

    if-ge v5, v6, :cond_3

    .line 758
    iget-object v6, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->redundantGroups:[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    aget-object v6, v6, v5

    iget-object v7, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v7, p1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroup(Landroid/net/Uri;)Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 759
    move v4, v5

    .line 760
    goto :goto_2

    .line 757
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 763
    .end local v5    # "i":I
    :cond_3
    :goto_2
    const/4 v5, -0x1

    if-ne v4, v5, :cond_4

    .line 764
    return v0

    .line 766
    :cond_4
    iget-object v6, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v6, v4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->indexOf(I)I

    move-result v6

    .line 767
    .local v6, "trackSelectionIndex":I
    if-ne v6, v5, :cond_5

    .line 768
    return v0

    .line 772
    :cond_5
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v5, v6, v2, v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->excludeTrack(IJ)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 773
    invoke-interface {v5, p1, v2, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->excludeMediaPlaylist(Landroid/net/Uri;J)Z

    move-result v5

    if-eqz v5, :cond_6

    const/4 v0, 0x1

    goto :goto_3

    :cond_6
    nop

    .line 772
    :goto_3
    return v0

    .line 749
    .end local v4    # "trackGroupIndex":I
    .end local v6    # "trackSelectionIndex":I
    :pswitch_1
    if-eqz v1, :cond_7

    .line 750
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->clearTrackExclusions()V

    .line 751
    invoke-interface {v1, v2, v3}, Landroidx/media3/exoplayer/upstream/contentsteering/ContentSteeringTracker;->excludeCurrentPathway(J)Z

    move-result v0

    return v0

    .line 754
    :cond_7
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, p1, v2, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->excludeMediaPlaylist(Landroid/net/Uri;J)Z

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public reset()V
    .locals 1

    .line 278
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->deactivatePlaylistForSelectedTrack()V

    .line 279
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    .line 280
    return-void
.end method

.method public setIsPrimaryTimestampSource(Z)V
    .locals 0
    .param p1, "isPrimaryTimestampSource"    # Z

    .line 289
    iput-boolean p1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->isPrimaryTimestampSource:Z

    .line 290
    return-void
.end method

.method public setTrackSelection(Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;)V
    .locals 0
    .param p1, "trackSelection"    # Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 267
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsChunkSource;->deactivatePlaylistForSelectedTrack()V

    .line 268
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 269
    return-void
.end method

.method public shouldCancelLoad(JLandroidx/media3/exoplayer/source/chunk/Chunk;Ljava/util/List;)Z
    .locals 1
    .param p1, "playbackPositionUs"    # J
    .param p3, "loadingChunk"    # Landroidx/media3/exoplayer/source/chunk/Chunk;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroidx/media3/exoplayer/source/chunk/Chunk;",
            "Ljava/util/List<",
            "+",
            "Landroidx/media3/exoplayer/source/chunk/MediaChunk;",
            ">;)Z"
        }
    .end annotation

    .line 903
    .local p4, "queue":Ljava/util/List;, "Ljava/util/List<+Landroidx/media3/exoplayer/source/chunk/MediaChunk;>;"
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->fatalError:Ljava/io/IOException;

    if-eqz v0, :cond_0

    .line 904
    const/4 v0, 0x0

    return v0

    .line 906
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsChunkSource;->trackSelection:Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    invoke-interface {v0, p1, p2, p3, p4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->shouldCancelChunkLoad(JLandroidx/media3/exoplayer/source/chunk/Chunk;Ljava/util/List;)Z

    move-result v0

    return v0
.end method
