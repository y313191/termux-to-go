.class final Landroidx/media3/exoplayer/hls/HlsMediaChunk;
.super Landroidx/media3/exoplayer/source/chunk/MediaChunk;
.source "HlsMediaChunk.java"


# static fields
.field public static final PRIV_TIMESTAMP_FRAME_OWNER:Ljava/lang/String; = "com.apple.streaming.transportStreamTimestamp"

.field private static final uidSource:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field public final discontinuitySequenceNumber:I

.field private final drmInitData:Landroidx/media3/common/DrmInitData;

.field private extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

.field private final extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

.field private extractorInvalidated:Z

.field private final hasGapTag:Z

.field private final id3Decoder:Landroidx/media3/extractor/metadata/id3/Id3Decoder;

.field private initDataLoadRequired:Z

.field private final initDataSource:Landroidx/media3/datasource/DataSource;

.field private final initDataSpec:Landroidx/media3/datasource/DataSpec;

.field private final initSegmentEncrypted:Z

.field public final isIndependent:Z

.field private final isPrimaryTimestampSource:Z

.field private volatile loadCanceled:Z

.field private loadCompleted:Z

.field private final mediaSegmentEncrypted:Z

.field private final muxedCaptionFormats:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/Format;",
            ">;"
        }
    .end annotation
.end field

.field private nextLoadPosition:I

.field private output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

.field public final partIndex:I

.field private final playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

.field public final playlistUrl:Landroid/net/Uri;

.field private final previousExtractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

.field private publishedDurationUs:J

.field private sampleQueueFirstSampleIndices:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

.field private shouldSpliceIn:Z

.field private final timestampAdjuster:Landroidx/media3/common/util/TimestampAdjuster;

.field private final timestampAdjusterInitializationTimeoutMs:J

.field public final uid:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 265
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->uidSource:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;Landroidx/media3/common/Format;ZLandroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZIZZLandroidx/media3/common/util/TimestampAdjuster;JLandroidx/media3/common/DrmInitData;Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;Landroidx/media3/extractor/metadata/id3/Id3Decoder;Landroidx/media3/common/util/ParsableByteArray;ZZLandroidx/media3/exoplayer/analytics/PlayerId;Ljava/lang/String;)V
    .locals 16
    .param p1, "extractorFactory"    # Landroidx/media3/exoplayer/hls/HlsExtractorFactory;
    .param p2, "mediaDataSource"    # Landroidx/media3/datasource/DataSource;
    .param p3, "dataSpec"    # Landroidx/media3/datasource/DataSpec;
    .param p4, "format"    # Landroidx/media3/common/Format;
    .param p5, "mediaSegmentEncrypted"    # Z
    .param p6, "initDataSource"    # Landroidx/media3/datasource/DataSource;
    .param p7, "initDataSpec"    # Landroidx/media3/datasource/DataSpec;
    .param p8, "initSegmentEncrypted"    # Z
    .param p9, "playlistUrl"    # Landroid/net/Uri;
    .param p11, "trackSelectionReason"    # I
    .param p12, "trackSelectionData"    # Ljava/lang/Object;
    .param p13, "startTimeUs"    # J
    .param p15, "endTimeUs"    # J
    .param p17, "chunkMediaSequence"    # J
    .param p19, "partIndex"    # I
    .param p20, "isPublished"    # Z
    .param p21, "discontinuitySequenceNumber"    # I
    .param p22, "hasGapTag"    # Z
    .param p23, "isPrimaryTimestampSource"    # Z
    .param p24, "timestampAdjuster"    # Landroidx/media3/common/util/TimestampAdjuster;
    .param p25, "timestampAdjusterInitializationTimeoutMs"    # J
    .param p27, "drmInitData"    # Landroidx/media3/common/DrmInitData;
    .param p28, "previousExtractor"    # Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;
    .param p29, "id3Decoder"    # Landroidx/media3/extractor/metadata/id3/Id3Decoder;
    .param p30, "scratchId3Data"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p31, "shouldSpliceIn"    # Z
    .param p32, "isIndependent"    # Z
    .param p33, "playerId"    # Landroidx/media3/exoplayer/analytics/PlayerId;
    .param p34, "steeredPathwayId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsExtractorFactory;",
            "Landroidx/media3/datasource/DataSource;",
            "Landroidx/media3/datasource/DataSpec;",
            "Landroidx/media3/common/Format;",
            "Z",
            "Landroidx/media3/datasource/DataSource;",
            "Landroidx/media3/datasource/DataSpec;",
            "Z",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Landroidx/media3/common/Format;",
            ">;I",
            "Ljava/lang/Object;",
            "JJJIZIZZ",
            "Landroidx/media3/common/util/TimestampAdjuster;",
            "J",
            "Landroidx/media3/common/DrmInitData;",
            "Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;",
            "Landroidx/media3/extractor/metadata/id3/Id3Decoder;",
            "Landroidx/media3/common/util/ParsableByteArray;",
            "ZZ",
            "Landroidx/media3/exoplayer/analytics/PlayerId;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 343
    .local p10, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    move-object/from16 v13, p0

    move-object/from16 v14, p7

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p11

    move-object/from16 v5, p12

    move-wide/from16 v6, p13

    move-wide/from16 v8, p15

    move-wide/from16 v10, p17

    move-object/from16 v12, p34

    invoke-direct/range {v0 .. v12}, Landroidx/media3/exoplayer/source/chunk/MediaChunk;-><init>(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;Landroidx/media3/common/Format;ILjava/lang/Object;JJJLjava/lang/String;)V

    .line 353
    move/from16 v0, p5

    iput-boolean v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->mediaSegmentEncrypted:Z

    .line 354
    move/from16 v1, p19

    iput v1, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->partIndex:I

    .line 355
    if-eqz p20, :cond_0

    sub-long v2, p15, p13

    goto :goto_0

    :cond_0
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    :goto_0
    iput-wide v2, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->publishedDurationUs:J

    .line 356
    move/from16 v2, p21

    iput v2, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->discontinuitySequenceNumber:I

    .line 357
    iput-object v14, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSpec:Landroidx/media3/datasource/DataSpec;

    .line 358
    move-object/from16 v3, p6

    iput-object v3, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSource:Landroidx/media3/datasource/DataSource;

    .line 359
    if-eqz v14, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    iput-boolean v4, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataLoadRequired:Z

    .line 360
    move/from16 v4, p8

    iput-boolean v4, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initSegmentEncrypted:Z

    .line 361
    move-object/from16 v5, p9

    iput-object v5, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    .line 362
    move/from16 v6, p23

    iput-boolean v6, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->isPrimaryTimestampSource:Z

    .line 363
    move-object/from16 v7, p24

    iput-object v7, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->timestampAdjuster:Landroidx/media3/common/util/TimestampAdjuster;

    .line 364
    move-wide/from16 v8, p25

    iput-wide v8, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->timestampAdjusterInitializationTimeoutMs:J

    .line 365
    move/from16 v10, p22

    iput-boolean v10, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->hasGapTag:Z

    .line 366
    move-object/from16 v11, p1

    iput-object v11, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    .line 367
    move-object/from16 v12, p10

    iput-object v12, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->muxedCaptionFormats:Ljava/util/List;

    .line 368
    move-object/from16 v15, p27

    iput-object v15, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->drmInitData:Landroidx/media3/common/DrmInitData;

    .line 369
    move-object/from16 v0, p28

    iput-object v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->previousExtractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    .line 370
    move-object/from16 v0, p29

    iput-object v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->id3Decoder:Landroidx/media3/extractor/metadata/id3/Id3Decoder;

    .line 371
    move-object/from16 v0, p30

    iput-object v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    .line 372
    move/from16 v0, p31

    iput-boolean v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->shouldSpliceIn:Z

    .line 373
    move/from16 v0, p32

    iput-boolean v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->isIndependent:Z

    .line 374
    move-object/from16 v0, p33

    iput-object v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

    .line 375
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->sampleQueueFirstSampleIndices:Lcom/google/common/collect/ImmutableList;

    .line 376
    sget-object v0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->uidSource:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iput v0, v13, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->uid:I

    .line 377
    return-void
.end method

.method private static buildDataSource(Landroidx/media3/datasource/DataSource;[B[B)Landroidx/media3/datasource/DataSource;
    .locals 1
    .param p0, "dataSource"    # Landroidx/media3/datasource/DataSource;
    .param p1, "fullSegmentEncryptionKey"    # [B
    .param p2, "encryptionIv"    # [B

    .line 697
    if-eqz p1, :cond_0

    .line 698
    invoke-static {p2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    new-instance v0, Landroidx/media3/exoplayer/hls/Aes128DataSource;

    invoke-direct {v0, p0, p1, p2}, Landroidx/media3/exoplayer/hls/Aes128DataSource;-><init>(Landroidx/media3/datasource/DataSource;[B[B)V

    return-object v0

    .line 701
    :cond_0
    return-object p0
.end method

.method public static createInstance(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;Landroidx/media3/datasource/DataSource;Landroidx/media3/common/Format;JLandroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;Landroid/net/Uri;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;ZLandroidx/media3/exoplayer/hls/TimestampAdjusterProvider;JLandroidx/media3/exoplayer/hls/HlsMediaChunk;[B[BZZLandroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/exoplayer/upstream/CmcdData$Factory;)Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .locals 56
    .param p0, "extractorFactory"    # Landroidx/media3/exoplayer/hls/HlsExtractorFactory;
    .param p1, "dataSource"    # Landroidx/media3/datasource/DataSource;
    .param p2, "format"    # Landroidx/media3/common/Format;
    .param p3, "startOfPlaylistInPeriodUs"    # J
    .param p5, "mediaPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;
    .param p6, "segmentBaseHolder"    # Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    .param p7, "playlistUrl"    # Landroid/net/Uri;
    .param p8, "steeredPathwayId"    # Ljava/lang/String;
    .param p10, "trackSelectionReason"    # I
    .param p11, "trackSelectionData"    # Ljava/lang/Object;
    .param p12, "isPrimaryTimestampSource"    # Z
    .param p13, "timestampAdjusterProvider"    # Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;
    .param p14, "timestampAdjusterInitializationTimeoutMs"    # J
    .param p16, "previousChunk"    # Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .param p17, "mediaSegmentKey"    # [B
    .param p18, "initSegmentKey"    # [B
    .param p19, "shouldSpliceIn"    # Z
    .param p20, "isIndependent"    # Z
    .param p21, "playerId"    # Landroidx/media3/exoplayer/analytics/PlayerId;
    .param p22, "cmcdDataFactory"    # Landroidx/media3/exoplayer/upstream/CmcdData$Factory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsExtractorFactory;",
            "Landroidx/media3/datasource/DataSource;",
            "Landroidx/media3/common/Format;",
            "J",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;",
            "Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroidx/media3/common/Format;",
            ">;I",
            "Ljava/lang/Object;",
            "Z",
            "Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;",
            "J",
            "Landroidx/media3/exoplayer/hls/HlsMediaChunk;",
            "[B[BZZ",
            "Landroidx/media3/exoplayer/analytics/PlayerId;",
            "Landroidx/media3/exoplayer/upstream/CmcdData$Factory;",
            ")",
            "Landroidx/media3/exoplayer/hls/HlsMediaChunk;"
        }
    .end annotation

    .line 112
    .local p9, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    move-object/from16 v0, p1

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    move-object/from16 v3, p16

    move-object/from16 v4, p17

    move-object/from16 v5, p18

    move-object/from16 v6, p22

    iget-object v7, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    .line 113
    .local v7, "mediaSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;
    new-instance v8, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v8}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    iget-object v9, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v10, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->url:Ljava/lang/String;

    .line 115
    invoke-static {v9, v10}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v8

    iget-wide v9, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->byteRangeOffset:J

    .line 116
    invoke-virtual {v8, v9, v10}, Landroidx/media3/datasource/DataSpec$Builder;->setPosition(J)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v8

    iget-wide v9, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->byteRangeLength:J

    .line 117
    invoke-virtual {v8, v9, v10}, Landroidx/media3/datasource/DataSpec$Builder;->setLength(J)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v8

    .line 118
    iget-boolean v9, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->isPreload:Z

    if-eqz v9, :cond_0

    const/16 v9, 0x8

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    :goto_0
    invoke-virtual {v8, v9}, Landroidx/media3/datasource/DataSpec$Builder;->setFlags(I)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v8

    .line 119
    invoke-virtual {v8}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v8

    .line 120
    .local v8, "dataSpec":Landroidx/media3/datasource/DataSpec;
    if-eqz v6, :cond_1

    .line 121
    invoke-virtual/range {p22 .. p22}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->createCmcdData()Landroidx/media3/exoplayer/upstream/CmcdData;

    move-result-object v9

    .line 122
    .local v9, "cmcdData":Landroidx/media3/exoplayer/upstream/CmcdData;
    invoke-virtual {v9, v8}, Landroidx/media3/exoplayer/upstream/CmcdData;->addToDataSpec(Landroidx/media3/datasource/DataSpec;)Landroidx/media3/datasource/DataSpec;

    move-result-object v8

    .line 125
    .end local v9    # "cmcdData":Landroidx/media3/exoplayer/upstream/CmcdData;
    :cond_1
    if-eqz v4, :cond_2

    const/4 v11, 0x1

    goto :goto_1

    :cond_2
    const/4 v11, 0x0

    :goto_1
    move/from16 v46, v11

    .line 128
    .local v46, "mediaSegmentEncrypted":Z
    if-eqz v46, :cond_3

    .line 129
    iget-object v12, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->encryptionIV:Ljava/lang/String;

    invoke-static {v12}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->getEncryptionIvArray(Ljava/lang/String;)[B

    move-result-object v12

    goto :goto_2

    .line 130
    :cond_3
    const/4 v12, 0x0

    :goto_2
    move-object v15, v12

    .line 131
    .local v15, "mediaSegmentIv":[B
    invoke-static {v0, v4, v15}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->buildDataSource(Landroidx/media3/datasource/DataSource;[B[B)Landroidx/media3/datasource/DataSource;

    move-result-object v47

    .line 134
    .local v47, "mediaDataSource":Landroidx/media3/datasource/DataSource;
    iget-object v14, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->initializationSegment:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;

    .line 135
    .local v14, "initSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    const/4 v12, 0x0

    .line 136
    .local v12, "initDataSpec":Landroidx/media3/datasource/DataSpec;
    const/4 v13, 0x0

    .line 137
    .local v13, "initSegmentEncrypted":Z
    const/16 v16, 0x0

    .line 138
    .local v16, "initDataSource":Landroidx/media3/datasource/DataSource;
    if-eqz v14, :cond_7

    .line 139
    if-eqz v5, :cond_4

    const/16 v17, 0x1

    goto :goto_3

    :cond_4
    const/16 v17, 0x0

    :goto_3
    move/from16 v13, v17

    .line 142
    if-eqz v13, :cond_5

    .line 143
    iget-object v10, v14, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->encryptionIV:Ljava/lang/String;

    invoke-static {v10}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->getEncryptionIvArray(Ljava/lang/String;)[B

    move-result-object v10

    goto :goto_4

    .line 144
    :cond_5
    const/4 v10, 0x0

    :goto_4
    nop

    .line 145
    .local v10, "initSegmentIv":[B
    iget-object v11, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->baseUri:Ljava/lang/String;

    iget-object v9, v14, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->url:Ljava/lang/String;

    invoke-static {v11, v9}, Landroidx/media3/common/util/UriUtil;->resolveToUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    .line 146
    .local v9, "initSegmentUri":Landroid/net/Uri;
    new-instance v11, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v11}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    .line 148
    invoke-virtual {v11, v9}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v11

    move-object/from16 v20, v12

    move/from16 v21, v13

    .end local v12    # "initDataSpec":Landroidx/media3/datasource/DataSpec;
    .end local v13    # "initSegmentEncrypted":Z
    .local v20, "initDataSpec":Landroidx/media3/datasource/DataSpec;
    .local v21, "initSegmentEncrypted":Z
    iget-wide v12, v14, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->byteRangeOffset:J

    .line 149
    invoke-virtual {v11, v12, v13}, Landroidx/media3/datasource/DataSpec$Builder;->setPosition(J)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v11

    iget-wide v12, v14, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;->byteRangeLength:J

    .line 150
    invoke-virtual {v11, v12, v13}, Landroidx/media3/datasource/DataSpec$Builder;->setLength(J)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v11

    .line 151
    invoke-virtual {v11}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v11

    .line 152
    .end local v20    # "initDataSpec":Landroidx/media3/datasource/DataSpec;
    .local v11, "initDataSpec":Landroidx/media3/datasource/DataSpec;
    if-eqz v6, :cond_6

    .line 153
    nop

    .line 154
    const-string v12, "i"

    invoke-virtual {v6, v12}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->setObjectType(Ljava/lang/String;)Landroidx/media3/exoplayer/upstream/CmcdData$Factory;

    move-result-object v12

    invoke-virtual {v12}, Landroidx/media3/exoplayer/upstream/CmcdData$Factory;->createCmcdData()Landroidx/media3/exoplayer/upstream/CmcdData;

    move-result-object v12

    .line 155
    .local v12, "cmcdData":Landroidx/media3/exoplayer/upstream/CmcdData;
    invoke-virtual {v12, v11}, Landroidx/media3/exoplayer/upstream/CmcdData;->addToDataSpec(Landroidx/media3/datasource/DataSpec;)Landroidx/media3/datasource/DataSpec;

    move-result-object v11

    move-object v12, v11

    goto :goto_5

    .line 152
    .end local v12    # "cmcdData":Landroidx/media3/exoplayer/upstream/CmcdData;
    :cond_6
    move-object v12, v11

    .line 158
    .end local v11    # "initDataSpec":Landroidx/media3/datasource/DataSpec;
    .local v12, "initDataSpec":Landroidx/media3/datasource/DataSpec;
    :goto_5
    invoke-static {v0, v5, v10}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->buildDataSource(Landroidx/media3/datasource/DataSource;[B[B)Landroidx/media3/datasource/DataSource;

    move-result-object v16

    move-object v9, v12

    move-object/from16 v48, v16

    move/from16 v10, v21

    goto :goto_6

    .line 138
    .end local v9    # "initSegmentUri":Landroid/net/Uri;
    .end local v10    # "initSegmentIv":[B
    .end local v21    # "initSegmentEncrypted":Z
    .restart local v13    # "initSegmentEncrypted":Z
    :cond_7
    move-object/from16 v20, v12

    .end local v12    # "initDataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local v20    # "initDataSpec":Landroidx/media3/datasource/DataSpec;
    move v10, v13

    move-object/from16 v48, v16

    move-object/from16 v9, v20

    .line 161
    .end local v13    # "initSegmentEncrypted":Z
    .end local v16    # "initDataSource":Landroidx/media3/datasource/DataSource;
    .end local v20    # "initDataSpec":Landroidx/media3/datasource/DataSpec;
    .local v9, "initDataSpec":Landroidx/media3/datasource/DataSpec;
    .local v10, "initSegmentEncrypted":Z
    .local v48, "initDataSource":Landroidx/media3/datasource/DataSource;
    :goto_6
    iget-wide v11, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->relativeStartTimeUs:J

    add-long v49, p3, v11

    .line 162
    .local v49, "segmentStartTimeInPeriodUs":J
    iget-wide v11, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->durationUs:J

    add-long v51, v49, v11

    .line 163
    .local v51, "segmentEndTimeInPeriodUs":J
    iget v11, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;->discontinuitySequence:I

    iget v12, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->relativeDiscontinuitySequence:I

    add-int v13, v11, v12

    .line 166
    .local v13, "discontinuitySequenceNumber":I
    const/4 v11, 0x0

    .line 170
    .local v11, "previousExtractor":Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;
    if-eqz v3, :cond_d

    .line 171
    iget-object v12, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSpec:Landroidx/media3/datasource/DataSpec;

    if-eq v9, v12, :cond_9

    if-eqz v9, :cond_8

    iget-object v12, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSpec:Landroidx/media3/datasource/DataSpec;

    if-eqz v12, :cond_8

    iget-object v12, v9, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    iget-object v0, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSpec:Landroidx/media3/datasource/DataSpec;

    iget-object v0, v0, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    .line 175
    invoke-virtual {v12, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-wide v0, v9, Landroidx/media3/datasource/DataSpec;->position:J

    iget-object v12, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSpec:Landroidx/media3/datasource/DataSpec;

    iget-wide v4, v12, Landroidx/media3/datasource/DataSpec;->position:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_8

    goto :goto_7

    :cond_8
    const/4 v0, 0x0

    goto :goto_8

    :cond_9
    :goto_7
    const/4 v0, 0x1

    .line 177
    .local v0, "isSameInitData":Z
    :goto_8
    iget-object v1, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    .line 178
    move-object/from16 v4, p7

    invoke-virtual {v4, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-boolean v1, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCompleted:Z

    if-eqz v1, :cond_a

    const/16 v17, 0x1

    goto :goto_9

    :cond_a
    const/16 v17, 0x0

    :goto_9
    move/from16 v1, v17

    .line 179
    .local v1, "isFollowingChunk":Z
    iget-object v5, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->id3Decoder:Landroidx/media3/extractor/metadata/id3/Id3Decoder;

    .line 180
    .local v5, "id3Decoder":Landroidx/media3/extractor/metadata/id3/Id3Decoder;
    iget-object v12, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    .line 185
    .local v12, "scratchId3Data":Landroidx/media3/common/util/ParsableByteArray;
    if-eqz v0, :cond_b

    if-eqz v1, :cond_b

    move/from16 v16, v0

    .end local v0    # "isSameInitData":Z
    .local v16, "isSameInitData":Z
    iget-boolean v0, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractorInvalidated:Z

    if-nez v0, :cond_c

    iget v0, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->discontinuitySequenceNumber:I

    if-ne v0, v13, :cond_c

    .line 186
    iget-object v0, v3, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    goto :goto_a

    .line 185
    .end local v16    # "isSameInitData":Z
    .restart local v0    # "isSameInitData":Z
    :cond_b
    move/from16 v16, v0

    .line 187
    .end local v0    # "isSameInitData":Z
    .restart local v16    # "isSameInitData":Z
    :cond_c
    const/4 v0, 0x0

    :goto_a
    move-object v11, v0

    .line 188
    .end local v1    # "isFollowingChunk":Z
    .end local v16    # "isSameInitData":Z
    move-object v1, v12

    goto :goto_b

    .line 189
    .end local v5    # "id3Decoder":Landroidx/media3/extractor/metadata/id3/Id3Decoder;
    .end local v12    # "scratchId3Data":Landroidx/media3/common/util/ParsableByteArray;
    :cond_d
    move-object/from16 v4, p7

    new-instance v0, Landroidx/media3/extractor/metadata/id3/Id3Decoder;

    invoke-direct {v0}, Landroidx/media3/extractor/metadata/id3/Id3Decoder;-><init>()V

    move-object v5, v0

    .line 190
    .restart local v5    # "id3Decoder":Landroidx/media3/extractor/metadata/id3/Id3Decoder;
    new-instance v0, Landroidx/media3/common/util/ParsableByteArray;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;-><init>(I)V

    move-object v12, v0

    move-object v0, v11

    move-object v1, v12

    .line 192
    .end local v11    # "previousExtractor":Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;
    .local v0, "previousExtractor":Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;
    .local v1, "scratchId3Data":Landroidx/media3/common/util/ParsableByteArray;
    :goto_b
    new-instance v53, Landroidx/media3/exoplayer/hls/HlsMediaChunk;

    iget-wide v11, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->mediaSequence:J

    iget v3, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->partIndex:I

    iget-boolean v4, v2, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->isPreload:Z

    const/16 v16, 0x1

    xor-int/lit8 v31, v4, 0x1

    iget-boolean v4, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->hasGapTag:Z

    move/from16 v33, v4

    .line 213
    move-object/from16 v4, p13

    invoke-virtual {v4, v13}, Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;->getAdjuster(I)Landroidx/media3/common/util/TimestampAdjuster;

    move-result-object v35

    iget-object v2, v7, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->drmInitData:Landroidx/media3/common/DrmInitData;

    move-object/from16 v38, v2

    move-wide/from16 v28, v11

    move-object/from16 v11, v53

    move-object/from16 v12, p0

    move v2, v13

    .end local v13    # "discontinuitySequenceNumber":I
    .local v2, "discontinuitySequenceNumber":I
    move-object/from16 v13, v47

    move-object/from16 v54, v14

    .end local v14    # "initSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    .local v54, "initSegment":Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$Segment;
    move-object v14, v8

    move-object/from16 v55, v15

    .end local v15    # "mediaSegmentIv":[B
    .local v55, "mediaSegmentIv":[B
    move-object/from16 v15, p2

    move/from16 v16, v46

    move-object/from16 v17, v48

    move-object/from16 v18, v9

    move/from16 v19, v10

    move-object/from16 v20, p7

    move-object/from16 v21, p9

    move/from16 v22, p10

    move-object/from16 v23, p11

    move-wide/from16 v24, v49

    move-wide/from16 v26, v51

    move/from16 v30, v3

    move/from16 v32, v2

    move/from16 v34, p12

    move-wide/from16 v36, p14

    move-object/from16 v39, v0

    move-object/from16 v40, v5

    move-object/from16 v41, v1

    move/from16 v42, p19

    move/from16 v43, p20

    move-object/from16 v44, p21

    move-object/from16 v45, p8

    invoke-direct/range {v11 .. v45}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;-><init>(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;Landroidx/media3/common/Format;ZLandroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZIZZLandroidx/media3/common/util/TimestampAdjuster;JLandroidx/media3/common/DrmInitData;Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;Landroidx/media3/extractor/metadata/id3/Id3Decoder;Landroidx/media3/common/util/ParsableByteArray;ZZLandroidx/media3/exoplayer/analytics/PlayerId;Ljava/lang/String;)V

    .line 192
    return-object v53
.end method

.method private feedDataToExtractor(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;ZZ)V
    .locals 10
    .param p1, "dataSource"    # Landroidx/media3/datasource/DataSource;
    .param p2, "dataSpec"    # Landroidx/media3/datasource/DataSpec;
    .param p3, "dataIsEncrypted"    # Z
    .param p4, "initializeTimestampAdjuster"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 528
    if-eqz p3, :cond_1

    .line 529
    move-object v0, p2

    .line 530
    .local v0, "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    iget v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->nextLoadPosition:I

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .local v1, "skipLoadedBytes":Z
    :goto_0
    goto :goto_1

    .line 532
    .end local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    .end local v1    # "skipLoadedBytes":Z
    :cond_1
    iget v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->nextLoadPosition:I

    int-to-long v0, v0

    invoke-virtual {p2, v0, v1}, Landroidx/media3/datasource/DataSpec;->subrange(J)Landroidx/media3/datasource/DataSpec;

    move-result-object v0

    .line 533
    .restart local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    const/4 v1, 0x0

    .line 536
    .restart local v1    # "skipLoadedBytes":Z
    :goto_1
    nop

    .line 537
    :try_start_0
    invoke-direct {p0, p1, v0, p4}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->prepareExtraction(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;Z)Landroidx/media3/extractor/DefaultExtractorInput;

    move-result-object v2

    .line 538
    .local v2, "input":Landroidx/media3/extractor/ExtractorInput;
    if-eqz v1, :cond_2

    .line 539
    iget v3, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->nextLoadPosition:I

    invoke-interface {v2, v3}, Landroidx/media3/extractor/ExtractorInput;->skipFully(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 542
    :cond_2
    :goto_2
    :try_start_1
    iget-boolean v3, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCanceled:Z

    if-nez v3, :cond_3

    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    invoke-interface {v3, v2}, Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;->read(Landroidx/media3/extractor/ExtractorInput;)Z

    move-result v3
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_3

    goto :goto_2

    .line 557
    :cond_3
    :try_start_2
    invoke-interface {v2}, Landroidx/media3/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    iget-wide v5, p2, Landroidx/media3/datasource/DataSpec;->position:J

    :goto_3
    sub-long/2addr v3, v5

    long-to-int v3, v3

    iput v3, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->nextLoadPosition:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 558
    goto :goto_4

    .line 557
    :catchall_0
    move-exception v3

    goto :goto_5

    .line 543
    :catch_0
    move-exception v3

    .line 544
    .local v3, "e":Ljava/io/EOFException;
    :try_start_3
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->trackFormat:Landroidx/media3/common/Format;

    iget v4, v4, Landroidx/media3/common/Format;->roleFlags:I

    and-int/lit16 v4, v4, 0x4000

    if-eqz v4, :cond_4

    .line 547
    iget-object v4, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    invoke-interface {v4}, Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;->onTruncatedSegmentParsed()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 557
    .end local v3    # "e":Ljava/io/EOFException;
    :try_start_4
    invoke-interface {v2}, Landroidx/media3/extractor/ExtractorInput;->getPosition()J

    move-result-wide v3

    iget-wide v5, p2, Landroidx/media3/datasource/DataSpec;->position:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    .line 560
    .end local v2    # "input":Landroidx/media3/extractor/ExtractorInput;
    :goto_4
    invoke-static {p1}, Landroidx/media3/datasource/DataSourceUtil;->closeQuietly(Landroidx/media3/datasource/DataSource;)V

    .line 561
    nop

    .line 562
    return-void

    .line 548
    .restart local v2    # "input":Landroidx/media3/extractor/ExtractorInput;
    .restart local v3    # "e":Ljava/io/EOFException;
    :cond_4
    :try_start_5
    iget-wide v4, p2, Landroidx/media3/datasource/DataSpec;->length:J

    const-wide/16 v6, -0x1

    cmp-long v4, v4, v6

    if-eqz v4, :cond_5

    .line 549
    invoke-interface {v2}, Landroidx/media3/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iget-wide v6, p2, Landroidx/media3/datasource/DataSpec;->position:J

    iget-wide v8, p2, Landroidx/media3/datasource/DataSpec;->length:J

    add-long/2addr v6, v8

    cmp-long v4, v4, v6

    if-ltz v4, :cond_5

    .line 552
    const/4 v4, 0x0

    invoke-static {v4, v3}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v4

    .end local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    .end local v1    # "skipLoadedBytes":Z
    .end local v2    # "input":Landroidx/media3/extractor/ExtractorInput;
    .end local p1    # "dataSource":Landroidx/media3/datasource/DataSource;
    .end local p2    # "dataSpec":Landroidx/media3/datasource/DataSpec;
    .end local p3    # "dataIsEncrypted":Z
    .end local p4    # "initializeTimestampAdjuster":Z
    throw v4

    .line 554
    .restart local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local v1    # "skipLoadedBytes":Z
    .restart local v2    # "input":Landroidx/media3/extractor/ExtractorInput;
    .restart local p1    # "dataSource":Landroidx/media3/datasource/DataSource;
    .restart local p2    # "dataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local p3    # "dataIsEncrypted":Z
    .restart local p4    # "initializeTimestampAdjuster":Z
    :cond_5
    nop

    .end local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    .end local v1    # "skipLoadedBytes":Z
    .end local v2    # "input":Landroidx/media3/extractor/ExtractorInput;
    .end local p1    # "dataSource":Landroidx/media3/datasource/DataSource;
    .end local p2    # "dataSpec":Landroidx/media3/datasource/DataSpec;
    .end local p3    # "dataIsEncrypted":Z
    .end local p4    # "initializeTimestampAdjuster":Z
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 557
    .end local v3    # "e":Ljava/io/EOFException;
    .restart local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local v1    # "skipLoadedBytes":Z
    .restart local v2    # "input":Landroidx/media3/extractor/ExtractorInput;
    .restart local p1    # "dataSource":Landroidx/media3/datasource/DataSource;
    .restart local p2    # "dataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local p3    # "dataIsEncrypted":Z
    .restart local p4    # "initializeTimestampAdjuster":Z
    :goto_5
    :try_start_6
    invoke-interface {v2}, Landroidx/media3/extractor/ExtractorInput;->getPosition()J

    move-result-wide v4

    iget-wide v6, p2, Landroidx/media3/datasource/DataSpec;->position:J

    sub-long/2addr v4, v6

    long-to-int v4, v4

    iput v4, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->nextLoadPosition:I

    .line 558
    nop

    .end local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    .end local v1    # "skipLoadedBytes":Z
    .end local p1    # "dataSource":Landroidx/media3/datasource/DataSource;
    .end local p2    # "dataSpec":Landroidx/media3/datasource/DataSpec;
    .end local p3    # "dataIsEncrypted":Z
    .end local p4    # "initializeTimestampAdjuster":Z
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 560
    .end local v2    # "input":Landroidx/media3/extractor/ExtractorInput;
    .restart local v0    # "loadDataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local v1    # "skipLoadedBytes":Z
    .restart local p1    # "dataSource":Landroidx/media3/datasource/DataSource;
    .restart local p2    # "dataSpec":Landroidx/media3/datasource/DataSpec;
    .restart local p3    # "dataIsEncrypted":Z
    .restart local p4    # "initializeTimestampAdjuster":Z
    :catchall_1
    move-exception v2

    invoke-static {p1}, Landroidx/media3/datasource/DataSourceUtil;->closeQuietly(Landroidx/media3/datasource/DataSource;)V

    .line 561
    throw v2
.end method

.method private static getEncryptionIvArray(Ljava/lang/String;)[B
    .locals 6
    .param p0, "ivString"    # Ljava/lang/String;

    .line 669
    invoke-static {p0}, Lcom/google/common/base/Ascii;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 670
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .local v0, "trimmedIv":Ljava/lang/String;
    goto :goto_0

    .line 672
    .end local v0    # "trimmedIv":Ljava/lang/String;
    :cond_0
    move-object v0, p0

    .line 675
    .restart local v0    # "trimmedIv":Ljava/lang/String;
    :goto_0
    new-instance v1, Ljava/math/BigInteger;

    const/16 v2, 0x10

    invoke-direct {v1, v0, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v1

    .line 676
    .local v1, "ivData":[B
    new-array v3, v2, [B

    .line 677
    .local v3, "ivDataWithPadding":[B
    array-length v4, v1

    if-le v4, v2, :cond_1

    array-length v4, v1

    sub-int/2addr v4, v2

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    move v2, v4

    .line 678
    .local v2, "offset":I
    array-length v4, v3

    array-length v5, v1

    sub-int/2addr v4, v5

    add-int/2addr v4, v2

    array-length v5, v1

    sub-int/2addr v5, v2

    invoke-static {v1, v2, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 684
    return-object v3
.end method

.method static synthetic lambda$peekId3PrivTimestamp$0(Landroidx/media3/extractor/metadata/id3/PrivFrame;)Z
    .locals 2
    .param p0, "frame"    # Landroidx/media3/extractor/metadata/id3/PrivFrame;

    .line 653
    iget-object v0, p0, Landroidx/media3/extractor/metadata/id3/PrivFrame;->owner:Ljava/lang/String;

    const-string v1, "com.apple.streaming.transportStreamTimestamp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private loadMedia()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 506
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->dataSource:Landroidx/media3/datasource/StatsDataSource;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->dataSpec:Landroidx/media3/datasource/DataSpec;

    iget-boolean v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->mediaSegmentEncrypted:Z

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->feedDataToExtractor(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;ZZ)V

    .line 508
    return-void
.end method

.method private maybeLoadInitData()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 489
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataLoadRequired:Z

    if-nez v0, :cond_0

    .line 490
    return-void

    .line 493
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSource:Landroidx/media3/datasource/DataSource;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSpec:Landroidx/media3/datasource/DataSpec;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSource:Landroidx/media3/datasource/DataSource;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataSpec:Landroidx/media3/datasource/DataSpec;

    iget-boolean v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initSegmentEncrypted:Z

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->feedDataToExtractor(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;ZZ)V

    .line 500
    iput v3, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->nextLoadPosition:I

    .line 501
    iput-boolean v3, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataLoadRequired:Z

    .line 502
    return-void
.end method

.method private peekId3PrivTimestamp(Landroidx/media3/extractor/ExtractorInput;)J
    .locals 10
    .param p1, "input"    # Landroidx/media3/extractor/ExtractorInput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 625
    invoke-interface {p1}, Landroidx/media3/extractor/ExtractorInput;->resetPeekPosition()V

    .line 627
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    :try_start_0
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Landroidx/media3/common/util/ParsableByteArray;->reset(I)V

    .line 628
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {p1, v2, v4, v3}, Landroidx/media3/extractor/ExtractorInput;->peekFully([BII)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 632
    nop

    .line 633
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt24()I

    move-result v2

    .line 634
    .local v2, "id":I
    const v5, 0x494433

    if-eq v2, v5, :cond_0

    .line 635
    return-wide v0

    .line 637
    :cond_0
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 638
    iget-object v5, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v5}, Landroidx/media3/common/util/ParsableByteArray;->readSynchSafeInt()I

    move-result v5

    .line 639
    .local v5, "id3Size":I
    add-int/lit8 v6, v5, 0xa

    .line 640
    .local v6, "requiredCapacity":I
    iget-object v7, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->capacity()I

    move-result v7

    if-le v6, v7, :cond_1

    .line 641
    iget-object v7, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v7

    .line 642
    .local v7, "data":[B
    iget-object v8, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v8, v6}, Landroidx/media3/common/util/ParsableByteArray;->reset(I)V

    .line 643
    iget-object v8, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v8}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v8

    invoke-static {v7, v4, v8, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 645
    .end local v7    # "data":[B
    :cond_1
    iget-object v7, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v7

    invoke-interface {p1, v7, v3, v5}, Landroidx/media3/extractor/ExtractorInput;->peekFully([BII)V

    .line 646
    iget-object v3, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->id3Decoder:Landroidx/media3/extractor/metadata/id3/Id3Decoder;

    iget-object v7, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v7

    invoke-virtual {v3, v7, v5}, Landroidx/media3/extractor/metadata/id3/Id3Decoder;->decode([BI)Landroidx/media3/common/Metadata;

    move-result-object v3

    .line 647
    .local v3, "metadata":Landroidx/media3/common/Metadata;
    if-nez v3, :cond_2

    .line 648
    return-wide v0

    .line 651
    :cond_2
    const-class v7, Landroidx/media3/extractor/metadata/id3/PrivFrame;

    new-instance v8, Landroidx/media3/exoplayer/hls/HlsMediaChunk$$ExternalSyntheticLambda0;

    invoke-direct {v8}, Landroidx/media3/exoplayer/hls/HlsMediaChunk$$ExternalSyntheticLambda0;-><init>()V

    .line 652
    invoke-virtual {v3, v7, v8}, Landroidx/media3/common/Metadata;->getFirstMatchingEntry(Ljava/lang/Class;Lcom/google/common/base/Predicate;)Landroidx/media3/common/Metadata$Entry;

    move-result-object v7

    check-cast v7, Landroidx/media3/extractor/metadata/id3/PrivFrame;

    .line 654
    .local v7, "privFrame":Landroidx/media3/extractor/metadata/id3/PrivFrame;
    if-nez v7, :cond_3

    .line 655
    return-wide v0

    .line 657
    :cond_3
    iget-object v0, v7, Landroidx/media3/extractor/metadata/id3/PrivFrame;->privateData:[B

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v1

    const/16 v8, 0x8

    invoke-static {v0, v4, v1, v4, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 658
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0, v4}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 659
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0, v8}, Landroidx/media3/common/util/ParsableByteArray;->setLimit(I)V

    .line 662
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->scratchId3Data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readLong()J

    move-result-wide v0

    const-wide v8, 0x1ffffffffL

    and-long/2addr v0, v8

    return-wide v0

    .line 629
    .end local v2    # "id":I
    .end local v3    # "metadata":Landroidx/media3/common/Metadata;
    .end local v5    # "id3Size":I
    .end local v6    # "requiredCapacity":I
    .end local v7    # "privFrame":Landroidx/media3/extractor/metadata/id3/PrivFrame;
    :catch_0
    move-exception v2

    .line 631
    .local v2, "e":Ljava/io/EOFException;
    return-wide v0
.end method

.method private prepareExtraction(Landroidx/media3/datasource/DataSource;Landroidx/media3/datasource/DataSpec;Z)Landroidx/media3/extractor/DefaultExtractorInput;
    .locals 19
    .param p1, "dataSource"    # Landroidx/media3/datasource/DataSource;
    .param p2, "dataSpec"    # Landroidx/media3/datasource/DataSpec;
    .param p3, "initializeTimestampAdjuster"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "extractor"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "output"
        }
    .end annotation

    .line 569
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-interface/range {p1 .. p2}, Landroidx/media3/datasource/DataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v9

    .line 570
    .local v9, "bytesToRead":J
    if-eqz p3, :cond_0

    .line 572
    :try_start_0
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->timestampAdjuster:Landroidx/media3/common/util/TimestampAdjuster;

    iget-boolean v4, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->isPrimaryTimestampSource:Z

    iget-wide v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->startTimeUs:J

    iget-wide v7, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->timestampAdjusterInitializationTimeoutMs:J

    invoke-virtual/range {v3 .. v8}, Landroidx/media3/common/util/TimestampAdjuster;->sharedInitializeOrWait(ZJJ)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 578
    goto :goto_0

    .line 576
    :catch_0
    move-exception v0

    .line 577
    .local v0, "e":Ljava/util/concurrent/TimeoutException;
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 574
    .end local v0    # "e":Ljava/util/concurrent/TimeoutException;
    :catch_1
    move-exception v0

    .line 575
    .local v0, "e":Ljava/lang/InterruptedException;
    new-instance v3, Ljava/io/InterruptedIOException;

    invoke-direct {v3}, Ljava/io/InterruptedIOException;-><init>()V

    throw v3

    .line 580
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_0
    :goto_0
    new-instance v0, Landroidx/media3/extractor/DefaultExtractorInput;

    iget-wide v5, v2, Landroidx/media3/datasource/DataSpec;->position:J

    move-object v3, v0

    move-object/from16 v4, p1

    move-wide v7, v9

    invoke-direct/range {v3 .. v8}, Landroidx/media3/extractor/DefaultExtractorInput;-><init>(Landroidx/media3/common/DataReader;JJ)V

    .line 583
    .local v0, "extractorInput":Landroidx/media3/extractor/DefaultExtractorInput;
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    if-nez v3, :cond_4

    .line 584
    invoke-direct {v1, v0}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->peekId3PrivTimestamp(Landroidx/media3/extractor/ExtractorInput;)J

    move-result-wide v3

    .line 585
    .local v3, "id3Timestamp":J
    invoke-virtual {v0}, Landroidx/media3/extractor/DefaultExtractorInput;->resetPeekPosition()V

    .line 587
    nop

    .line 588
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->previousExtractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    if-eqz v5, :cond_1

    .line 589
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->previousExtractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    invoke-interface {v5}, Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;->recreate()Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    move-result-object v5

    goto :goto_1

    .line 590
    :cond_1
    iget-object v11, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    iget-object v12, v2, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    iget-object v13, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->trackFormat:Landroidx/media3/common/Format;

    iget-object v14, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->muxedCaptionFormats:Ljava/util/List;

    iget-object v15, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->timestampAdjuster:Landroidx/media3/common/util/TimestampAdjuster;

    .line 595
    invoke-interface/range {p1 .. p1}, Landroidx/media3/datasource/DataSource;->getResponseHeaders()Ljava/util/Map;

    move-result-object v16

    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

    .line 590
    move-object/from16 v17, v0

    move-object/from16 v18, v5

    invoke-interface/range {v11 .. v18}, Landroidx/media3/exoplayer/hls/HlsExtractorFactory;->createExtractor(Landroid/net/Uri;Landroidx/media3/common/Format;Ljava/util/List;Landroidx/media3/common/util/TimestampAdjuster;Ljava/util/Map;Landroidx/media3/extractor/ExtractorInput;Landroidx/media3/exoplayer/analytics/PlayerId;)Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    move-result-object v5

    :goto_1
    iput-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    .line 598
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    invoke-interface {v5}, Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;->isPackedAudioExtractor()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 599
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 600
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v3, v6

    if-eqz v6, :cond_2

    .line 601
    iget-object v6, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->timestampAdjuster:Landroidx/media3/common/util/TimestampAdjuster;

    invoke-virtual {v6, v3, v4}, Landroidx/media3/common/util/TimestampAdjuster;->adjustTsTimestamp(J)J

    move-result-wide v6

    goto :goto_2

    .line 602
    :cond_2
    iget-wide v6, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->startTimeUs:J

    .line 599
    :goto_2
    invoke-virtual {v5, v6, v7}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setSampleOffsetUs(J)V

    goto :goto_3

    .line 606
    :cond_3
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    const-wide/16 v6, 0x0

    invoke-virtual {v5, v6, v7}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setSampleOffsetUs(J)V

    .line 608
    :goto_3
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    invoke-virtual {v5}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->onNewExtractor()V

    .line 609
    iget-object v5, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    iget-object v6, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    invoke-interface {v5, v6}, Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;->init(Landroidx/media3/extractor/ExtractorOutput;)V

    .line 611
    .end local v3    # "id3Timestamp":J
    :cond_4
    iget-object v3, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    iget-object v4, v1, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->drmInitData:Landroidx/media3/common/DrmInitData;

    invoke-virtual {v3, v4}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setDrmInitData(Landroidx/media3/common/DrmInitData;)V

    .line 612
    return-object v0
.end method

.method public static shouldSpliceIn(Landroidx/media3/exoplayer/hls/HlsMediaChunk;JLandroid/net/Uri;ZLandroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;J)Z
    .locals 4
    .param p0, "previousChunk"    # Landroidx/media3/exoplayer/hls/HlsMediaChunk;
    .param p1, "bufferedPositionUs"    # J
    .param p3, "playlistUrl"    # Landroid/net/Uri;
    .param p4, "isIndependent"    # Z
    .param p5, "segmentBaseHolder"    # Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;
    .param p6, "startOfPlaylistInPeriodUs"    # J

    .line 246
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 248
    return v0

    .line 250
    :cond_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->playlistUrl:Landroid/net/Uri;

    invoke-virtual {p3, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCompleted:Z

    if-eqz v1, :cond_1

    .line 253
    return v0

    .line 257
    :cond_1
    iget-object v1, p5, Landroidx/media3/exoplayer/hls/HlsChunkSource$SegmentBaseHolder;->segmentBase:Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;

    iget-wide v1, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist$SegmentBase;->relativeStartTimeUs:J

    add-long/2addr v1, p6

    .line 259
    .local v1, "segmentStartTimeInPeriodUs":J
    if-eqz p4, :cond_2

    cmp-long v3, v1, p1

    if-gez v3, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0
.end method


# virtual methods
.method public cancelLoad()V
    .locals 1

    .line 436
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCanceled:Z

    .line 437
    return-void
.end method

.method public clearShouldSpliceIn()V
    .locals 1

    .line 424
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->shouldSpliceIn:Z

    .line 425
    return-void
.end method

.method public getFirstSampleIndex(I)I
    .locals 1
    .param p1, "sampleQueueIndex"    # I

    .line 400
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->shouldSpliceIn:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 401
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->sampleQueueFirstSampleIndices:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    .line 403
    const/4 v0, 0x0

    return v0

    .line 405
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->sampleQueueFirstSampleIndices:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0, p1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getPublishedEndTimeUs()J
    .locals 4

    .line 472
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->publishedDurationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->startTimeUs:J

    iget-wide v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->publishedDurationUs:J

    add-long/2addr v2, v0

    :cond_0
    return-wide v2
.end method

.method public init(Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;Lcom/google/common/collect/ImmutableList;)V
    .locals 0
    .param p1, "output"    # Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 387
    .local p2, "sampleQueueWriteIndices":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Ljava/lang/Integer;>;"
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 388
    iput-object p2, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->sampleQueueFirstSampleIndices:Lcom/google/common/collect/ImmutableList;

    .line 389
    return-void
.end method

.method public invalidateExtractor()V
    .locals 1

    .line 410
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractorInvalidated:Z

    .line 411
    return-void
.end method

.method public isLoadCompleted()Z
    .locals 1

    .line 429
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCompleted:Z

    return v0
.end method

.method public isPublished()Z
    .locals 4

    .line 461
    iget-wide v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->publishedDurationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public load()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 442
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->output:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 443
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    if-nez v0, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->previousExtractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->previousExtractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    invoke-interface {v0}, Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;->isReusable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 444
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->previousExtractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->extractor:Landroidx/media3/exoplayer/hls/HlsMediaChunkExtractor;

    .line 445
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->initDataLoadRequired:Z

    .line 447
    :cond_0
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->maybeLoadInitData()V

    .line 448
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCanceled:Z

    if-nez v0, :cond_2

    .line 449
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->hasGapTag:Z

    if-nez v0, :cond_1

    .line 450
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadMedia()V

    .line 452
    :cond_1
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCanceled:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->loadCompleted:Z

    .line 454
    :cond_2
    return-void
.end method

.method public publish(J)V
    .locals 0
    .param p1, "publishedDurationUs"    # J

    .line 482
    iput-wide p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->publishedDurationUs:J

    .line 483
    return-void
.end method

.method public shouldSpliceIn()Z
    .locals 1

    .line 416
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaChunk;->shouldSpliceIn:Z

    return v0
.end method
