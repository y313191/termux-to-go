.class public final Landroidx/media3/common/Timeline$RemotableTimeline;
.super Landroidx/media3/common/Timeline;
.source "Timeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/common/Timeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RemotableTimeline"
.end annotation


# instance fields
.field private final periods:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Timeline$Period;",
            ">;"
        }
    .end annotation
.end field

.field private final shuffledWindowIndices:[I

.field private final uidToIndexMap:Lcom/google/common/collect/ImmutableMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableMap<",
            "Ljava/lang/Object;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final windowIndicesInShuffled:[I

.field private final windows:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Timeline$Window;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/common/collect/ImmutableList;Lcom/google/common/collect/ImmutableList;[I)V
    .locals 29
    .param p3, "shuffledWindowIndices"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Timeline$Window;",
            ">;",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Timeline$Period;",
            ">;[I)V"
        }
    .end annotation

    .line 1588
    .local p1, "windows":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/common/Timeline$Window;>;"
    .local p2, "periods":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<Landroidx/media3/common/Timeline$Period;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-direct/range {p0 .. p0}, Landroidx/media3/common/Timeline;-><init>()V

    .line 1589
    invoke-virtual/range {p1 .. p1}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v2

    array-length v3, v1

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 1590
    iput-object v1, v0, Landroidx/media3/common/Timeline$RemotableTimeline;->shuffledWindowIndices:[I

    .line 1591
    array-length v2, v1

    new-array v2, v2, [I

    iput-object v2, v0, Landroidx/media3/common/Timeline$RemotableTimeline;->windowIndicesInShuffled:[I

    .line 1592
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 1593
    iget-object v3, v0, Landroidx/media3/common/Timeline$RemotableTimeline;->windowIndicesInShuffled:[I

    aget v5, v1, v2

    aput v2, v3, v5

    .line 1592
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1595
    .end local v2    # "i":I
    :cond_1
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v2

    .line 1596
    .local v2, "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v5

    if-ge v3, v5, :cond_3

    .line 1597
    move-object/from16 v5, p1

    invoke-virtual {v5, v3}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/common/Timeline$Window;

    .line 1598
    .local v6, "w":Landroidx/media3/common/Timeline$Window;
    invoke-virtual/range {p1 .. p1}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v7

    if-le v7, v4, :cond_2

    iget-object v7, v6, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    sget-object v8, Landroidx/media3/common/Timeline$Window;->SINGLE_WINDOW_UID:Ljava/lang/Object;

    invoke-static {v7, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1599
    new-instance v7, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v7}, Landroidx/media3/common/Timeline$Window;-><init>()V

    .local v7, "newWindow":Landroidx/media3/common/Timeline$Window;
    move-object v8, v7

    .line 1600
    new-instance v10, Ljava/lang/Object;

    move-object v9, v10

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    iget-object v10, v6, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v11, v6, Landroidx/media3/common/Timeline$Window;->manifest:Ljava/lang/Object;

    iget-wide v12, v6, Landroidx/media3/common/Timeline$Window;->presentationStartTimeMs:J

    iget-wide v14, v6, Landroidx/media3/common/Timeline$Window;->windowStartTimeMs:J

    iget-wide v4, v6, Landroidx/media3/common/Timeline$Window;->elapsedRealtimeEpochOffsetMs:J

    move-wide/from16 v16, v4

    iget-boolean v4, v6, Landroidx/media3/common/Timeline$Window;->isSeekable:Z

    move/from16 v18, v4

    iget-boolean v4, v6, Landroidx/media3/common/Timeline$Window;->isDynamic:Z

    move/from16 v19, v4

    iget-object v4, v6, Landroidx/media3/common/Timeline$Window;->liveConfiguration:Landroidx/media3/common/MediaItem$LiveConfiguration;

    move-object/from16 v20, v4

    iget-wide v4, v6, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    move-wide/from16 v21, v4

    iget-wide v4, v6, Landroidx/media3/common/Timeline$Window;->durationUs:J

    move-wide/from16 v23, v4

    iget v4, v6, Landroidx/media3/common/Timeline$Window;->firstPeriodIndex:I

    move/from16 v25, v4

    iget v4, v6, Landroidx/media3/common/Timeline$Window;->lastPeriodIndex:I

    move/from16 v26, v4

    iget-wide v4, v6, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    move-wide/from16 v27, v4

    invoke-virtual/range {v8 .. v28}, Landroidx/media3/common/Timeline$Window;->set(Ljava/lang/Object;Landroidx/media3/common/MediaItem;Ljava/lang/Object;JJJZZLandroidx/media3/common/MediaItem$LiveConfiguration;JJIIJ)Landroidx/media3/common/Timeline$Window;

    .line 1615
    iget-boolean v4, v6, Landroidx/media3/common/Timeline$Window;->isPlaceholder:Z

    iput-boolean v4, v7, Landroidx/media3/common/Timeline$Window;->isPlaceholder:Z

    .line 1616
    iget-object v4, v6, Landroidx/media3/common/Timeline$Window;->tag:Ljava/lang/Object;

    iput-object v4, v7, Landroidx/media3/common/Timeline$Window;->tag:Ljava/lang/Object;

    .line 1617
    move-object v6, v7

    .line 1619
    .end local v7    # "newWindow":Landroidx/media3/common/Timeline$Window;
    :cond_2
    invoke-virtual {v2, v6}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 1596
    .end local v6    # "w":Landroidx/media3/common/Timeline$Window;
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x1

    goto :goto_2

    .line 1621
    .end local v3    # "i":I
    :cond_3
    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v3

    iput-object v3, v0, Landroidx/media3/common/Timeline$RemotableTimeline;->windows:Lcom/google/common/collect/ImmutableList;

    .line 1622
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v3

    .line 1623
    .local v3, "sanitizedPeriods":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Period;>;"
    invoke-virtual/range {p2 .. p2}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v4

    invoke-static {v4}, Lcom/google/common/collect/Maps;->newHashMapWithExpectedSize(I)Ljava/util/HashMap;

    move-result-object v4

    .line 1624
    .local v4, "uidToIndexMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Integer;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_3
    invoke-virtual/range {p2 .. p2}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 1625
    move-object/from16 v6, p2

    invoke-virtual {v6, v5}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/common/Timeline$Period;

    .line 1626
    .local v7, "p":Landroidx/media3/common/Timeline$Period;
    iget-object v8, v7, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    if-nez v8, :cond_4

    .line 1627
    new-instance v9, Landroidx/media3/common/Timeline$Period;

    invoke-direct {v9}, Landroidx/media3/common/Timeline$Period;-><init>()V

    .line 1628
    .local v9, "newPeriod":Landroidx/media3/common/Timeline$Period;
    iget-object v10, v7, Landroidx/media3/common/Timeline$Period;->id:Ljava/lang/Object;

    new-instance v11, Ljava/lang/Object;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iget v12, v7, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-wide v13, v7, Landroidx/media3/common/Timeline$Period;->durationUs:J

    move-object v8, v2

    .end local v2    # "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    .local v8, "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    iget-wide v1, v7, Landroidx/media3/common/Timeline$Period;->positionInWindowUs:J

    iget-object v15, v7, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    iget-boolean v6, v7, Landroidx/media3/common/Timeline$Period;->isPlaceholder:Z

    move-object/from16 v17, v15

    move-wide v15, v1

    move/from16 v18, v6

    invoke-virtual/range {v9 .. v18}, Landroidx/media3/common/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJLandroidx/media3/common/AdPlaybackState;Z)Landroidx/media3/common/Timeline$Period;

    .line 1636
    move-object v7, v9

    goto :goto_4

    .line 1626
    .end local v8    # "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    .end local v9    # "newPeriod":Landroidx/media3/common/Timeline$Period;
    .restart local v2    # "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    :cond_4
    move-object v8, v2

    .line 1638
    .end local v2    # "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    .restart local v8    # "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    :goto_4
    invoke-virtual {v3, v7}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 1639
    iget-object v1, v7, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1640
    .local v1, "uid":Ljava/lang/Object;
    invoke-interface {v4, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1641
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1624
    .end local v1    # "uid":Ljava/lang/Object;
    .end local v7    # "p":Landroidx/media3/common/Timeline$Period;
    :cond_5
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p3

    move-object v2, v8

    goto :goto_3

    .line 1644
    .end local v5    # "i":I
    .end local v8    # "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    .restart local v2    # "sanitizedWindows":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/common/Timeline$Window;>;"
    :cond_6
    invoke-virtual {v3}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    iput-object v1, v0, Landroidx/media3/common/Timeline$RemotableTimeline;->periods:Lcom/google/common/collect/ImmutableList;

    .line 1645
    invoke-static {v4}, Lcom/google/common/collect/ImmutableMap;->copyOf(Ljava/util/Map;)Lcom/google/common/collect/ImmutableMap;

    move-result-object v1

    iput-object v1, v0, Landroidx/media3/common/Timeline$RemotableTimeline;->uidToIndexMap:Lcom/google/common/collect/ImmutableMap;

    .line 1646
    return-void
.end method


# virtual methods
.method public getFirstWindowIndex(Z)I
    .locals 2
    .param p1, "shuffleModeEnabled"    # Z

    .line 1719
    invoke-virtual {p0}, Landroidx/media3/common/Timeline$RemotableTimeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1720
    const/4 v0, -0x1

    return v0

    .line 1722
    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object v1, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->shuffledWindowIndices:[I

    aget v0, v1, v0

    :cond_1
    return v0
.end method

.method public getIndexOfPeriod(Ljava/lang/Object;)I
    .locals 2
    .param p1, "uid"    # Ljava/lang/Object;

    .line 1746
    iget-object v0, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->uidToIndexMap:Lcom/google/common/collect/ImmutableMap;

    invoke-virtual {v0, p1}, Lcom/google/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1747
    .local v0, "index":Ljava/lang/Integer;
    if-nez v0, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_0
    return v1
.end method

.method public getLastWindowIndex(Z)I
    .locals 2
    .param p1, "shuffleModeEnabled"    # Z

    .line 1709
    invoke-virtual {p0}, Landroidx/media3/common/Timeline$RemotableTimeline;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1710
    const/4 v0, -0x1

    return v0

    .line 1712
    :cond_0
    if-eqz p1, :cond_1

    .line 1713
    iget-object v0, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->shuffledWindowIndices:[I

    invoke-virtual {p0}, Landroidx/media3/common/Timeline$RemotableTimeline;->getWindowCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    goto :goto_0

    .line 1714
    :cond_1
    invoke-virtual {p0}, Landroidx/media3/common/Timeline$RemotableTimeline;->getWindowCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 1712
    :goto_0
    return v0
.end method

.method public getNextWindowIndex(IIZ)I
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 1678
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 1679
    return p1

    .line 1681
    :cond_0
    invoke-virtual {p0, p3}, Landroidx/media3/common/Timeline$RemotableTimeline;->getLastWindowIndex(Z)I

    move-result v1

    if-ne p1, v1, :cond_2

    .line 1682
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    .line 1683
    invoke-virtual {p0, p3}, Landroidx/media3/common/Timeline$RemotableTimeline;->getFirstWindowIndex(Z)I

    move-result v0

    goto :goto_0

    .line 1684
    :cond_1
    const/4 v0, -0x1

    .line 1682
    :goto_0
    return v0

    .line 1686
    :cond_2
    if-eqz p3, :cond_3

    .line 1687
    iget-object v1, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->shuffledWindowIndices:[I

    iget-object v2, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->windowIndicesInShuffled:[I

    aget v2, v2, p1

    add-int/2addr v2, v0

    aget v0, v1, v2

    goto :goto_1

    .line 1688
    :cond_3
    add-int/lit8 v0, p1, 0x1

    .line 1686
    :goto_1
    return v0
.end method

.method public getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;
    .locals 11
    .param p1, "periodIndex"    # I
    .param p2, "period"    # Landroidx/media3/common/Timeline$Period;
    .param p3, "setIds"    # Z

    .line 1732
    iget-object v0, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->periods:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0, p1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Timeline$Period;

    .line 1733
    .local v0, "p":Landroidx/media3/common/Timeline$Period;
    iget-object v2, v0, Landroidx/media3/common/Timeline$Period;->id:Ljava/lang/Object;

    iget-object v3, v0, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    iget v4, v0, Landroidx/media3/common/Timeline$Period;->windowIndex:I

    iget-wide v5, v0, Landroidx/media3/common/Timeline$Period;->durationUs:J

    iget-wide v7, v0, Landroidx/media3/common/Timeline$Period;->positionInWindowUs:J

    iget-object v9, v0, Landroidx/media3/common/Timeline$Period;->adPlaybackState:Landroidx/media3/common/AdPlaybackState;

    iget-boolean v10, v0, Landroidx/media3/common/Timeline$Period;->isPlaceholder:Z

    move-object v1, p2

    invoke-virtual/range {v1 .. v10}, Landroidx/media3/common/Timeline$Period;->set(Ljava/lang/Object;Ljava/lang/Object;IJJLandroidx/media3/common/AdPlaybackState;Z)Landroidx/media3/common/Timeline$Period;

    .line 1741
    return-object p2
.end method

.method public getPeriodCount()I
    .locals 1

    .line 1727
    iget-object v0, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->periods:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    return v0
.end method

.method public getPreviousWindowIndex(IIZ)I
    .locals 3
    .param p1, "windowIndex"    # I
    .param p2, "repeatMode"    # I
    .param p3, "shuffleModeEnabled"    # Z

    .line 1694
    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 1695
    return p1

    .line 1697
    :cond_0
    invoke-virtual {p0, p3}, Landroidx/media3/common/Timeline$RemotableTimeline;->getFirstWindowIndex(Z)I

    move-result v1

    if-ne p1, v1, :cond_2

    .line 1698
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    .line 1699
    invoke-virtual {p0, p3}, Landroidx/media3/common/Timeline$RemotableTimeline;->getLastWindowIndex(Z)I

    move-result v0

    goto :goto_0

    .line 1700
    :cond_1
    const/4 v0, -0x1

    .line 1698
    :goto_0
    return v0

    .line 1702
    :cond_2
    if-eqz p3, :cond_3

    .line 1703
    iget-object v1, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->shuffledWindowIndices:[I

    iget-object v2, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->windowIndicesInShuffled:[I

    aget v2, v2, p1

    sub-int/2addr v2, v0

    aget v0, v1, v2

    goto :goto_1

    .line 1704
    :cond_3
    add-int/lit8 v0, p1, -0x1

    .line 1702
    :goto_1
    return v0
.end method

.method public getUidOfPeriod(I)Ljava/lang/Object;
    .locals 1
    .param p1, "periodIndex"    # I

    .line 1752
    iget-object v0, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->periods:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0, p1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Timeline$Period;

    iget-object v0, v0, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getWindow(ILandroidx/media3/common/Timeline$Window;J)Landroidx/media3/common/Timeline$Window;
    .locals 25
    .param p1, "windowIndex"    # I
    .param p2, "window"    # Landroidx/media3/common/Timeline$Window;
    .param p3, "defaultPositionProjectionUs"    # J

    move-object/from16 v15, p2

    move-object/from16 v0, p2

    .line 1655
    move-object/from16 v13, p0

    iget-object v1, v13, Landroidx/media3/common/Timeline$RemotableTimeline;->windows:Lcom/google/common/collect/ImmutableList;

    move/from16 v14, p1

    invoke-virtual {v1, v14}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroidx/media3/common/Timeline$Window;

    .line 1656
    .local v12, "w":Landroidx/media3/common/Timeline$Window;
    iget-object v1, v12, Landroidx/media3/common/Timeline$Window;->uid:Ljava/lang/Object;

    iget-object v2, v12, Landroidx/media3/common/Timeline$Window;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v3, v12, Landroidx/media3/common/Timeline$Window;->manifest:Ljava/lang/Object;

    iget-wide v4, v12, Landroidx/media3/common/Timeline$Window;->presentationStartTimeMs:J

    iget-wide v6, v12, Landroidx/media3/common/Timeline$Window;->windowStartTimeMs:J

    iget-wide v8, v12, Landroidx/media3/common/Timeline$Window;->elapsedRealtimeEpochOffsetMs:J

    iget-boolean v10, v12, Landroidx/media3/common/Timeline$Window;->isSeekable:Z

    iget-boolean v11, v12, Landroidx/media3/common/Timeline$Window;->isDynamic:Z

    iget-object v13, v12, Landroidx/media3/common/Timeline$Window;->liveConfiguration:Landroidx/media3/common/MediaItem$LiveConfiguration;

    move-object/from16 v21, v0

    move-object v0, v12

    .end local v12    # "w":Landroidx/media3/common/Timeline$Window;
    .local v0, "w":Landroidx/media3/common/Timeline$Window;
    move-object v12, v13

    iget-wide v13, v0, Landroidx/media3/common/Timeline$Window;->defaultPositionUs:J

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    iget-wide v1, v0, Landroidx/media3/common/Timeline$Window;->durationUs:J

    move-wide v15, v1

    iget v1, v0, Landroidx/media3/common/Timeline$Window;->firstPeriodIndex:I

    move/from16 v17, v1

    iget v1, v0, Landroidx/media3/common/Timeline$Window;->lastPeriodIndex:I

    move/from16 v18, v1

    iget-wide v1, v0, Landroidx/media3/common/Timeline$Window;->positionInFirstPeriodUs:J

    move-wide/from16 v19, v1

    move-object/from16 v24, v0

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    move-object/from16 v2, v23

    .end local v0    # "w":Landroidx/media3/common/Timeline$Window;
    .local v24, "w":Landroidx/media3/common/Timeline$Window;
    invoke-virtual/range {v0 .. v20}, Landroidx/media3/common/Timeline$Window;->set(Ljava/lang/Object;Landroidx/media3/common/MediaItem;Ljava/lang/Object;JJJZZLandroidx/media3/common/MediaItem$LiveConfiguration;JJIIJ)Landroidx/media3/common/Timeline$Window;

    .line 1671
    move-object/from16 v0, v24

    .end local v24    # "w":Landroidx/media3/common/Timeline$Window;
    .restart local v0    # "w":Landroidx/media3/common/Timeline$Window;
    iget-boolean v1, v0, Landroidx/media3/common/Timeline$Window;->isPlaceholder:Z

    move-object/from16 v2, p2

    iput-boolean v1, v2, Landroidx/media3/common/Timeline$Window;->isPlaceholder:Z

    .line 1672
    return-object v2
.end method

.method public getWindowCount()I
    .locals 1

    .line 1650
    iget-object v0, p0, Landroidx/media3/common/Timeline$RemotableTimeline;->windows:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    return v0
.end method
