.class final Landroidx/media3/exoplayer/hls/HlsMediaPeriod;
.super Ljava/lang/Object;
.source "HlsMediaPeriod.java"

# interfaces
.implements Landroidx/media3/exoplayer/source/MediaPeriod;
.implements Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker$PlaylistEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/hls/HlsMediaPeriod$SampleStreamWrapperCallback;
    }
.end annotation


# instance fields
.field private final allocator:Landroidx/media3/exoplayer/upstream/Allocator;

.field private final allowChunklessPreparation:Z

.field private audioVideoSampleStreamWrapperCount:I

.field private final cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

.field private compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

.field private final compositeSequenceableLoaderFactory:Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;

.field private final dataSourceFactory:Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;

.field private final downloadExecutorSupplier:Lcom/google/common/base/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/base/Supplier<",
            "Landroidx/media3/exoplayer/util/ReleasableExecutor;",
            ">;"
        }
    .end annotation
.end field

.field private final drmEventDispatcher:Landroidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher;

.field private final drmSessionManager:Landroidx/media3/exoplayer/drm/DrmSessionManager;

.field private enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

.field private endPositionUs:J

.field private final eventDispatcher:Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

.field private final extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

.field private final loadErrorHandlingPolicy:Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

.field private mediaPeriodCallback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

.field private final mediaTransferListener:Landroidx/media3/datasource/TransferListener;

.field private final metadataType:I

.field private pendingPrepareCount:I

.field private final playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

.field private final playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

.field private final sampleStreamWrapperCallback:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper$Callback;

.field private sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

.field private final streamWrapperIndices:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroidx/media3/exoplayer/source/SampleStream;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final timestampAdjusterInitializationTimeoutMs:J

.field private final timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

.field private trackGroups:Landroidx/media3/exoplayer/source/TrackGroupArray;

.field private final useSessionKeys:Z


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;Landroidx/media3/datasource/TransferListener;Landroidx/media3/exoplayer/upstream/CmcdConfiguration;Landroidx/media3/exoplayer/drm/DrmSessionManager;Landroidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher;Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;Landroidx/media3/exoplayer/upstream/Allocator;Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;ZIZLandroidx/media3/exoplayer/analytics/PlayerId;JLcom/google/common/base/Supplier;)V
    .locals 16
    .param p1, "extractorFactory"    # Landroidx/media3/exoplayer/hls/HlsExtractorFactory;
    .param p2, "playlistTracker"    # Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;
    .param p3, "dataSourceFactory"    # Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;
    .param p4, "mediaTransferListener"    # Landroidx/media3/datasource/TransferListener;
    .param p5, "cmcdConfiguration"    # Landroidx/media3/exoplayer/upstream/CmcdConfiguration;
    .param p6, "drmSessionManager"    # Landroidx/media3/exoplayer/drm/DrmSessionManager;
    .param p7, "drmEventDispatcher"    # Landroidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher;
    .param p8, "loadErrorHandlingPolicy"    # Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;
    .param p9, "eventDispatcher"    # Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;
    .param p10, "allocator"    # Landroidx/media3/exoplayer/upstream/Allocator;
    .param p11, "compositeSequenceableLoaderFactory"    # Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;
    .param p12, "allowChunklessPreparation"    # Z
    .param p13, "metadataType"    # I
    .param p14, "useSessionKeys"    # Z
    .param p15, "playerId"    # Landroidx/media3/exoplayer/analytics/PlayerId;
    .param p16, "timestampAdjusterInitializationTimeoutMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/hls/HlsExtractorFactory;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;",
            "Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;",
            "Landroidx/media3/datasource/TransferListener;",
            "Landroidx/media3/exoplayer/upstream/CmcdConfiguration;",
            "Landroidx/media3/exoplayer/drm/DrmSessionManager;",
            "Landroidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher;",
            "Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;",
            "Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;",
            "Landroidx/media3/exoplayer/upstream/Allocator;",
            "Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;",
            "ZIZ",
            "Landroidx/media3/exoplayer/analytics/PlayerId;",
            "J",
            "Lcom/google/common/base/Supplier<",
            "Landroidx/media3/exoplayer/util/ReleasableExecutor;",
            ">;)V"
        }
    .end annotation

    .line 152
    .local p18, "downloadExecutorSupplier":Lcom/google/common/base/Supplier;, "Lcom/google/common/base/Supplier<Landroidx/media3/exoplayer/util/ReleasableExecutor;>;"
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 153
    move-object/from16 v1, p1

    iput-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    .line 154
    move-object/from16 v2, p2

    iput-object v2, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 155
    move-object/from16 v3, p3

    iput-object v3, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->dataSourceFactory:Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;

    .line 156
    move-object/from16 v4, p4

    iput-object v4, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->mediaTransferListener:Landroidx/media3/datasource/TransferListener;

    .line 157
    move-object/from16 v5, p5

    iput-object v5, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

    .line 158
    move-object/from16 v6, p6

    iput-object v6, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->drmSessionManager:Landroidx/media3/exoplayer/drm/DrmSessionManager;

    .line 159
    move-object/from16 v7, p7

    iput-object v7, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->drmEventDispatcher:Landroidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher;

    .line 160
    move-object/from16 v8, p8

    iput-object v8, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->loadErrorHandlingPolicy:Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    .line 161
    move-object/from16 v9, p9

    iput-object v9, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->eventDispatcher:Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    .line 162
    move-object/from16 v10, p10

    iput-object v10, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->allocator:Landroidx/media3/exoplayer/upstream/Allocator;

    .line 163
    move-object/from16 v11, p11

    iput-object v11, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoaderFactory:Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;

    .line 164
    move/from16 v12, p12

    iput-boolean v12, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->allowChunklessPreparation:Z

    .line 165
    move/from16 v13, p13

    iput v13, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->metadataType:I

    .line 166
    move/from16 v14, p14

    iput-boolean v14, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->useSessionKeys:Z

    .line 167
    move-object/from16 v15, p15

    iput-object v15, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

    .line 168
    move-wide/from16 v1, p16

    iput-wide v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->timestampAdjusterInitializationTimeoutMs:J

    .line 169
    move-object/from16 v1, p18

    iput-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->downloadExecutorSupplier:Lcom/google/common/base/Supplier;

    .line 170
    new-instance v2, Landroidx/media3/exoplayer/hls/HlsMediaPeriod$SampleStreamWrapperCallback;

    const/4 v1, 0x0

    invoke-direct {v2, v0, v1}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod$SampleStreamWrapperCallback;-><init>(Landroidx/media3/exoplayer/hls/HlsMediaPeriod;Landroidx/media3/exoplayer/hls/HlsMediaPeriod$1;)V

    iput-object v2, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrapperCallback:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper$Callback;

    .line 171
    invoke-interface/range {p11 .. p11}, Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;->empty()Landroidx/media3/exoplayer/source/SequenceableLoader;

    move-result-object v1

    iput-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

    .line 172
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    .line 173
    new-instance v1, Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

    invoke-direct {v1}, Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;-><init>()V

    iput-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

    .line 174
    const/4 v1, 0x0

    new-array v2, v1, [Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    iput-object v2, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 175
    new-array v1, v1, [Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    iput-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 176
    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->endPositionUs:J

    .line 177
    return-void
.end method

.method static synthetic access$106(Landroidx/media3/exoplayer/hls/HlsMediaPeriod;)I
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsMediaPeriod;

    .line 73
    iget v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->pendingPrepareCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->pendingPrepareCount:I

    return v0
.end method

.method static synthetic access$200(Landroidx/media3/exoplayer/hls/HlsMediaPeriod;)[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsMediaPeriod;

    .line 73
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    return-object v0
.end method

.method static synthetic access$302(Landroidx/media3/exoplayer/hls/HlsMediaPeriod;Landroidx/media3/exoplayer/source/TrackGroupArray;)Landroidx/media3/exoplayer/source/TrackGroupArray;
    .locals 0
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsMediaPeriod;
    .param p1, "x1"    # Landroidx/media3/exoplayer/source/TrackGroupArray;

    .line 73
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->trackGroups:Landroidx/media3/exoplayer/source/TrackGroupArray;

    return-object p1
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/hls/HlsMediaPeriod;)Landroidx/media3/exoplayer/source/MediaPeriod$Callback;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsMediaPeriod;

    .line 73
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->mediaPeriodCallback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    return-object v0
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/hls/HlsMediaPeriod;)Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/exoplayer/hls/HlsMediaPeriod;

    .line 73
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    return-object v0
.end method

.method private buildAndPrepareAudioSampleStreamWrappers(JLjava/util/List;Ljava/util/List;Ljava/util/Map;)V
    .locals 21
    .param p1, "positionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroidx/media3/common/DrmInitData;",
            ">;)V"
        }
    .end annotation

    .line 756
    .local p3, "audioRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local p4, "sampleStreamWrappers":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    .local p5, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroidx/media3/common/DrmInitData;>;"
    move-object/from16 v0, p3

    new-instance v1, Ljava/util/ArrayList;

    .line 757
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 758
    .local v1, "scratchRedundantGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    new-instance v2, Ljava/util/ArrayList;

    .line 759
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 760
    .local v2, "scratchRedundantGroupFormats":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/Format;>;"
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 761
    .local v3, "alreadyGroupedNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 762
    .local v4, "renditionByNameIndex":I
    :goto_0
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_5

    .line 764
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->name:Ljava/lang/String;

    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 765
    .local v5, "name":Ljava/lang/String;
    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 767
    move-object/from16 v12, p0

    move-object/from16 v11, p4

    goto/16 :goto_2

    .line 770
    :cond_0
    const/4 v6, 0x1

    .line 771
    .local v6, "codecStringsAllowChunklessPreparation":Z
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 772
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 774
    const/4 v7, 0x0

    .line 775
    .local v7, "redundantGroupIndex":I
    :goto_1
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ge v7, v8, :cond_3

    .line 777
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v8, v8, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v8, v8, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->name:Ljava/lang/String;

    invoke-static {v5, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 778
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 779
    .local v8, "audioRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    iget-object v11, v8, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v11, v11, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->format:Landroidx/media3/common/Format;

    .line 780
    .local v11, "format":Landroidx/media3/common/Format;
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 781
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 782
    iget-object v12, v11, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    .line 783
    invoke-static {v12, v10}, Landroidx/media3/common/util/Util;->getCodecCountOfType(Ljava/lang/String;I)I

    move-result v12

    if-ne v12, v10, :cond_1

    move v9, v10

    :cond_1
    and-int/2addr v6, v9

    .line 776
    .end local v8    # "audioRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .end local v11    # "format":Landroidx/media3/common/Format;
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 787
    .end local v7    # "redundantGroupIndex":I
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "audio:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 788
    .local v7, "sampleStreamWrapperUid":Ljava/lang/String;
    new-array v8, v9, [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 792
    invoke-static {v8}, Landroidx/media3/common/util/Util;->castNonNullTypeArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    move-object v14, v8

    check-cast v14, [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    new-array v8, v9, [Landroidx/media3/common/Format;

    .line 793
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, [Landroidx/media3/common/Format;

    .line 795
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v17

    .line 789
    const/4 v13, 0x1

    const/16 v16, 0x0

    move-object/from16 v11, p0

    move-object v12, v7

    move-object/from16 v18, p5

    move-wide/from16 v19, p1

    invoke-direct/range {v11 .. v20}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->buildSampleStreamWrapper(Ljava/lang/String;I[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;[Landroidx/media3/common/Format;Landroidx/media3/common/Format;Ljava/util/List;Ljava/util/Map;J)Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    move-result-object v8

    .line 798
    .local v8, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    move-object/from16 v11, p4

    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 800
    move-object/from16 v12, p0

    iget-boolean v13, v12, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->allowChunklessPreparation:Z

    if-eqz v13, :cond_4

    if-eqz v6, :cond_4

    .line 801
    new-instance v13, Landroidx/media3/common/TrackGroup;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ":id3"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    new-array v15, v10, [Landroidx/media3/common/Format;

    new-instance v10, Landroidx/media3/common/Format$Builder;

    invoke-direct {v10}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 805
    const-string v9, "ID3"

    invoke-virtual {v10, v9}, Landroidx/media3/common/Format$Builder;->setId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 806
    const-string v10, "application/id3"

    invoke-virtual {v9, v10}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 807
    invoke-virtual {v9, v7}, Landroidx/media3/common/Format$Builder;->setPrimaryTrackGroupId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 808
    invoke-virtual {v9}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v15, v10

    invoke-direct {v13, v14, v15}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    move-object v9, v13

    .line 809
    .local v9, "id3TrackGroup":Landroidx/media3/common/TrackGroup;
    new-array v13, v10, [Landroidx/media3/common/Format;

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [Landroidx/media3/common/Format;

    .line 810
    .local v13, "renditionFormats":[Landroidx/media3/common/Format;
    const/4 v14, 0x2

    new-array v14, v14, [Landroidx/media3/common/TrackGroup;

    new-instance v15, Landroidx/media3/common/TrackGroup;

    invoke-direct {v15, v7, v13}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    aput-object v15, v14, v10

    const/4 v15, 0x1

    aput-object v9, v14, v15

    filled-new-array {v15}, [I

    move-result-object v15

    invoke-virtual {v8, v14, v10, v15}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->prepareWithMultivariantPlaylistInfo([Landroidx/media3/common/TrackGroup;I[I)V

    .line 763
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "codecStringsAllowChunklessPreparation":Z
    .end local v7    # "sampleStreamWrapperUid":Ljava/lang/String;
    .end local v8    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v9    # "id3TrackGroup":Landroidx/media3/common/TrackGroup;
    .end local v13    # "renditionFormats":[Landroidx/media3/common/Format;
    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 762
    :cond_5
    move-object/from16 v12, p0

    move-object/from16 v11, p4

    .line 818
    .end local v4    # "renditionByNameIndex":I
    return-void
.end method

.method private buildAndPrepareMainSampleStreamWrapper(Ljava/util/List;Ljava/util/List;Landroidx/media3/common/Format;Ljava/util/List;JLjava/util/List;Ljava/util/Map;)V
    .locals 27
    .param p3, "muxedAudioFormat"    # Landroidx/media3/common/Format;
    .param p5, "positionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Landroidx/media3/common/Format;",
            "Ljava/util/List<",
            "Landroidx/media3/common/Format;",
            ">;J",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroidx/media3/common/DrmInitData;",
            ">;)V"
        }
    .end annotation

    .line 620
    .local p1, "variantRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local p2, "audioRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local p4, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .local p7, "sampleStreamWrappers":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    .local p8, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroidx/media3/common/DrmInitData;>;"
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p3

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v13, v0, [I

    .line 621
    .local v13, "variantTypes":[I
    const/4 v0, 0x0

    .line 622
    .local v0, "videoVariantCount":I
    const/4 v1, 0x0

    .line 623
    .local v1, "audioVariantCount":I
    const/4 v2, 0x0

    move v14, v0

    move v15, v1

    .end local v0    # "videoVariantCount":I
    .end local v1    # "audioVariantCount":I
    .local v2, "i":I
    .local v14, "videoVariantCount":I
    .local v15, "audioVariantCount":I
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    const/4 v8, 0x1

    if-ge v2, v0, :cond_3

    .line 624
    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->format:Landroidx/media3/common/Format;

    .line 625
    .local v0, "format":Landroidx/media3/common/Format;
    iget v3, v0, Landroidx/media3/common/Format;->height:I

    if-gtz v3, :cond_2

    iget-object v3, v0, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    invoke-static {v3, v1}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 628
    :cond_0
    iget-object v1, v0, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    invoke-static {v1, v8}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 629
    aput v8, v13, v2

    .line 630
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 632
    :cond_1
    const/4 v1, -0x1

    aput v1, v13, v2

    goto :goto_2

    .line 626
    :cond_2
    :goto_1
    aput v1, v13, v2

    .line 627
    add-int/lit8 v14, v14, 0x1

    .line 623
    .end local v0    # "format":Landroidx/media3/common/Format;
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 635
    .end local v2    # "i":I
    :cond_3
    const/4 v0, 0x0

    .line 636
    .local v0, "useVideoVariantsOnly":Z
    const/4 v2, 0x0

    .line 637
    .local v2, "useNonAudioVariantsOnly":Z
    array-length v3, v13

    .line 638
    .local v3, "selectedVariantsCount":I
    if-lez v14, :cond_4

    .line 642
    const/4 v0, 0x1

    .line 643
    move v3, v14

    move/from16 v16, v0

    move/from16 v17, v2

    move v9, v3

    goto :goto_3

    .line 644
    :cond_4
    array-length v4, v13

    if-ge v15, v4, :cond_5

    .line 647
    const/4 v2, 0x1

    .line 648
    array-length v4, v13

    sub-int v3, v4, v15

    move/from16 v16, v0

    move/from16 v17, v2

    move v9, v3

    goto :goto_3

    .line 644
    :cond_5
    move/from16 v16, v0

    move/from16 v17, v2

    move v9, v3

    .line 650
    .end local v0    # "useVideoVariantsOnly":Z
    .end local v2    # "useNonAudioVariantsOnly":Z
    .end local v3    # "selectedVariantsCount":I
    .local v9, "selectedVariantsCount":I
    .local v16, "useVideoVariantsOnly":Z
    .local v17, "useNonAudioVariantsOnly":Z
    :goto_3
    new-array v7, v9, [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 651
    .local v7, "selectedRedundantGroups":[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    new-array v6, v9, [Landroidx/media3/common/Format;

    .line 652
    .local v6, "selectedRedundantGroupFormats":[Landroidx/media3/common/Format;
    const/4 v0, 0x0

    .line 653
    .local v0, "outIndex":I
    const/4 v2, 0x0

    move/from16 v18, v0

    .end local v0    # "outIndex":I
    .local v2, "i":I
    .local v18, "outIndex":I
    :goto_4
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_9

    .line 654
    if-eqz v16, :cond_6

    aget v0, v13, v2

    if-ne v0, v1, :cond_8

    :cond_6
    if-eqz v17, :cond_7

    aget v0, v13, v2

    if-eq v0, v8, :cond_8

    .line 656
    :cond_7
    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 657
    .local v0, "variantRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    aput-object v0, v7, v18

    .line 658
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->format:Landroidx/media3/common/Format;

    aput-object v3, v6, v18

    .line 659
    add-int/lit8 v18, v18, 0x1

    .line 653
    .end local v0    # "variantRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 662
    .end local v2    # "i":I
    :cond_9
    const/4 v5, 0x0

    aget-object v0, v6, v5

    iget-object v4, v0, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    .line 663
    .local v4, "codecs":Ljava/lang/String;
    invoke-static {v4, v1}, Landroidx/media3/common/util/Util;->getCodecCountOfType(Ljava/lang/String;I)I

    move-result v3

    .line 664
    .local v3, "numberOfVideoCodecs":I
    invoke-static {v4, v8}, Landroidx/media3/common/util/Util;->getCodecCountOfType(Ljava/lang/String;I)I

    move-result v1

    .line 665
    .local v1, "numberOfAudioCodecs":I
    if-eq v1, v8, :cond_a

    if-nez v1, :cond_b

    .line 666
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    if-gt v3, v8, :cond_b

    add-int v0, v1, v3

    if-lez v0, :cond_b

    move v0, v8

    goto :goto_5

    :cond_b
    move v0, v5

    :goto_5
    move/from16 v19, v0

    .line 671
    .local v19, "codecsStringAllowsChunklessPreparation":Z
    if-nez v16, :cond_c

    if-lez v1, :cond_c

    .line 672
    move v2, v8

    goto :goto_6

    .line 673
    :cond_c
    move v2, v5

    :goto_6
    nop

    .line 674
    .local v2, "trackType":I
    const-string v0, "main"

    .line 675
    .local v0, "sampleStreamWrapperUid":Ljava/lang/String;
    nop

    .line 676
    move-object/from16 v20, v0

    .end local v0    # "sampleStreamWrapperUid":Ljava/lang/String;
    .local v20, "sampleStreamWrapperUid":Ljava/lang/String;
    move-object/from16 v0, p0

    move/from16 v21, v1

    .end local v1    # "numberOfAudioCodecs":I
    .local v21, "numberOfAudioCodecs":I
    move-object/from16 v1, v20

    move/from16 v22, v3

    .end local v3    # "numberOfVideoCodecs":I
    .local v22, "numberOfVideoCodecs":I
    move-object v3, v7

    move-object/from16 v23, v4

    .end local v4    # "codecs":Ljava/lang/String;
    .local v23, "codecs":Ljava/lang/String;
    move-object v4, v6

    move v11, v5

    move-object/from16 v5, p3

    move-object/from16 v24, v6

    .end local v6    # "selectedRedundantGroupFormats":[Landroidx/media3/common/Format;
    .local v24, "selectedRedundantGroupFormats":[Landroidx/media3/common/Format;
    move-object/from16 v6, p4

    move-object/from16 v25, v7

    .end local v7    # "selectedRedundantGroups":[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .local v25, "selectedRedundantGroups":[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    move-object/from16 v7, p8

    move v11, v9

    move-object/from16 v26, v13

    move v13, v8

    .end local v9    # "selectedVariantsCount":I
    .end local v13    # "variantTypes":[I
    .local v11, "selectedVariantsCount":I
    .local v26, "variantTypes":[I
    move-wide/from16 v8, p5

    invoke-direct/range {v0 .. v9}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->buildSampleStreamWrapper(Ljava/lang/String;I[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;[Landroidx/media3/common/Format;Landroidx/media3/common/Format;Ljava/util/List;Ljava/util/Map;J)Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    move-result-object v0

    .line 685
    .local v0, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    move-object/from16 v1, p7

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 686
    iget-boolean v3, v10, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->allowChunklessPreparation:Z

    if-eqz v3, :cond_14

    if-eqz v19, :cond_14

    .line 687
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 688
    .local v3, "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/TrackGroup;>;"
    if-lez v22, :cond_12

    .line 689
    new-array v4, v11, [Landroidx/media3/common/Format;

    .line 690
    .local v4, "videoFormats":[Landroidx/media3/common/Format;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_7
    array-length v6, v4

    if-ge v5, v6, :cond_d

    .line 691
    aget-object v6, v24, v5

    invoke-static {v6}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->deriveVideoFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;

    move-result-object v6

    aput-object v6, v4, v5

    .line 690
    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    .line 693
    .end local v5    # "i":I
    :cond_d
    new-instance v5, Landroidx/media3/common/TrackGroup;

    move-object/from16 v6, v20

    .end local v20    # "sampleStreamWrapperUid":Ljava/lang/String;
    .local v6, "sampleStreamWrapperUid":Ljava/lang/String;
    invoke-direct {v5, v6, v4}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    if-lez v21, :cond_f

    if-nez v12, :cond_e

    .line 696
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_f

    .line 697
    :cond_e
    const/4 v5, 0x0

    aget-object v7, v24, v5

    .line 698
    invoke-static {v7, v12, v5}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->deriveAudioFormat(Landroidx/media3/common/Format;Landroidx/media3/common/Format;Z)Landroidx/media3/common/Format;

    move-result-object v7

    .line 702
    invoke-virtual {v7}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v5

    .line 703
    invoke-virtual {v5, v6}, Landroidx/media3/common/Format$Builder;->setPrimaryTrackGroupId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v5

    .line 704
    invoke-virtual {v5}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v5

    .line 705
    .local v5, "derivedMuxedAudioFormat":Landroidx/media3/common/Format;
    new-instance v7, Landroidx/media3/common/TrackGroup;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ":audio"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v13, [Landroidx/media3/common/Format;

    const/16 v20, 0x0

    aput-object v5, v9, v20

    invoke-direct {v7, v8, v9}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 708
    .end local v5    # "derivedMuxedAudioFormat":Landroidx/media3/common/Format;
    :cond_f
    move-object/from16 v5, p4

    .line 709
    .local v5, "ccFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    if-eqz v5, :cond_11

    .line 710
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_8
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_10

    .line 711
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ":cc:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 712
    .local v8, "ccId":Ljava/lang/String;
    iget-object v9, v10, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    .line 714
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v13, v20

    check-cast v13, Landroidx/media3/common/Format;

    invoke-interface {v9, v13}, Landroidx/media3/exoplayer/hls/HlsExtractorFactory;->getOutputTextFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;

    move-result-object v9

    .line 715
    invoke-virtual {v9}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 716
    invoke-virtual {v9, v6}, Landroidx/media3/common/Format$Builder;->setPrimaryTrackGroupId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 717
    invoke-virtual {v9}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v9

    .line 718
    .local v9, "muxedCcFormat":Landroidx/media3/common/Format;
    new-instance v13, Landroidx/media3/common/TrackGroup;

    move/from16 v20, v2

    const/4 v1, 0x1

    .end local v2    # "trackType":I
    .local v20, "trackType":I
    new-array v2, v1, [Landroidx/media3/common/Format;

    const/4 v1, 0x0

    aput-object v9, v2, v1

    invoke-direct {v13, v8, v2}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 710
    .end local v8    # "ccId":Ljava/lang/String;
    .end local v9    # "muxedCcFormat":Landroidx/media3/common/Format;
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p7

    move/from16 v2, v20

    const/4 v13, 0x1

    goto :goto_8

    .end local v20    # "trackType":I
    .restart local v2    # "trackType":I
    :cond_10
    move/from16 v20, v2

    .end local v2    # "trackType":I
    .restart local v20    # "trackType":I
    goto :goto_9

    .line 709
    .end local v7    # "i":I
    .end local v20    # "trackType":I
    .restart local v2    # "trackType":I
    :cond_11
    move/from16 v20, v2

    .line 721
    .end local v2    # "trackType":I
    .end local v4    # "videoFormats":[Landroidx/media3/common/Format;
    .end local v5    # "ccFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .restart local v20    # "trackType":I
    :goto_9
    goto :goto_b

    .line 723
    .end local v6    # "sampleStreamWrapperUid":Ljava/lang/String;
    .restart local v2    # "trackType":I
    .local v20, "sampleStreamWrapperUid":Ljava/lang/String;
    :cond_12
    move-object/from16 v6, v20

    move/from16 v20, v2

    .end local v2    # "trackType":I
    .restart local v6    # "sampleStreamWrapperUid":Ljava/lang/String;
    .local v20, "trackType":I
    new-array v1, v11, [Landroidx/media3/common/Format;

    .line 724
    .local v1, "audioFormats":[Landroidx/media3/common/Format;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    array-length v4, v1

    if-ge v2, v4, :cond_13

    .line 725
    aget-object v4, v24, v2

    .line 726
    const/4 v5, 0x1

    invoke-static {v4, v12, v5}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->deriveAudioFormat(Landroidx/media3/common/Format;Landroidx/media3/common/Format;Z)Landroidx/media3/common/Format;

    move-result-object v4

    aput-object v4, v1, v2

    .line 724
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 731
    .end local v2    # "i":I
    :cond_13
    new-instance v2, Landroidx/media3/common/TrackGroup;

    invoke-direct {v2, v6, v1}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 734
    .end local v1    # "audioFormats":[Landroidx/media3/common/Format;
    :goto_b
    new-instance v1, Landroidx/media3/common/TrackGroup;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ":id3"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    new-array v4, v4, [Landroidx/media3/common/Format;

    new-instance v5, Landroidx/media3/common/Format$Builder;

    invoke-direct {v5}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 738
    const-string v7, "ID3"

    invoke-virtual {v5, v7}, Landroidx/media3/common/Format$Builder;->setId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v5

    .line 739
    const-string v7, "application/id3"

    invoke-virtual {v5, v7}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v5

    .line 740
    invoke-virtual {v5, v6}, Landroidx/media3/common/Format$Builder;->setPrimaryTrackGroupId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v5

    .line 741
    invoke-virtual {v5}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v5

    const/4 v7, 0x0

    aput-object v5, v4, v7

    invoke-direct {v1, v2, v4}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    .line 742
    .local v1, "id3TrackGroup":Landroidx/media3/common/TrackGroup;
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 744
    new-array v2, v7, [Landroidx/media3/common/TrackGroup;

    .line 745
    invoke-interface {v3, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroidx/media3/common/TrackGroup;

    .line 747
    invoke-interface {v3, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    filled-new-array {v4}, [I

    move-result-object v4

    .line 744
    invoke-virtual {v0, v2, v7, v4}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->prepareWithMultivariantPlaylistInfo([Landroidx/media3/common/TrackGroup;I[I)V

    goto :goto_c

    .line 686
    .end local v1    # "id3TrackGroup":Landroidx/media3/common/TrackGroup;
    .end local v3    # "muxedTrackGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/TrackGroup;>;"
    .end local v6    # "sampleStreamWrapperUid":Ljava/lang/String;
    .local v2, "trackType":I
    .local v20, "sampleStreamWrapperUid":Ljava/lang/String;
    :cond_14
    move-object/from16 v6, v20

    move/from16 v20, v2

    .line 749
    .end local v2    # "trackType":I
    .restart local v6    # "sampleStreamWrapperUid":Ljava/lang/String;
    .local v20, "trackType":I
    :goto_c
    return-void
.end method

.method private buildAndPrepareSampleStreamWrappers(J)V
    .locals 18
    .param p1, "positionUs"    # J

    .line 526
    move-object/from16 v9, p0

    iget-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 527
    invoke-interface {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getMultivariantPlaylist()Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 529
    .local v10, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    iget-boolean v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->useSessionKeys:Z

    if-eqz v0, :cond_0

    .line 530
    iget-object v0, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->sessionKeyDrmInitData:Ljava/util/List;

    invoke-static {v0}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->deriveOverridingDrmInitData(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    move-object v8, v0

    goto :goto_0

    .line 531
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    move-object v8, v0

    :goto_0
    nop

    .line 532
    .local v8, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroidx/media3/common/DrmInitData;>;"
    iget-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 533
    const/4 v11, 0x0

    invoke-interface {v0, v11}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/util/List;

    .line 534
    .local v12, "variantRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    iget-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 535
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ljava/util/List;

    .line 536
    .local v13, "audioRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    iget-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 537
    const/4 v1, 0x3

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getRedundantGroups(I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/util/List;

    .line 538
    .local v14, "subtitleRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v15, 0x1

    xor-int/2addr v0, v15

    move/from16 v16, v0

    .line 540
    .local v16, "hasVariants":Z
    iput v11, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->pendingPrepareCount:I

    .line 541
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v0

    .line 543
    .local v7, "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    if-eqz v16, :cond_1

    .line 544
    iget-object v3, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->muxedAudioFormat:Landroidx/media3/common/Format;

    iget-object v4, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->muxedCaptionFormats:Ljava/util/List;

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move-wide/from16 v5, p1

    move-object/from16 v17, v7

    .end local v7    # "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    .local v17, "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    invoke-direct/range {v0 .. v8}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->buildAndPrepareMainSampleStreamWrapper(Ljava/util/List;Ljava/util/List;Landroidx/media3/common/Format;Ljava/util/List;JLjava/util/List;Ljava/util/Map;)V

    goto :goto_1

    .line 543
    .end local v17    # "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    .restart local v7    # "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    :cond_1
    move-object/from16 v17, v7

    .line 556
    .end local v7    # "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    .restart local v17    # "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    :goto_1
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object v3, v13

    move-object/from16 v4, v17

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->buildAndPrepareAudioSampleStreamWrappers(JLjava/util/List;Ljava/util/List;Ljava/util/Map;)V

    .line 559
    invoke-virtual/range {v17 .. v17}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->audioVideoSampleStreamWrapperCount:I

    .line 561
    move-object/from16 v0, p0

    move-object v3, v14

    invoke-direct/range {v0 .. v5}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->buildAndPrepareSubtitleSampleStreamWrappers(JLjava/util/List;Ljava/util/List;Ljava/util/Map;)V

    .line 564
    new-array v0, v11, [Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    move-object/from16 v1, v17

    .end local v17    # "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    .local v1, "sampleStreamWrappers":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    iput-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 565
    iget-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v0, v0

    iput v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->pendingPrepareCount:I

    .line 567
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    iget v2, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->audioVideoSampleStreamWrapperCount:I

    if-ge v0, v2, :cond_2

    .line 568
    iget-object v2, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    aget-object v2, v2, v0

    invoke-virtual {v2, v15}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setIsPrimaryTimestampSource(Z)V

    .line 567
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 570
    .end local v0    # "i":I
    :cond_2
    iget-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v2, v0

    :goto_3
    if-ge v11, v2, :cond_3

    aget-object v3, v0, v11

    .line 571
    .local v3, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->continuePreparing()V

    .line 570
    .end local v3    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 574
    :cond_3
    iget-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    iput-object v0, v9, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 575
    return-void
.end method

.method private buildAndPrepareSubtitleSampleStreamWrappers(JLjava/util/List;Ljava/util/List;Ljava/util/Map;)V
    .locals 18
    .param p1, "positionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroidx/media3/common/DrmInitData;",
            ">;)V"
        }
    .end annotation

    .line 825
    .local p3, "subtitleRedundantGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local p4, "sampleStreamWrappers":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    .local p5, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroidx/media3/common/DrmInitData;>;"
    move-object/from16 v0, p3

    new-instance v1, Ljava/util/ArrayList;

    .line 826
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 827
    .local v1, "scratchRedundantGroups":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    new-instance v2, Ljava/util/ArrayList;

    .line 828
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 829
    .local v2, "scratchRedundantGroupFormats":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/Format;>;"
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 830
    .local v3, "alreadyGroupedNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 831
    .local v4, "renditionByNameIndex":I
    :goto_0
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 833
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v5, v5, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->name:Ljava/lang/String;

    invoke-static {v5}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 834
    .local v5, "name":Ljava/lang/String;
    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 836
    move-object/from16 v12, p0

    move-object/from16 v8, p4

    goto/16 :goto_3

    .line 839
    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 840
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 842
    const/4 v6, 0x0

    .line 843
    .local v6, "redundantGroupIndex":I
    :goto_1
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 845
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v7, v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v7, v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->name:Ljava/lang/String;

    invoke-static {v5, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 846
    nop

    .line 847
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 848
    .local v7, "subtitleRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 849
    iget-object v8, v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v8, v8, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->format:Landroidx/media3/common/Format;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 844
    .end local v7    # "subtitleRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 853
    .end local v6    # "redundantGroupIndex":I
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "subtitle:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 854
    .local v6, "sampleStreamWrapperUid":Ljava/lang/String;
    const/4 v15, 0x0

    new-array v7, v15, [Landroidx/media3/common/Format;

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    move-object v14, v7

    check-cast v14, [Landroidx/media3/common/Format;

    .line 855
    .local v14, "originalSubtitleFormats":[Landroidx/media3/common/Format;
    new-array v7, v15, [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 859
    invoke-static {v7}, Landroidx/media3/common/util/Util;->castNonNullTypeArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 862
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v13

    .line 856
    const/4 v9, 0x3

    const/4 v12, 0x0

    move-object/from16 v7, p0

    move-object v8, v6

    move-object v11, v14

    move-object/from16 v17, v14

    .end local v14    # "originalSubtitleFormats":[Landroidx/media3/common/Format;
    .local v17, "originalSubtitleFormats":[Landroidx/media3/common/Format;
    move-object/from16 v14, p5

    move v0, v15

    move-wide/from16 v15, p1

    invoke-direct/range {v7 .. v16}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->buildSampleStreamWrapper(Ljava/lang/String;I[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;[Landroidx/media3/common/Format;Landroidx/media3/common/Format;Ljava/util/List;Ljava/util/Map;J)Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    move-result-object v7

    .line 865
    .local v7, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    move-object/from16 v8, p4

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 867
    move-object/from16 v9, v17

    .end local v17    # "originalSubtitleFormats":[Landroidx/media3/common/Format;
    .local v9, "originalSubtitleFormats":[Landroidx/media3/common/Format;
    array-length v10, v9

    new-array v10, v10, [Landroidx/media3/common/Format;

    .line 868
    .local v10, "outputTextFormats":[Landroidx/media3/common/Format;
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_2
    array-length v12, v10

    if-ge v11, v12, :cond_3

    .line 869
    move-object/from16 v12, p0

    iget-object v13, v12, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    aget-object v14, v9, v11

    invoke-interface {v13, v14}, Landroidx/media3/exoplayer/hls/HlsExtractorFactory;->getOutputTextFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;

    move-result-object v13

    aput-object v13, v10, v11

    .line 868
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_3
    move-object/from16 v12, p0

    .line 871
    .end local v11    # "i":I
    const/4 v11, 0x1

    new-array v11, v11, [Landroidx/media3/common/TrackGroup;

    new-instance v13, Landroidx/media3/common/TrackGroup;

    invoke-direct {v13, v6, v10}, Landroidx/media3/common/TrackGroup;-><init>(Ljava/lang/String;[Landroidx/media3/common/Format;)V

    aput-object v13, v11, v0

    new-array v13, v0, [I

    invoke-virtual {v7, v11, v0, v13}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->prepareWithMultivariantPlaylistInfo([Landroidx/media3/common/TrackGroup;I[I)V

    .line 832
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "sampleStreamWrapperUid":Ljava/lang/String;
    .end local v7    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v9    # "originalSubtitleFormats":[Landroidx/media3/common/Format;
    .end local v10    # "outputTextFormats":[Landroidx/media3/common/Format;
    :goto_3
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p3

    goto/16 :goto_0

    .line 831
    :cond_4
    move-object/from16 v12, p0

    move-object/from16 v8, p4

    .line 875
    .end local v4    # "renditionByNameIndex":I
    return-void
.end method

.method private buildSampleStreamWrapper(Ljava/lang/String;I[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;[Landroidx/media3/common/Format;Landroidx/media3/common/Format;Ljava/util/List;Ljava/util/Map;J)Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .locals 18
    .param p1, "uid"    # Ljava/lang/String;
    .param p2, "trackType"    # I
    .param p3, "redundantGroups"    # [Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .param p4, "playlistFormats"    # [Landroidx/media3/common/Format;
    .param p5, "muxedAudioFormat"    # Landroidx/media3/common/Format;
    .param p8, "positionUs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            "[",
            "Landroidx/media3/common/Format;",
            "Landroidx/media3/common/Format;",
            "Ljava/util/List<",
            "Landroidx/media3/common/Format;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroidx/media3/common/DrmInitData;",
            ">;J)",
            "Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;"
        }
    .end annotation

    .line 886
    .local p6, "muxedCaptionFormats":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Format;>;"
    .local p7, "overridingDrmInitData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroidx/media3/common/DrmInitData;>;"
    move-object/from16 v0, p0

    new-instance v14, Landroidx/media3/exoplayer/hls/HlsChunkSource;

    iget-object v2, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->extractorFactory:Landroidx/media3/exoplayer/hls/HlsExtractorFactory;

    iget-object v3, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    iget-object v6, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->dataSourceFactory:Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;

    iget-object v7, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->mediaTransferListener:Landroidx/media3/datasource/TransferListener;

    iget-object v8, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

    iget-wide v9, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->timestampAdjusterInitializationTimeoutMs:J

    iget-object v12, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;

    iget-object v13, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->cmcdConfiguration:Landroidx/media3/exoplayer/upstream/CmcdConfiguration;

    move-object v1, v14

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v11, p6

    invoke-direct/range {v1 .. v13}, Landroidx/media3/exoplayer/hls/HlsChunkSource;-><init>(Landroidx/media3/exoplayer/hls/HlsExtractorFactory;Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;[Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;[Landroidx/media3/common/Format;Landroidx/media3/exoplayer/hls/HlsDataSourceFactory;Landroidx/media3/datasource/TransferListener;Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;JLjava/util/List;Landroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/exoplayer/upstream/CmcdConfiguration;)V

    move-object v5, v14

    .line 899
    .local v5, "defaultChunkSource":Landroidx/media3/exoplayer/hls/HlsChunkSource;
    new-instance v17, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    iget-object v4, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrapperCallback:Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper$Callback;

    iget-object v7, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->allocator:Landroidx/media3/exoplayer/upstream/Allocator;

    iget-object v11, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->drmSessionManager:Landroidx/media3/exoplayer/drm/DrmSessionManager;

    iget-object v12, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->drmEventDispatcher:Landroidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher;

    iget-object v13, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->loadErrorHandlingPolicy:Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;

    iget-object v14, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->eventDispatcher:Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    iget v15, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->metadataType:I

    .line 914
    iget-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->downloadExecutorSupplier:Lcom/google/common/base/Supplier;

    if-eqz v1, :cond_0

    iget-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->downloadExecutorSupplier:Lcom/google/common/base/Supplier;

    invoke-interface {v1}, Lcom/google/common/base/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/util/ReleasableExecutor;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object/from16 v16, v1

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v6, p7

    move-wide/from16 v8, p8

    move-object/from16 v10, p5

    invoke-direct/range {v1 .. v16}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;-><init>(Ljava/lang/String;ILandroidx/media3/exoplayer/hls/HlsSampleStreamWrapper$Callback;Landroidx/media3/exoplayer/hls/HlsChunkSource;Ljava/util/Map;Landroidx/media3/exoplayer/upstream/Allocator;JLandroidx/media3/common/Format;Landroidx/media3/exoplayer/drm/DrmSessionManager;Landroidx/media3/exoplayer/drm/DrmSessionEventListener$EventDispatcher;Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;ILandroidx/media3/exoplayer/util/ReleasableExecutor;)V

    .line 915
    .local v1, "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    iget-wide v2, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->endPositionUs:J

    invoke-virtual {v1, v2, v3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setEndPositionUs(J)V

    .line 916
    return-object v1
.end method

.method private static deriveAudioFormat(Landroidx/media3/common/Format;Landroidx/media3/common/Format;Z)Landroidx/media3/common/Format;
    .locals 13
    .param p0, "variantFormat"    # Landroidx/media3/common/Format;
    .param p1, "mediaTagFormat"    # Landroidx/media3/common/Format;
    .param p2, "isPrimaryTrackInVariant"    # Z

    .line 971
    const/4 v0, -0x1

    .line 972
    .local v0, "channelCount":I
    const/4 v1, 0x0

    .line 973
    .local v1, "selectionFlags":I
    const/4 v2, 0x0

    .line 974
    .local v2, "roleFlags":I
    const/4 v3, 0x0

    .line 975
    .local v3, "language":Ljava/lang/String;
    const/4 v4, 0x0

    .line 976
    .local v4, "label":Ljava/lang/String;
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v5

    .line 977
    .local v5, "labels":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Label;>;"
    if-eqz p1, :cond_0

    .line 978
    iget-object v6, p1, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    .line 979
    .local v6, "codecs":Ljava/lang/String;
    iget-object v7, p1, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    .line 980
    .local v7, "metadata":Landroidx/media3/common/Metadata;
    iget v0, p1, Landroidx/media3/common/Format;->channelCount:I

    .line 981
    iget v1, p1, Landroidx/media3/common/Format;->selectionFlags:I

    .line 982
    iget v2, p1, Landroidx/media3/common/Format;->roleFlags:I

    .line 983
    iget-object v3, p1, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    .line 984
    iget-object v4, p1, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    .line 985
    iget-object v5, p1, Landroidx/media3/common/Format;->labels:Ljava/util/List;

    goto :goto_0

    .line 987
    .end local v6    # "codecs":Ljava/lang/String;
    .end local v7    # "metadata":Landroidx/media3/common/Metadata;
    :cond_0
    iget-object v6, p0, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 988
    .restart local v6    # "codecs":Ljava/lang/String;
    iget-object v7, p0, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    .line 989
    .restart local v7    # "metadata":Landroidx/media3/common/Metadata;
    if-eqz p2, :cond_1

    .line 990
    iget v0, p0, Landroidx/media3/common/Format;->channelCount:I

    .line 991
    iget v1, p0, Landroidx/media3/common/Format;->selectionFlags:I

    .line 992
    iget v2, p0, Landroidx/media3/common/Format;->roleFlags:I

    .line 993
    iget-object v3, p0, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    .line 994
    iget-object v4, p0, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    .line 995
    iget-object v5, p0, Landroidx/media3/common/Format;->labels:Ljava/util/List;

    .line 998
    :cond_1
    :goto_0
    invoke-static {v6}, Landroidx/media3/common/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 999
    .local v8, "sampleMimeType":Ljava/lang/String;
    const/4 v9, -0x1

    if-eqz p2, :cond_2

    iget v10, p0, Landroidx/media3/common/Format;->averageBitrate:I

    goto :goto_1

    :cond_2
    move v10, v9

    .line 1000
    .local v10, "averageBitrate":I
    :goto_1
    if-eqz p2, :cond_3

    iget v9, p0, Landroidx/media3/common/Format;->peakBitrate:I

    .line 1001
    .local v9, "peakBitrate":I
    :cond_3
    new-instance v11, Landroidx/media3/common/Format$Builder;

    invoke-direct {v11}, Landroidx/media3/common/Format$Builder;-><init>()V

    iget-object v12, p0, Landroidx/media3/common/Format;->id:Ljava/lang/String;

    .line 1002
    invoke-virtual {v11, v12}, Landroidx/media3/common/Format$Builder;->setId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1003
    invoke-virtual {v11, v4}, Landroidx/media3/common/Format$Builder;->setLabel(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1004
    invoke-virtual {v11, v5}, Landroidx/media3/common/Format$Builder;->setLabels(Ljava/util/List;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    iget-object v12, p0, Landroidx/media3/common/Format;->containerMimeType:Ljava/lang/String;

    .line 1005
    invoke-virtual {v11, v12}, Landroidx/media3/common/Format$Builder;->setContainerMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1006
    invoke-virtual {v11, v8}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1007
    invoke-virtual {v11, v6}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1008
    invoke-virtual {v11, v7}, Landroidx/media3/common/Format$Builder;->setMetadata(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1009
    invoke-virtual {v11, v10}, Landroidx/media3/common/Format$Builder;->setAverageBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1010
    invoke-virtual {v11, v9}, Landroidx/media3/common/Format$Builder;->setPeakBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1011
    invoke-virtual {v11, v0}, Landroidx/media3/common/Format$Builder;->setChannelCount(I)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1012
    invoke-virtual {v11, v1}, Landroidx/media3/common/Format$Builder;->setSelectionFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1013
    invoke-virtual {v11, v2}, Landroidx/media3/common/Format$Builder;->setRoleFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1014
    invoke-virtual {v11, v3}, Landroidx/media3/common/Format$Builder;->setLanguage(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v11

    .line 1015
    invoke-virtual {v11}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v11

    .line 1001
    return-object v11
.end method

.method private static deriveOverridingDrmInitData(Ljava/util/List;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/common/DrmInitData;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroidx/media3/common/DrmInitData;",
            ">;"
        }
    .end annotation

    .line 921
    .local p0, "sessionKeyDrmInitData":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/DrmInitData;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 922
    .local v0, "mutableSessionKeyDrmInitData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/DrmInitData;>;"
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 923
    .local v1, "drmInitDataBySchemeType":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroidx/media3/common/DrmInitData;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 924
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/DrmInitData;

    .line 925
    .local v3, "drmInitData":Landroidx/media3/common/DrmInitData;
    iget-object v4, v3, Landroidx/media3/common/DrmInitData;->schemeType:Ljava/lang/String;

    .line 930
    .local v4, "scheme":Ljava/lang/String;
    add-int/lit8 v5, v2, 0x1

    .line 931
    .local v5, "j":I
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 932
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/common/DrmInitData;

    .line 933
    .local v6, "nextDrmInitData":Landroidx/media3/common/DrmInitData;
    iget-object v7, v6, Landroidx/media3/common/DrmInitData;->schemeType:Ljava/lang/String;

    invoke-static {v7, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 934
    invoke-virtual {v3, v6}, Landroidx/media3/common/DrmInitData;->merge(Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/DrmInitData;

    move-result-object v3

    .line 935
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 937
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 939
    .end local v6    # "nextDrmInitData":Landroidx/media3/common/DrmInitData;
    :goto_2
    goto :goto_1

    .line 940
    :cond_1
    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 923
    .end local v3    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .end local v4    # "scheme":Ljava/lang/String;
    .end local v5    # "j":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 942
    .end local v2    # "i":I
    :cond_2
    return-object v1
.end method

.method private static deriveVideoFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;
    .locals 4
    .param p0, "variantFormat"    # Landroidx/media3/common/Format;

    .line 946
    iget-object v0, p0, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->getCodecsOfType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 947
    .local v0, "codecs":Ljava/lang/String;
    invoke-static {v0}, Landroidx/media3/common/MimeTypes;->getMediaMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 948
    .local v1, "sampleMimeType":Ljava/lang/String;
    new-instance v2, Landroidx/media3/common/Format$Builder;

    invoke-direct {v2}, Landroidx/media3/common/Format$Builder;-><init>()V

    iget-object v3, p0, Landroidx/media3/common/Format;->id:Ljava/lang/String;

    .line 949
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setId(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/common/Format;->label:Ljava/lang/String;

    .line 950
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setLabel(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/common/Format;->labels:Ljava/util/List;

    .line 951
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setLabels(Ljava/util/List;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/common/Format;->containerMimeType:Ljava/lang/String;

    .line 952
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setContainerMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 953
    invoke-virtual {v2, v1}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 954
    invoke-virtual {v2, v0}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    .line 955
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setMetadata(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget v3, p0, Landroidx/media3/common/Format;->averageBitrate:I

    .line 956
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setAverageBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget v3, p0, Landroidx/media3/common/Format;->peakBitrate:I

    .line 957
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setPeakBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget v3, p0, Landroidx/media3/common/Format;->width:I

    .line 958
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget v3, p0, Landroidx/media3/common/Format;->height:I

    .line 959
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget v3, p0, Landroidx/media3/common/Format;->frameRate:F

    .line 960
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setFrameRate(F)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget v3, p0, Landroidx/media3/common/Format;->selectionFlags:I

    .line 961
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setSelectionFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget v3, p0, Landroidx/media3/common/Format;->roleFlags:I

    .line 962
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setRoleFlags(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    iget-object v3, p0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    .line 963
    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 964
    invoke-virtual {v2}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v2

    .line 948
    return-object v2
.end method

.method static synthetic lambda$selectTracks$0(Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;)Ljava/util/List;
    .locals 1
    .param p0, "sampleStreamWrapper"    # Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 414
    invoke-virtual {p0}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/exoplayer/source/TrackGroupArray;->getTrackTypes()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public continueLoading(Landroidx/media3/exoplayer/LoadingInfo;)Z
    .locals 5
    .param p1, "loadingInfo"    # Landroidx/media3/exoplayer/LoadingInfo;

    .line 432
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->trackGroups:Landroidx/media3/exoplayer/source/TrackGroupArray;

    if-nez v0, :cond_1

    .line 434
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 435
    .local v4, "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v4}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->continuePreparing()V

    .line 434
    .end local v4    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 437
    :cond_0
    return v2

    .line 439
    :cond_1
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/source/SequenceableLoader;->continueLoading(Landroidx/media3/exoplayer/LoadingInfo;)Z

    move-result v0

    return v0
.end method

.method public discardBuffer(JZ)V
    .locals 4
    .param p1, "positionUs"    # J
    .param p3, "toKeyframe"    # Z

    .line 420
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 421
    .local v3, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->discardBuffer(JZ)V

    .line 420
    .end local v3    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 423
    :cond_0
    return-void
.end method

.method public getAdjustedSeekPositionUs(JLandroidx/media3/exoplayer/SeekParameters;)J
    .locals 7
    .param p1, "positionUs"    # J
    .param p3, "seekParameters"    # Landroidx/media3/exoplayer/SeekParameters;

    .line 481
    move-wide v0, p1

    .line 482
    .local v0, "seekTargetUs":J
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 483
    .local v5, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v5}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->isVideoSampleStream()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 484
    invoke-virtual {v5, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getAdjustedSeekPositionUs(JLandroidx/media3/exoplayer/SeekParameters;)J

    move-result-wide v0

    .line 485
    goto :goto_1

    .line 482
    .end local v5    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 488
    :cond_1
    :goto_1
    return-wide v0
.end method

.method public getBufferedPositionUs()J
    .locals 2

    .line 460
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SequenceableLoader;->getBufferedPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .locals 2

    .line 450
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SequenceableLoader;->getNextLoadPositionUs()J

    move-result-wide v0

    return-wide v0
.end method

.method public getStreamKeys(Ljava/util/List;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/media3/common/StreamKey;",
            ">;"
        }
    .end annotation

    .line 213
    .local p1, "trackSelections":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;>;"
    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    .line 214
    invoke-interface {v1}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->getMultivariantPlaylist()Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 215
    .local v1, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    iget-object v2, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->variants:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    .line 216
    .local v2, "hasVariants":Z
    const/4 v4, 0x0

    if-eqz v2, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    .line 220
    .local v5, "audioWrapperOffset":I
    :goto_0
    if-eqz v2, :cond_1

    .line 221
    iget-object v6, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    aget-object v6, v6, v4

    .line 222
    .local v6, "mainWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v6}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;

    move-result-object v7

    .local v7, "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    goto :goto_1

    .line 224
    .end local v6    # "mainWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :cond_1
    const/4 v6, 0x0

    .line 225
    .restart local v6    # "mainWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    const/4 v7, 0x0

    .line 228
    .restart local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :goto_1
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 229
    .local v8, "streamKeys":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/StreamKey;>;"
    const/4 v9, 0x0

    .line 230
    .local v9, "needsPrimaryTrackGroupSelection":Z
    const/4 v10, 0x0

    .line 231
    .local v10, "hasPrimaryTrackGroupSelection":Z
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 232
    .local v12, "trackSelection":Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    invoke-interface {v12}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v13

    .line 234
    .local v13, "trackSelectionGroup":Landroidx/media3/common/TrackGroup;
    const/4 v14, -0x1

    if-eqz v7, :cond_2

    .line 235
    invoke-virtual {v7, v13}, Landroidx/media3/exoplayer/source/TrackGroupArray;->indexOf(Landroidx/media3/common/TrackGroup;)I

    move-result v15

    goto :goto_3

    .line 236
    :cond_2
    move v15, v14

    :goto_3
    nop

    .line 237
    .local v15, "mainWrapperTrackGroupIndex":I
    if-eq v15, v14, :cond_6

    .line 238
    invoke-virtual {v6}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getPrimaryTrackGroupIndex()I

    move-result v14

    if-ne v15, v14, :cond_5

    .line 240
    const/4 v10, 0x1

    .line 241
    nop

    .line 242
    invoke-virtual {v6}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getRedundantGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v14

    .line 243
    .local v14, "mainWrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    const/16 v16, 0x0

    move/from16 v3, v16

    .local v3, "i":I
    :goto_4
    invoke-interface {v12}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 244
    nop

    .line 245
    invoke-interface {v12, v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getIndexInTrackGroup(I)I

    move-result v4

    invoke-virtual {v14, v4}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 247
    .local v4, "mainWrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v4}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getIndicesInMultivariantPlaylist()Lcom/google/common/collect/ImmutableList;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v17

    :goto_5
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_3

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    move-object/from16 v19, v1

    .end local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .local v19, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 248
    .local v1, "variantUrlIndexInMultivariantPlaylist":I
    move-object/from16 v18, v4

    .end local v4    # "mainWrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .local v18, "mainWrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    new-instance v4, Landroidx/media3/common/StreamKey;

    move-object/from16 v20, v7

    const/4 v7, 0x0

    .end local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .local v20, "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    invoke-direct {v4, v7, v1}, Landroidx/media3/common/StreamKey;-><init>(II)V

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    .end local v1    # "variantUrlIndexInMultivariantPlaylist":I
    move-object/from16 v4, v18

    move-object/from16 v1, v19

    move-object/from16 v7, v20

    goto :goto_5

    .line 247
    .end local v18    # "mainWrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .end local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .local v1, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v4    # "mainWrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .restart local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :cond_3
    move-object/from16 v19, v1

    move-object/from16 v18, v4

    move-object/from16 v20, v7

    .line 243
    .end local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v4    # "mainWrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .end local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x0

    goto :goto_4

    .end local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :cond_4
    move-object/from16 v19, v1

    move-object/from16 v20, v7

    .line 254
    .end local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v3    # "i":I
    .end local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .end local v14    # "mainWrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .restart local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    goto/16 :goto_a

    .line 256
    .end local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :cond_5
    move-object/from16 v19, v1

    move-object/from16 v20, v7

    .end local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    const/4 v1, 0x1

    move v9, v1

    .end local v9    # "needsPrimaryTrackGroupSelection":Z
    .local v1, "needsPrimaryTrackGroupSelection":Z
    goto/16 :goto_a

    .line 260
    .end local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .local v1, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v9    # "needsPrimaryTrackGroupSelection":Z
    :cond_6
    move-object/from16 v19, v1

    move-object/from16 v20, v7

    .end local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    move v1, v5

    .local v1, "i":I
    :goto_6
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v3, v3

    if-ge v1, v3, :cond_c

    .line 261
    iget-object v3, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    aget-object v3, v3, v1

    .line 262
    .local v3, "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    iget-object v4, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    aget-object v4, v4, v1

    invoke-virtual {v4}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;

    move-result-object v4

    .line 263
    .local v4, "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    invoke-virtual {v4, v13}, Landroidx/media3/exoplayer/source/TrackGroupArray;->indexOf(Landroidx/media3/common/TrackGroup;)I

    move-result v7

    .line 264
    .local v7, "selectedTrackGroupIndex":I
    if-eq v7, v14, :cond_b

    .line 265
    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getPrimaryTrackGroupIndex()I

    move-result v14

    if-ne v7, v14, :cond_a

    .line 268
    invoke-virtual {v4, v7}, Landroidx/media3/exoplayer/source/TrackGroupArray;->get(I)Landroidx/media3/common/TrackGroup;

    move-result-object v14

    iget v14, v14, Landroidx/media3/common/TrackGroup;->type:I

    const/4 v0, 0x1

    if-ne v14, v0, :cond_7

    .line 269
    move v14, v0

    goto :goto_7

    .line 270
    :cond_7
    const/4 v14, 0x2

    :goto_7
    nop

    .line 271
    .local v14, "groupIndexType":I
    nop

    .line 272
    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getRedundantGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    .line 273
    .local v0, "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    const/16 v17, 0x0

    move-object/from16 v18, v3

    move/from16 v3, v17

    .local v3, "trackIndex":I
    .local v18, "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    :goto_8
    move-object/from16 v17, v4

    .end local v4    # "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .local v17, "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    invoke-interface {v12}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->length()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 274
    nop

    .line 275
    invoke-interface {v12, v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getIndexInTrackGroup(I)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 277
    .local v4, "wrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v4}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getIndicesInMultivariantPlaylist()Lcom/google/common/collect/ImmutableList;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v21

    :goto_9
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_8

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Integer;

    move-object/from16 v23, v0

    .end local v0    # "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local v23, "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 278
    .local v0, "renditionUrlIndexInMultivariantPlaylist":I
    move-object/from16 v22, v4

    .end local v4    # "wrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .local v22, "wrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    new-instance v4, Landroidx/media3/common/StreamKey;

    invoke-direct {v4, v14, v0}, Landroidx/media3/common/StreamKey;-><init>(II)V

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 280
    .end local v0    # "renditionUrlIndexInMultivariantPlaylist":I
    move-object/from16 v4, v22

    move-object/from16 v0, v23

    goto :goto_9

    .line 277
    .end local v22    # "wrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .end local v23    # "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local v0, "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .restart local v4    # "wrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_8
    move-object/from16 v23, v0

    move-object/from16 v22, v4

    .line 273
    .end local v0    # "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .end local v4    # "wrapperSelectedRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .restart local v23    # "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v4, v17

    goto :goto_8

    .end local v23    # "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .restart local v0    # "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    :cond_9
    move-object/from16 v23, v0

    .line 282
    .end local v0    # "wrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .end local v3    # "trackIndex":I
    .end local v14    # "groupIndexType":I
    goto :goto_a

    .line 265
    .end local v17    # "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .end local v18    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .local v3, "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .local v4, "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :cond_a
    move-object/from16 v18, v3

    move-object/from16 v17, v4

    .end local v3    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v4    # "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v17    # "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v18    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    goto :goto_a

    .line 264
    .end local v17    # "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .end local v18    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v3    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v4    # "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :cond_b
    move-object/from16 v18, v3

    move-object/from16 v17, v4

    .line 260
    .end local v3    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v4    # "wrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .end local v7    # "selectedTrackGroupIndex":I
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 287
    .end local v1    # "i":I
    .end local v12    # "trackSelection":Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    .end local v13    # "trackSelectionGroup":Landroidx/media3/common/TrackGroup;
    .end local v15    # "mainWrapperTrackGroupIndex":I
    :cond_c
    :goto_a
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v7, v20

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto/16 :goto_2

    .line 288
    .end local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .local v1, "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .local v7, "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    :cond_d
    move-object/from16 v19, v1

    move-object/from16 v20, v7

    .end local v1    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .end local v7    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    .restart local v19    # "multivariantPlaylist":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;
    .restart local v20    # "mainWrapperTrackGroups":Landroidx/media3/exoplayer/source/TrackGroupArray;
    if-eqz v2, :cond_10

    if-eqz v9, :cond_10

    if-nez v10, :cond_10

    .line 291
    nop

    .line 292
    invoke-virtual {v6}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getRedundantGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    .line 293
    .local v0, "mainWrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    const/4 v1, 0x0

    .line 294
    .local v1, "lowestBitrateRedundantGroupIndex":I
    nop

    .line 295
    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v3, v3, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->format:Landroidx/media3/common/Format;

    iget v3, v3, Landroidx/media3/common/Format;->bitrate:I

    .line 296
    .local v3, "lowestBitrate":I
    const/4 v4, 0x1

    .local v4, "i":I
    :goto_b
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v7

    if-ge v4, v7, :cond_f

    .line 297
    invoke-virtual {v0, v4}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    iget-object v7, v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->groupKey:Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v7, v7, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;->format:Landroidx/media3/common/Format;

    iget v7, v7, Landroidx/media3/common/Format;->bitrate:I

    .line 298
    .local v7, "variantBitrate":I
    if-ge v7, v3, :cond_e

    .line 299
    move v3, v7

    .line 300
    move v1, v4

    .line 296
    .end local v7    # "variantBitrate":I
    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 303
    .end local v4    # "i":I
    :cond_f
    nop

    .line 304
    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 306
    .local v4, "mainWrapperRedundantGroupWithLowestBitrate":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v4}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getIndicesInMultivariantPlaylist()Lcom/google/common/collect/ImmutableList;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v7

    :goto_c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 307
    .local v11, "variantUrlIndexInMultivariantPlaylist":I
    new-instance v12, Landroidx/media3/common/StreamKey;

    const/4 v13, 0x0

    invoke-direct {v12, v13, v11}, Landroidx/media3/common/StreamKey;-><init>(II)V

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 311
    .end local v11    # "variantUrlIndexInMultivariantPlaylist":I
    goto :goto_c

    .line 313
    .end local v0    # "mainWrapperRedundantGroups":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .end local v1    # "lowestBitrateRedundantGroupIndex":I
    .end local v3    # "lowestBitrate":I
    .end local v4    # "mainWrapperRedundantGroupWithLowestBitrate":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_10
    return-object v8
.end method

.method public getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;
    .locals 1

    .line 204
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->trackGroups:Landroidx/media3/exoplayer/source/TrackGroupArray;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/source/TrackGroupArray;

    return-object v0
.end method

.method public isLoading()Z
    .locals 1

    .line 445
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/SequenceableLoader;->isLoading()Z

    move-result v0

    return v0
.end method

.method public maybeThrowPrepareError()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 197
    .local v3, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->maybeThrowPrepareError()V

    .line 196
    .end local v3    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 199
    :cond_0
    return-void
.end method

.method public onPlaylistChanged()V
    .locals 4

    .line 506
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 507
    .local v3, "streamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->onPlaylistUpdated()V

    .line 506
    .end local v3    # "streamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 509
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->mediaPeriodCallback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    invoke-interface {v0, p0}, Landroidx/media3/exoplayer/source/MediaPeriod$Callback;->onContinueLoadingRequested(Landroidx/media3/exoplayer/source/SequenceableLoader;)V

    .line 510
    return-void
.end method

.method public onPlaylistError(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo;Z)Z
    .locals 6
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "loadErrorInfo"    # Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo;
    .param p3, "forceRetry"    # Z

    .line 515
    const/4 v0, 0x0

    .line 516
    .local v0, "exclusionSucceeded":Z
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 517
    .local v4, "streamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v4, p1, p2, p3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->onPlaylistError(Landroid/net/Uri;Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy$LoadErrorInfo;Z)Z

    move-result v5

    or-int/2addr v0, v5

    .line 516
    .end local v4    # "streamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 519
    :cond_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->mediaPeriodCallback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    invoke-interface {v1, p0}, Landroidx/media3/exoplayer/source/MediaPeriod$Callback;->onContinueLoadingRequested(Landroidx/media3/exoplayer/source/SequenceableLoader;)V

    .line 520
    return v0
.end method

.method public prepare(Landroidx/media3/exoplayer/source/MediaPeriod$Callback;J)V
    .locals 1
    .param p1, "callback"    # Landroidx/media3/exoplayer/source/MediaPeriod$Callback;
    .param p2, "positionUs"    # J

    .line 189
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->mediaPeriodCallback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    .line 190
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->addListener(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker$PlaylistEventListener;)V

    .line 191
    invoke-direct {p0, p2, p3}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->buildAndPrepareSampleStreamWrappers(J)V

    .line 192
    return-void
.end method

.method public readDiscontinuity()J
    .locals 2

    .line 455
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public reevaluateBuffer(J)V
    .locals 1
    .param p1, "positionUs"    # J

    .line 427
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/source/SequenceableLoader;->reevaluateBuffer(J)V

    .line 428
    return-void
.end method

.method public release()V
    .locals 4

    .line 180
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->playlistTracker:Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;

    invoke-interface {v0, p0}, Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker;->removeListener(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistTracker$PlaylistEventListener;)V

    .line 181
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 182
    .local v3, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->release()V

    .line 181
    .end local v3    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 184
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->mediaPeriodCallback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    .line 185
    return-void
.end method

.method public seekToUs(J)J
    .locals 3
    .param p1, "positionUs"    # J

    .line 465
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v0, v0

    if-lez v0, :cond_1

    .line 468
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1, p2, v1}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->seekToUs(JZ)Z

    move-result v0

    .line 469
    .local v0, "forceReset":Z
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 470
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1, p2, v0}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->seekToUs(JZ)Z

    .line 469
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 472
    .end local v1    # "i":I
    :cond_0
    if-eqz v0, :cond_1

    .line 473
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

    invoke-virtual {v1}, Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;->reset()V

    .line 476
    .end local v0    # "forceReset":Z
    :cond_1
    return-wide p1
.end method

.method public selectTracks([Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;[Z[Landroidx/media3/exoplayer/source/SampleStream;[ZJ)J
    .locals 20
    .param p1, "selections"    # [Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    .param p2, "mayRetainStreamFlags"    # [Z
    .param p3, "streams"    # [Landroidx/media3/exoplayer/source/SampleStream;
    .param p4, "streamResetFlags"    # [Z
    .param p5, "positionUs"    # J

    .line 324
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    array-length v3, v1

    new-array v3, v3, [I

    .line 325
    .local v3, "streamChildIndices":[I
    array-length v4, v1

    new-array v4, v4, [I

    .line 326
    .local v4, "selectionChildIndices":[I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    array-length v6, v1

    if-ge v5, v6, :cond_3

    .line 327
    nop

    .line 328
    aget-object v6, v2, v5

    const/4 v7, -0x1

    if-nez v6, :cond_0

    move v6, v7

    goto :goto_1

    :cond_0
    iget-object v6, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    aget-object v8, v2, v5

    invoke-virtual {v6, v8}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_1
    aput v6, v3, v5

    .line 329
    aput v7, v4, v5

    .line 330
    aget-object v6, v1, v5

    if-eqz v6, :cond_2

    .line 331
    aget-object v6, v1, v5

    invoke-interface {v6}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getTrackGroup()Landroidx/media3/common/TrackGroup;

    move-result-object v6

    .line 332
    .local v6, "trackGroup":Landroidx/media3/common/TrackGroup;
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_2
    iget-object v9, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v9, v9

    if-ge v8, v9, :cond_2

    .line 333
    iget-object v9, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    aget-object v9, v9, v8

    invoke-virtual {v9}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroidx/media3/exoplayer/source/TrackGroupArray;->indexOf(Landroidx/media3/common/TrackGroup;)I

    move-result v9

    if-eq v9, v7, :cond_1

    .line 334
    aput v8, v4, v5

    .line 335
    goto :goto_3

    .line 332
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 326
    .end local v6    # "trackGroup":Landroidx/media3/common/TrackGroup;
    .end local v8    # "j":I
    :cond_2
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 341
    .end local v5    # "i":I
    :cond_3
    const/4 v5, 0x0

    .line 342
    .local v5, "forceReset":Z
    iget-object v6, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    invoke-virtual {v6}, Ljava/util/IdentityHashMap;->clear()V

    .line 344
    array-length v6, v1

    new-array v6, v6, [Landroidx/media3/exoplayer/source/SampleStream;

    .line 345
    .local v6, "newStreams":[Landroidx/media3/exoplayer/source/SampleStream;
    array-length v7, v1

    new-array v7, v7, [Landroidx/media3/exoplayer/source/SampleStream;

    .line 346
    .local v7, "childStreams":[Landroidx/media3/exoplayer/source/SampleStream;
    array-length v8, v1

    new-array v15, v8, [Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;

    .line 347
    .local v15, "childSelections":[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    const/4 v8, 0x0

    .line 348
    .local v8, "newEnabledSampleStreamWrapperCount":I
    iget-object v9, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v9, v9

    new-array v13, v9, [Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 350
    .local v13, "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    const/4 v9, 0x0

    move v14, v8

    move v12, v9

    .end local v8    # "newEnabledSampleStreamWrapperCount":I
    .local v12, "i":I
    .local v14, "newEnabledSampleStreamWrapperCount":I
    :goto_4
    iget-object v8, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v8, v8

    const/4 v11, 0x0

    if-ge v12, v8, :cond_10

    .line 351
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_5
    array-length v9, v1

    if-ge v8, v9, :cond_6

    .line 352
    aget v9, v3, v8

    const/4 v10, 0x0

    if-ne v9, v12, :cond_4

    aget-object v9, v2, v8

    goto :goto_6

    :cond_4
    move-object v9, v10

    :goto_6
    aput-object v9, v7, v8

    .line 353
    aget v9, v4, v8

    if-ne v9, v12, :cond_5

    aget-object v10, v1, v8

    :cond_5
    aput-object v10, v15, v8

    .line 351
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 355
    .end local v8    # "j":I
    :cond_6
    iget-object v8, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    aget-object v10, v8, v12

    .line 356
    .local v10, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    nop

    .line 357
    move-object v8, v10

    move-object v9, v15

    move-object v2, v10

    .end local v10    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .local v2, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    move-object/from16 v10, p2

    move-object v11, v7

    move-object/from16 v16, v2

    move v2, v12

    .end local v12    # "i":I
    .local v2, "i":I
    .local v16, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    move-object/from16 v12, p4

    move-object/from16 v17, v13

    move/from16 v18, v14

    .end local v13    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v14    # "newEnabledSampleStreamWrapperCount":I
    .local v17, "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .local v18, "newEnabledSampleStreamWrapperCount":I
    move-wide/from16 v13, p5

    move-object/from16 v19, v15

    .end local v15    # "childSelections":[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    .local v19, "childSelections":[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    move v15, v5

    invoke-virtual/range {v8 .. v15}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->selectTracks([Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;[Z[Landroidx/media3/exoplayer/source/SampleStream;[ZJZ)Z

    move-result v8

    .line 364
    .local v8, "wasReset":Z
    const/4 v9, 0x0

    .line 365
    .local v9, "wrapperEnabled":Z
    const/4 v10, 0x0

    .local v10, "j":I
    :goto_7
    array-length v11, v1

    const/4 v12, 0x1

    if-ge v10, v11, :cond_a

    .line 366
    aget-object v11, v7, v10

    .line 367
    .local v11, "childStream":Landroidx/media3/exoplayer/source/SampleStream;
    aget v13, v4, v10

    if-ne v13, v2, :cond_7

    .line 369
    invoke-static {v11}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    aput-object v11, v6, v10

    .line 371
    const/4 v9, 0x1

    .line 372
    iget-object v12, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->streamWrapperIndices:Ljava/util/IdentityHashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v11, v13}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 373
    :cond_7
    aget v13, v3, v10

    if-ne v13, v2, :cond_9

    .line 375
    if-nez v11, :cond_8

    goto :goto_8

    :cond_8
    const/4 v12, 0x0

    :goto_8
    invoke-static {v12}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 365
    .end local v11    # "childStream":Landroidx/media3/exoplayer/source/SampleStream;
    :cond_9
    :goto_9
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    .line 378
    .end local v10    # "j":I
    :cond_a
    if-eqz v9, :cond_e

    .line 379
    move-object/from16 v10, v17

    move/from16 v11, v18

    .end local v17    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v18    # "newEnabledSampleStreamWrapperCount":I
    .local v10, "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .local v11, "newEnabledSampleStreamWrapperCount":I
    aput-object v16, v10, v11

    .line 380
    add-int/lit8 v14, v11, 0x1

    .end local v11    # "newEnabledSampleStreamWrapperCount":I
    .restart local v14    # "newEnabledSampleStreamWrapperCount":I
    if-nez v11, :cond_c

    .line 384
    move-object/from16 v13, v16

    .end local v16    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .local v13, "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v13, v12}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setIsPrimaryTimestampSource(Z)V

    .line 385
    if-nez v8, :cond_b

    iget-object v11, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v11, v11

    if-eqz v11, :cond_b

    iget-object v11, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    const/4 v15, 0x0

    aget-object v11, v11, v15

    if-eq v13, v11, :cond_f

    .line 390
    :cond_b
    iget-object v11, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->timestampAdjusterProvider:Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;

    invoke-virtual {v11}, Landroidx/media3/exoplayer/hls/TimestampAdjusterProvider;->reset()V

    .line 391
    const/4 v5, 0x1

    goto :goto_b

    .line 398
    .end local v13    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v16    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    :cond_c
    move-object/from16 v13, v16

    const/4 v15, 0x0

    .end local v16    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v13    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    iget v11, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->audioVideoSampleStreamWrapperCount:I

    if-ge v2, v11, :cond_d

    move v11, v12

    goto :goto_a

    :cond_d
    move v11, v15

    :goto_a
    invoke-virtual {v13, v11}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setIsPrimaryTimestampSource(Z)V

    goto :goto_b

    .line 378
    .end local v10    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v13    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v14    # "newEnabledSampleStreamWrapperCount":I
    .restart local v16    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v17    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v18    # "newEnabledSampleStreamWrapperCount":I
    :cond_e
    move-object/from16 v13, v16

    move-object/from16 v10, v17

    move/from16 v11, v18

    .end local v16    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v17    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v18    # "newEnabledSampleStreamWrapperCount":I
    .restart local v10    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v11    # "newEnabledSampleStreamWrapperCount":I
    .restart local v13    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    move v14, v11

    .line 350
    .end local v8    # "wasReset":Z
    .end local v9    # "wrapperEnabled":Z
    .end local v11    # "newEnabledSampleStreamWrapperCount":I
    .end local v13    # "sampleStreamWrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v14    # "newEnabledSampleStreamWrapperCount":I
    :cond_f
    :goto_b
    add-int/lit8 v12, v2, 0x1

    move-object/from16 v2, p3

    move-object v13, v10

    move-object/from16 v15, v19

    .end local v2    # "i":I
    .restart local v12    # "i":I
    goto/16 :goto_4

    .end local v10    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v19    # "childSelections":[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    .local v13, "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v15    # "childSelections":[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    :cond_10
    move v2, v12

    move-object v10, v13

    move-object/from16 v19, v15

    move v15, v11

    move v11, v14

    .line 403
    .end local v12    # "i":I
    .end local v13    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .end local v14    # "newEnabledSampleStreamWrapperCount":I
    .end local v15    # "childSelections":[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    .restart local v10    # "newEnabledSampleStreamWrappers":[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    .restart local v11    # "newEnabledSampleStreamWrapperCount":I
    .restart local v19    # "childSelections":[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
    array-length v2, v6

    move-object/from16 v8, p3

    invoke-static {v6, v15, v8, v15, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 405
    nop

    .line 406
    invoke-static {v10, v11}, Landroidx/media3/common/util/Util;->nullSafeArrayCopy([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    iput-object v2, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 407
    iget-object v2, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->enabledSampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    .line 408
    invoke-static {v2}, Lcom/google/common/collect/ImmutableList;->copyOf([Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    .line 409
    .local v2, "enabledSampleStreamWrappersList":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;>;"
    iget-object v9, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoaderFactory:Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;

    new-instance v12, Landroidx/media3/exoplayer/hls/HlsMediaPeriod$$ExternalSyntheticLambda0;

    invoke-direct {v12}, Landroidx/media3/exoplayer/hls/HlsMediaPeriod$$ExternalSyntheticLambda0;-><init>()V

    .line 412
    invoke-static {v2, v12}, Lcom/google/common/collect/Lists;->transform(Ljava/util/List;Lcom/google/common/base/Function;)Ljava/util/List;

    move-result-object v12

    .line 410
    invoke-interface {v9, v2, v12}, Landroidx/media3/exoplayer/source/CompositeSequenceableLoaderFactory;->create(Ljava/util/List;Ljava/util/List;)Landroidx/media3/exoplayer/source/SequenceableLoader;

    move-result-object v9

    iput-object v9, v0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->compositeSequenceableLoader:Landroidx/media3/exoplayer/source/SequenceableLoader;

    .line 415
    return-wide p5
.end method

.method public setEndPositionUs(J)J
    .locals 4
    .param p1, "endPositionUs"    # J

    .line 493
    iput-wide p1, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->endPositionUs:J

    .line 494
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/HlsMediaPeriod;->sampleStreamWrappers:[Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 495
    .local v3, "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    invoke-virtual {v3, p1, p2}, Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;->setEndPositionUs(J)V

    .line 494
    .end local v3    # "wrapper":Landroidx/media3/exoplayer/hls/HlsSampleStreamWrapper;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 497
    :cond_0
    return-wide p1
.end method
