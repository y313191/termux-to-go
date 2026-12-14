.class Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;
.super Ljava/lang/Object;
.source "SteeringManifestTracker.java"

# interfaces
.implements Landroidx/media3/exoplayer/upstream/Loader$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SteeringManifestLoaderCallback"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/media3/exoplayer/upstream/Loader$Callback<",
        "Landroidx/media3/exoplayer/upstream/ParsingLoadable<",
        "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;


# direct methods
.method private constructor <init>(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 219
    iput-object p1, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$1;)V
    .locals 0
    .param p1, "x0"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;
    .param p2, "x1"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$1;

    .line 219
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;-><init>(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V

    return-void
.end method

.method static synthetic lambda$onLoadCompleted$1(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V
    .locals 0
    .param p0, "rec$"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    .line 253
    invoke-static {p0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$1100(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V

    return-void
.end method

.method static synthetic lambda$onLoadError$2(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V
    .locals 0
    .param p0, "rec$"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    .line 313
    invoke-static {p0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$1100(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onLoadCompleted$0$androidx-media3-exoplayer-upstream-contentsteering-SteeringManifestTracker$SteeringManifestLoaderCallback(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;)V
    .locals 1
    .param p1, "newSteeringManifest"    # Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    .line 244
    iget-object v0, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$1000(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;

    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;->onSteeringManifestUpdated(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;)V

    return-void
.end method

.method synthetic lambda$onLoadError$3$androidx-media3-exoplayer-upstream-contentsteering-SteeringManifestTracker$SteeringManifestLoaderCallback(Ljava/io/IOException;Z)V
    .locals 1
    .param p1, "error"    # Ljava/io/IOException;
    .param p2, "canceled"    # Z

    .line 317
    iget-object v0, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$1000(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;

    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$Callback;->onSteeringManifestLoadError(Ljava/io/IOException;Z)V

    return-void
.end method

.method public bridge synthetic onLoadCanceled(Landroidx/media3/exoplayer/upstream/Loader$Loadable;JJZ)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 219
    move-object v1, p1

    check-cast v1, Landroidx/media3/exoplayer/upstream/ParsingLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->onLoadCanceled(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJZ)V

    return-void
.end method

.method public onLoadCanceled(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJZ)V
    .locals 3
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "released"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable<",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;",
            ">;JJZ)V"
        }
    .end annotation

    .line 264
    .local p1, "loadable":Landroidx/media3/exoplayer/upstream/ParsingLoadable;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable<Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;>;"
    iget-object v0, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$100(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 265
    return-void

    .line 267
    :cond_0
    invoke-static {p1, p2, p3, p4, p5}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$200(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJ)Landroidx/media3/exoplayer/source/LoadEventInfo;

    move-result-object v0

    .line 268
    .local v0, "loadEventInfo":Landroidx/media3/exoplayer/source/LoadEventInfo;
    iget-object v1, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v1}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$300(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    const/16 v2, 0x8

    invoke-virtual {v1, v0, v2}, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;->loadCanceled(Landroidx/media3/exoplayer/source/LoadEventInfo;I)V

    .line 269
    return-void
.end method

.method public bridge synthetic onLoadCompleted(Landroidx/media3/exoplayer/upstream/Loader$Loadable;JJ)V
    .locals 6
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

    .line 219
    move-object v1, p1

    check-cast v1, Landroidx/media3/exoplayer/upstream/ParsingLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->onLoadCompleted(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJ)V

    return-void
.end method

.method public onLoadCompleted(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJ)V
    .locals 6
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable<",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;",
            ">;JJ)V"
        }
    .end annotation

    .line 239
    .local p1, "loadable":Landroidx/media3/exoplayer/upstream/ParsingLoadable;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable<Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;>;"
    iget-object v0, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$100(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 240
    return-void

    .line 242
    :cond_0
    invoke-virtual {p1}, Landroidx/media3/exoplayer/upstream/ParsingLoadable;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    .line 243
    .local v0, "newSteeringManifest":Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;
    iget-object v1, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v1, v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$402(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;)Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    .line 244
    iget-object v1, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v1}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$500(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object v1

    new-instance v2, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;)V

    invoke-interface {v1, v2}, Landroidx/media3/common/util/HandlerWrapper;->post(Ljava/lang/Runnable;)Z

    .line 245
    iget-object v1, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    iget-object v2, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    .line 246
    invoke-static {v2}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$600(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    iget-object v3, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;->reloadUri:Landroid/net/Uri;

    invoke-static {v2, v3}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$700(Landroid/net/Uri;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v2

    .line 245
    invoke-static {v1, v2}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$602(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;Landroid/net/Uri;)Landroid/net/Uri;

    .line 248
    iget-wide v1, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;->timeToLiveMs:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 249
    iget-wide v1, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;->timeToLiveMs:J

    goto :goto_0

    .line 250
    :cond_1
    const-wide/32 v1, 0x493e0

    :goto_0
    nop

    .line 251
    .local v1, "delayUntilNextLoadMs":J
    iget-object v3, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v3}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$800(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object v3

    invoke-static {v3}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/util/HandlerWrapper;

    iget-object v4, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    new-instance v5, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda1;

    invoke-direct {v5, v4}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V

    .line 252
    invoke-interface {v3, v5, v1, v2}, Landroidx/media3/common/util/HandlerWrapper;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 254
    invoke-static {p1, p2, p3, p4, p5}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$200(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJ)Landroidx/media3/exoplayer/source/LoadEventInfo;

    move-result-object v3

    .line 255
    .local v3, "loadEventInfo":Landroidx/media3/exoplayer/source/LoadEventInfo;
    iget-object v4, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v4}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$300(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v4

    invoke-static {v4}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    const/16 v5, 0x8

    invoke-virtual {v4, v3, v5}, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;->loadCompleted(Landroidx/media3/exoplayer/source/LoadEventInfo;I)V

    .line 256
    return-void
.end method

.method public bridge synthetic onLoadError(Landroidx/media3/exoplayer/upstream/Loader$Loadable;JJLjava/io/IOException;I)Landroidx/media3/exoplayer/upstream/Loader$LoadErrorAction;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 219
    move-object v1, p1

    check-cast v1, Landroidx/media3/exoplayer/upstream/ParsingLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->onLoadError(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJLjava/io/IOException;I)Landroidx/media3/exoplayer/upstream/Loader$LoadErrorAction;

    move-result-object p1

    return-object p1
.end method

.method public onLoadError(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJLjava/io/IOException;I)Landroidx/media3/exoplayer/upstream/Loader$LoadErrorAction;
    .locals 14
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "error"    # Ljava/io/IOException;
    .param p7, "errorCount"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable<",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;",
            ">;JJ",
            "Ljava/io/IOException;",
            "I)",
            "Landroidx/media3/exoplayer/upstream/Loader$LoadErrorAction;"
        }
    .end annotation

    .line 278
    .local p1, "loadable":Landroidx/media3/exoplayer/upstream/ParsingLoadable;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable<Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;>;"
    move-object v1, p0

    move-object/from16 v2, p6

    iget-object v0, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$100(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 279
    sget-object v0, Landroidx/media3/exoplayer/upstream/Loader;->DONT_RETRY:Landroidx/media3/exoplayer/upstream/Loader$LoadErrorAction;

    return-object v0

    .line 281
    :cond_0
    const v0, 0x7fffffff

    .line 282
    .local v0, "responseCode":I
    instance-of v3, v2, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    if-eqz v3, :cond_1

    .line 283
    move-object v3, v2

    check-cast v3, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;

    iget v0, v3, Landroidx/media3/datasource/HttpDataSource$InvalidResponseCodeException;->responseCode:I

    move v3, v0

    goto :goto_0

    .line 282
    :cond_1
    move v3, v0

    .line 287
    .end local v0    # "responseCode":I
    .local v3, "responseCode":I
    :goto_0
    const-wide/32 v4, 0x493e0

    .line 289
    .local v4, "delayUntilNextLoadMs":J
    const/16 v0, 0x19a

    const/4 v6, 0x0

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    if-ne v3, v0, :cond_2

    .line 291
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    .line 292
    iget-object v0, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$900(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/upstream/Loader;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/exoplayer/upstream/Loader;

    invoke-virtual {v0}, Landroidx/media3/exoplayer/upstream/Loader;->release()V

    .line 293
    iget-object v0, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$800(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/util/HandlerWrapper;

    const/4 v9, 0x0

    invoke-interface {v0, v9}, Landroidx/media3/common/util/HandlerWrapper;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto :goto_2

    .line 294
    :cond_2
    const/16 v0, 0x1ad

    if-ne v3, v0, :cond_4

    .line 297
    invoke-virtual {p1}, Landroidx/media3/exoplayer/upstream/ParsingLoadable;->getResponseHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v9, "Retry-After"

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/util/List;

    .line 298
    .local v9, "retryAfter":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v9, :cond_3

    .line 300
    :try_start_0
    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v12, 0x3e8

    mul-long/2addr v10, v12

    .line 303
    .end local v4    # "delayUntilNextLoadMs":J
    .local v10, "delayUntilNextLoadMs":J
    move-wide v4, v10

    goto :goto_1

    .line 301
    .end local v10    # "delayUntilNextLoadMs":J
    .restart local v4    # "delayUntilNextLoadMs":J
    :catch_0
    move-exception v0

    .line 302
    .local v0, "e":Ljava/lang/NumberFormatException;
    const-string v10, "SteeringManifestTracker"

    const-string v11, "Retry-After header string doesn\'t contain a parsable long"

    invoke-static {v10, v11}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .end local v9    # "retryAfter":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    :goto_1
    goto :goto_2

    :cond_4
    iget-object v0, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$400(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$400(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    move-result-object v0

    iget-wide v9, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;->timeToLiveMs:J

    cmp-long v0, v9, v7

    if-eqz v0, :cond_3

    .line 308
    iget-object v0, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$400(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;

    move-result-object v0

    iget-wide v4, v0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;->timeToLiveMs:J

    .line 310
    :goto_2
    cmp-long v0, v4, v7

    if-eqz v0, :cond_5

    .line 311
    iget-object v0, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$800(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object v0

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/util/HandlerWrapper;

    iget-object v9, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    new-instance v10, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda2;

    invoke-direct {v10, v9}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)V

    .line 312
    invoke-interface {v0, v10, v4, v5}, Landroidx/media3/common/util/HandlerWrapper;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 316
    :cond_5
    cmp-long v0, v4, v7

    if-nez v0, :cond_6

    const/4 v6, 0x1

    :cond_6
    move v0, v6

    .line 317
    .local v0, "canceled":Z
    iget-object v6, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v6}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$500(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object v6

    new-instance v7, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0, v2, v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;Ljava/io/IOException;Z)V

    invoke-interface {v6, v7}, Landroidx/media3/common/util/HandlerWrapper;->post(Ljava/lang/Runnable;)Z

    .line 318
    invoke-static/range {p1 .. p5}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$200(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJ)Landroidx/media3/exoplayer/source/LoadEventInfo;

    move-result-object v6

    .line 319
    .local v6, "loadEventInfo":Landroidx/media3/exoplayer/source/LoadEventInfo;
    iget-object v7, v1, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v7}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$300(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v7

    invoke-static {v7}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    .line 320
    const/16 v8, 0x8

    invoke-virtual {v7, v6, v8, v2, v0}, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;->loadError(Landroidx/media3/exoplayer/source/LoadEventInfo;ILjava/io/IOException;Z)V

    .line 322
    sget-object v7, Landroidx/media3/exoplayer/upstream/Loader;->DONT_RETRY:Landroidx/media3/exoplayer/upstream/Loader$LoadErrorAction;

    return-object v7
.end method

.method public bridge synthetic onLoadStarted(Landroidx/media3/exoplayer/upstream/Loader$Loadable;JJI)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 219
    move-object v1, p1

    check-cast v1, Landroidx/media3/exoplayer/upstream/ParsingLoadable;

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->onLoadStarted(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJI)V

    return-void
.end method

.method public onLoadStarted(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJI)V
    .locals 3
    .param p2, "elapsedRealtimeMs"    # J
    .param p4, "loadDurationMs"    # J
    .param p6, "retryCount"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/upstream/ParsingLoadable<",
            "Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;",
            ">;JJI)V"
        }
    .end annotation

    .line 228
    .local p1, "loadable":Landroidx/media3/exoplayer/upstream/ParsingLoadable;, "Landroidx/media3/exoplayer/upstream/ParsingLoadable<Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifest;>;"
    iget-object v0, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v0}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$100(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 229
    return-void

    .line 231
    :cond_0
    invoke-static {p1, p2, p3, p4, p5}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$200(Landroidx/media3/exoplayer/upstream/ParsingLoadable;JJ)Landroidx/media3/exoplayer/source/LoadEventInfo;

    move-result-object v0

    .line 232
    .local v0, "loadEventInfo":Landroidx/media3/exoplayer/source/LoadEventInfo;
    iget-object v1, p0, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker$SteeringManifestLoaderCallback;->this$0:Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;

    invoke-static {v1}, Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;->access$300(Landroidx/media3/exoplayer/upstream/contentsteering/SteeringManifestTracker;)Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    move-result-object v1

    invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;

    .line 233
    const/16 v2, 0x8

    invoke-virtual {v1, v0, v2, p6}, Landroidx/media3/exoplayer/source/MediaSourceEventListener$EventDispatcher;->loadStarted(Landroidx/media3/exoplayer/source/LoadEventInfo;II)V

    .line 234
    return-void
.end method
