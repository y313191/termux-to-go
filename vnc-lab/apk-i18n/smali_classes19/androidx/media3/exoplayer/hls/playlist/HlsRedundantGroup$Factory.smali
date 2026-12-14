.class public Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;
.super Ljava/lang/Object;
.source "HlsRedundantGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Factory"
.end annotation


# instance fields
.field private final audioGroupIdToPathwayId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final contentSteeringEnabled:Z

.field private final multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

.field private final subtitleGroupIdToPathwayId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final videoGroupIdToPathwayId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;)V
    .locals 1
    .param p1, "multivariantPlaylist"    # Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput-object p1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    .line 103
    iget-object v0, p1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->contentSteeringInfo:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$ContentSteeringInfo;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    .line 104
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoGroupIdToPathwayId:Ljava/util/Map;

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioGroupIdToPathwayId:Ljava/util/Map;

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleGroupIdToPathwayId:Ljava/util/Map;

    .line 107
    return-void
.end method

.method private createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 228
    .local p1, "renditions":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;>;"
    .local p2, "groupIdToPathwayId":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 229
    .local v0, "redundantGroupList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 230
    .local v7, "redundantGroupIndices":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 231
    .local v8, "generatedPathwayIdCounts":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    move v9, v1

    .local v9, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_3

    .line 232
    invoke-interface {p1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;

    .line 233
    .local v10, "rendition":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;
    iget-object v1, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->url:Landroid/net/Uri;

    if-nez v1, :cond_0

    .line 234
    goto :goto_2

    .line 236
    :cond_0
    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v1, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->format:Landroidx/media3/common/Format;

    iget-object v2, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->stableRenditionId:Ljava/lang/String;

    iget-object v3, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->name:Ljava/lang/String;

    invoke-direct {v6, v1, v2, v3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;-><init>(Landroidx/media3/common/Format;Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    .local v6, "groupKey":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;
    const/4 v1, 0x0

    .line 239
    .local v1, "knownPathwayId":Ljava/lang/String;
    iget-boolean v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-eqz v2, :cond_2

    .line 240
    iget-object v2, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->groupId:Ljava/lang/String;

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Ljava/lang/String;

    .line 241
    if-nez v1, :cond_1

    .line 245
    goto :goto_2

    .line 241
    :cond_1
    move-object v11, v1

    goto :goto_1

    .line 239
    :cond_2
    move-object v11, v1

    .line 248
    .end local v1    # "knownPathwayId":Ljava/lang/String;
    .local v11, "knownPathwayId":Ljava/lang/String;
    :goto_1
    iget-object v2, v10, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;->url:Landroid/net/Uri;

    move-object v1, p0

    move-object v3, v11

    move v4, v9

    move-object v5, v0

    invoke-direct/range {v1 .. v8}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->propagateRedundantGroupList(Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;

    .line 231
    .end local v6    # "groupKey":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;
    .end local v10    # "rendition":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Rendition;
    .end local v11    # "knownPathwayId":Ljava/lang/String;
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 257
    .end local v9    # "i":I
    :cond_3
    invoke-direct {p0, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->validateRenditionRedundantGroupList(Ljava/util/List;)V

    .line 258
    invoke-static {v0}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    return-object v1
.end method

.method private ensureVariantRedundantGroupListCreated()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_4

    .line 190
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 191
    .local v5, "redundantGroupList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 192
    .local v7, "redundantGroupIndices":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 193
    .local v8, "generatedPathwayIdCounts":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v1, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->variants:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 194
    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v1, v1, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->variants:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;

    .line 195
    .local v9, "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    new-instance v6, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;

    iget-object v1, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->format:Landroidx/media3/common/Format;

    iget-object v2, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->stableVariantId:Ljava/lang/String;

    invoke-direct {v6, v1, v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;-><init>(Landroidx/media3/common/Format;Ljava/lang/String;)V

    .line 196
    .local v6, "groupKey":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;
    iget-object v2, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->url:Landroid/net/Uri;

    iget-object v3, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->pathwayId:Ljava/lang/String;

    .line 197
    move-object v1, p0

    move v4, v0

    invoke-direct/range {v1 .. v8}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->propagateRedundantGroupList(Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 205
    .local v1, "pathwayId":Ljava/lang/String;
    iget-boolean v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-eqz v2, :cond_2

    .line 206
    iget-object v2, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->videoGroupId:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 207
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoGroupIdToPathwayId:Ljava/util/Map;

    iget-object v3, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->videoGroupId:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    :cond_0
    iget-object v2, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->audioGroupId:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 211
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioGroupIdToPathwayId:Ljava/util/Map;

    iget-object v3, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->audioGroupId:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    :cond_1
    iget-object v2, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->subtitleGroupId:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 215
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleGroupIdToPathwayId:Ljava/util/Map;

    iget-object v3, v9, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;->subtitleGroupId:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    .end local v1    # "pathwayId":Ljava/lang/String;
    .end local v6    # "groupKey":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;
    .end local v9    # "variant":Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist$Variant;
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 220
    .end local v0    # "i":I
    :cond_3
    invoke-static {v5}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 221
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->validateVariantRedundantGroupList()V

    .line 223
    .end local v5    # "redundantGroupList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .end local v7    # "redundantGroupIndices":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    .end local v8    # "generatedPathwayIdCounts":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    :cond_4
    return-void
.end method

.method private propagateRedundantGroupList(Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/String;
    .locals 7
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "knownPathwayId"    # Ljava/lang/String;
    .param p3, "indexInMultivariantPlaylist"    # I
    .param p5, "groupKey"    # Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;",
            "Ljava/util/Map<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 319
    .local p4, "redundantGroupList":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    .local p6, "redundantGroupIndices":Ljava/util/Map;, "Ljava/util/Map<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    .local p7, "generatedPathwayIdCounts":Ljava/util/Map;, "Ljava/util/Map<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/Integer;>;"
    move-object v0, p2

    .line 320
    .local v0, "pathwayId":Ljava/lang/String;
    invoke-interface {p6, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 321
    .local v1, "redundantGroupIndex":Ljava/lang/Integer;
    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 322
    if-nez v0, :cond_0

    .line 324
    const-string v0, "."

    .line 325
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p7, p5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 327
    :cond_0
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p7, p5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    :goto_0
    new-instance v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-direct {v2, p5, v0, p1, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;-><init>(Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$GroupKey;Ljava/lang/String;Landroid/net/Uri;I)V

    .line 331
    .local v2, "newRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p6, p5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    invoke-interface {p4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    .end local v2    # "newRedundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    goto :goto_3

    .line 334
    :cond_1
    const/4 v3, 0x0

    if-nez v0, :cond_4

    .line 337
    invoke-interface {p7, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 338
    .local v4, "generatedPathwayIdCount":I
    iget-boolean v5, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-eqz v5, :cond_3

    if-ge v4, v2, :cond_2

    goto :goto_1

    .line 339
    :cond_2
    const-string v2, "At most one playlist URL within an HlsRedundantGroup can have an undefined pathway when Content Steering is enabled"

    invoke-static {v2, v3}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2

    .line 344
    :cond_3
    :goto_1
    add-int/2addr v4, v2

    const-string v2, "."

    invoke-static {v2, v4}, Lcom/google/common/base/Strings;->repeat(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 345
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p7, p5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    .end local v4    # "generatedPathwayIdCount":I
    :cond_4
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 348
    .local v2, "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v2, v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getPlaylistUrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 349
    .local v4, "existingUrl":Landroid/net/Uri;
    if-eqz v4, :cond_6

    invoke-virtual {p1, v4}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_2

    .line 350
    :cond_5
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v5

    .line 351
    const-string v6, "Different playlist URLs are found for pathway ID %s within the HlsRedundantGroup"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 350
    invoke-static {v5, v3}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v3

    throw v3

    .line 357
    :cond_6
    :goto_2
    invoke-virtual {v2, v0, p1, p3}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->put(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 359
    .end local v2    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    .end local v4    # "existingUrl":Landroid/net/Uri;
    :goto_3
    return-object v0
.end method

.method private static updateGroupIdToPathwayIdMapping(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "groupId"    # Ljava/lang/String;
    .param p2, "pathwayId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 264
    .local p0, "groupIdToPathwayId":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 265
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 266
    :cond_0
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    .line 267
    const-string v1, "The group ID %s is associated with more than one pathway from variants"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 266
    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0

    .line 272
    :cond_1
    :goto_0
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    return-void
.end method

.method private validateRenditionRedundantGroupList(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 381
    .local p1, "renditionRedundantGroupList":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;>;"
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-nez v0, :cond_0

    .line 382
    return-void

    .line 384
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    .line 385
    .local v0, "pathwayIdSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 386
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 387
    .local v2, "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/google/common/collect/ImmutableSet;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 385
    .end local v2    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 388
    .restart local v2    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_1
    const-string v3, "The set of available pathway IDs of a rendition redundant group is inconsistent with variant redundant groups"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v3

    throw v3

    .line 394
    .end local v1    # "i":I
    .end local v2    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_2
    return-void
.end method

.method private validateVariantRedundantGroupList()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "variantRedundantGroupList"
        }
    .end annotation

    .line 364
    iget-boolean v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->contentSteeringEnabled:Z

    if-nez v0, :cond_0

    .line 365
    return-void

    .line 367
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    .line 368
    .local v0, "pathwayIdSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 369
    iget-object v2, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;

    .line 370
    .local v2, "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    invoke-virtual {v2}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;->getAllPathwayIds()Lcom/google/common/collect/ImmutableSet;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/google/common/collect/ImmutableSet;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 368
    .end local v2    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 371
    .restart local v2    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_1
    const-string v3, "The set of available pathway IDs is inconsistent among variant redundant groups"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroidx/media3/common/ParserException;->createForMalformedManifest(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v3

    throw v3

    .line 376
    .end local v1    # "i":I
    .end local v2    # "redundantGroup":Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;
    :cond_2
    return-void
.end method


# virtual methods
.method public createRenditionRedundantGroupList(I)Lcom/google/common/collect/ImmutableList;
    .locals 2
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 158
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->ensureVariantRedundantGroupListCreated()V

    .line 159
    packed-switch p1, :pswitch_data_0

    .line 182
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid type for creating rendition redundant group list"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 175
    :pswitch_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_0

    .line 176
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->subtitles:Ljava/util/List;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleGroupIdToPathwayId:Ljava/util/Map;

    .line 177
    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 180
    :cond_0
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->subtitleRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object v0

    .line 168
    :pswitch_1
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_1

    .line 169
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->audios:Ljava/util/List;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioGroupIdToPathwayId:Ljava/util/Map;

    .line 170
    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 173
    :cond_1
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->audioRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object v0

    .line 161
    :pswitch_2
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    if-nez v0, :cond_2

    .line 162
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->multivariantPlaylist:Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;

    iget-object v0, v0, Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;->videos:Ljava/util/List;

    iget-object v1, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoGroupIdToPathwayId:Ljava/util/Map;

    .line 163
    invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->createAndValidateRenditionRedundantGroupList(Ljava/util/List;Ljava/util/Map;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    .line 166
    :cond_2
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->videoRenditionRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public createVariantRedundantGroupList()Lcom/google/common/collect/ImmutableList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 130
    invoke-direct {p0}, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->ensureVariantRedundantGroupListCreated()V

    .line 131
    iget-object v0, p0, Landroidx/media3/exoplayer/hls/playlist/HlsRedundantGroup$Factory;->variantRedundantGroupList:Lcom/google/common/collect/ImmutableList;

    return-object v0
.end method
