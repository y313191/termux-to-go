.class public final Landroidx/media3/exoplayer/source/LoadEventInfo;
.super Ljava/lang/Object;
.source "LoadEventInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    }
.end annotation


# static fields
.field private static final idSource:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field public final bytesLoaded:J

.field public final dataSpec:Landroidx/media3/datasource/DataSpec;

.field public final elapsedRealtimeMs:J

.field public final loadDurationMs:J

.field public final loadTaskId:J

.field public final responseHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final steeredPathwayId:Ljava/lang/String;

.field public final uri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 183
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Landroidx/media3/exoplayer/source/LoadEventInfo;->idSource:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>(JLandroidx/media3/datasource/DataSpec;J)V
    .locals 13
    .param p1, "loadTaskId"    # J
    .param p3, "dataSpec"    # Landroidx/media3/datasource/DataSpec;
    .param p4, "elapsedRealtimeMs"    # J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 226
    move-object/from16 v12, p3

    iget-object v4, v12, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    .line 230
    invoke-static {}, Lcom/google/common/collect/ImmutableMap;->of()Lcom/google/common/collect/ImmutableMap;

    move-result-object v5

    .line 226
    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-object/from16 v3, p3

    move-wide/from16 v6, p4

    invoke-direct/range {v0 .. v11}, Landroidx/media3/exoplayer/source/LoadEventInfo;-><init>(JLandroidx/media3/datasource/DataSpec;Landroid/net/Uri;Ljava/util/Map;JJJ)V

    .line 234
    return-void
.end method

.method public constructor <init>(JLandroidx/media3/datasource/DataSpec;Landroid/net/Uri;Ljava/util/Map;JJJ)V
    .locals 1
    .param p1, "loadTaskId"    # J
    .param p3, "dataSpec"    # Landroidx/media3/datasource/DataSpec;
    .param p4, "uri"    # Landroid/net/Uri;
    .param p6, "elapsedRealtimeMs"    # J
    .param p8, "loadDurationMs"    # J
    .param p10, "bytesLoaded"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Landroidx/media3/datasource/DataSpec;",
            "Landroid/net/Uri;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;JJJ)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 247
    .local p5, "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 248
    iput-wide p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->loadTaskId:J

    .line 249
    iput-object p3, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->dataSpec:Landroidx/media3/datasource/DataSpec;

    .line 250
    iput-object p4, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->uri:Landroid/net/Uri;

    .line 251
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->steeredPathwayId:Ljava/lang/String;

    .line 252
    iput-object p5, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->responseHeaders:Ljava/util/Map;

    .line 253
    iput-wide p6, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->elapsedRealtimeMs:J

    .line 254
    iput-wide p8, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->loadDurationMs:J

    .line 255
    iput-wide p10, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->bytesLoaded:J

    .line 256
    return-void
.end method

.method private constructor <init>(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)V
    .locals 2
    .param p1, "builder"    # Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 264
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$100(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->loadTaskId:J

    .line 265
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$200(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Landroidx/media3/datasource/DataSpec;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->dataSpec:Landroidx/media3/datasource/DataSpec;

    .line 266
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$300(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->uri:Landroid/net/Uri;

    .line 267
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$400(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->steeredPathwayId:Ljava/lang/String;

    .line 268
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$500(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->responseHeaders:Ljava/util/Map;

    .line 269
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$600(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->elapsedRealtimeMs:J

    .line 270
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$700(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->loadDurationMs:J

    .line 271
    invoke-static {p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->access$800(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo;->bytesLoaded:J

    .line 272
    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;Landroidx/media3/exoplayer/source/LoadEventInfo$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .param p2, "x1"    # Landroidx/media3/exoplayer/source/LoadEventInfo$1;

    .line 31
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/source/LoadEventInfo;-><init>(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)V

    return-void
.end method

.method public static getNewId()J
    .locals 2

    .line 187
    sget-object v0, Landroidx/media3/exoplayer/source/LoadEventInfo;->idSource:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method public buildUpon()Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 2

    .line 276
    new-instance v0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;-><init>(Landroidx/media3/exoplayer/source/LoadEventInfo;Landroidx/media3/exoplayer/source/LoadEventInfo$1;)V

    return-object v0
.end method

.method public copyWithTaskIdAndDurationMs(JJ)Landroidx/media3/exoplayer/source/LoadEventInfo;
    .locals 1
    .param p1, "loadTaskId"    # J
    .param p3, "loadDurationMs"    # J
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 284
    invoke-virtual {p0}, Landroidx/media3/exoplayer/source/LoadEventInfo;->buildUpon()Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->setLoadTaskId(J)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->setLoadDurationMs(J)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->build()Landroidx/media3/exoplayer/source/LoadEventInfo;

    move-result-object v0

    return-object v0
.end method
