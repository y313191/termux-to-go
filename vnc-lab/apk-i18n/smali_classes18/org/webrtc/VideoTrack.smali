.class public Lorg/webrtc/VideoTrack;
.super Lorg/webrtc/MediaStreamTrack;
.source "VideoTrack.java"


# instance fields
.field private final sinks:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lorg/webrtc/VideoSink;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$WBmG56W0us-w-6cCibCBV181_QU(Lorg/webrtc/VideoTrack;Lorg/webrtc/VideoSink;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/webrtc/VideoTrack;->lambda$addSink$0(Lorg/webrtc/VideoSink;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$jjpOJlAxq5hUbVwlwHr_zD6f1sg(Lorg/webrtc/VideoTrack;Lorg/webrtc/VideoSink;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/webrtc/VideoTrack;->lambda$removeSink$0(Lorg/webrtc/VideoSink;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$v1b4EPZMzNvNkPsXQr7dXWCjWwY(Lorg/webrtc/VideoTrack;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/webrtc/VideoTrack;->lambda$dispose$0(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lorg/webrtc/MediaStreamTrack;-><init>(J)V

    .line 17
    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    .line 21
    return-void
.end method

.method private synthetic lambda$addSink$0(Lorg/webrtc/VideoSink;J)V
    .locals 5

    .line 38
    iget-object v0, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    monitor-enter v0

    .line 39
    :try_start_0
    iget-object v1, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p1}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 40
    invoke-static {p1}, Lorg/webrtc/VideoTrack;->nativeWrapSink(Lorg/webrtc/VideoSink;)J

    move-result-wide v1

    .line 41
    iget-object v3, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    invoke-static {p2, p3, v1, v2}, Lorg/webrtc/VideoTrack;->nativeAddSink(JJ)V

    .line 44
    :cond_0
    monitor-exit v0

    .line 45
    return-void

    .line 44
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private synthetic lambda$dispose$0(J)V
    .locals 4

    .line 70
    iget-object v0, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    monitor-enter v0

    .line 71
    :try_start_0
    iget-object v1, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 72
    invoke-static {p1, p2, v2, v3}, Lorg/webrtc/VideoTrack;->nativeRemoveSink(JJ)V

    .line 73
    invoke-static {v2, v3}, Lorg/webrtc/VideoTrack;->nativeFreeSink(J)V

    .line 74
    goto :goto_0

    .line 75
    :cond_0
    iget-object v1, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->clear()V

    .line 76
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    invoke-static {p1, p2}, Lorg/webrtc/JniCommon;->nativeReleaseRef(J)V

    .line 78
    return-void

    .line 76
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private synthetic lambda$removeSink$0(Lorg/webrtc/VideoSink;J)V
    .locals 3

    .line 56
    iget-object v0, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    monitor-enter v0

    .line 57
    :try_start_0
    iget-object v1, p0, Lorg/webrtc/VideoTrack;->sinks:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p1}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    .line 58
    if-eqz p1, :cond_0

    .line 59
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {p2, p3, v1, v2}, Lorg/webrtc/VideoTrack;->nativeRemoveSink(JJ)V

    .line 60
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-static {p1, p2}, Lorg/webrtc/VideoTrack;->nativeFreeSink(J)V

    .line 62
    :cond_0
    monitor-exit v0

    .line 63
    return-void

    .line 62
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static native nativeAddSink(JJ)V
.end method

.method private static native nativeFreeSink(J)V
.end method

.method private static native nativeRemoveSink(JJ)V
.end method

.method private static native nativeWrapSink(Lorg/webrtc/VideoSink;)J
.end method


# virtual methods
.method public addSink(Lorg/webrtc/VideoSink;)V
    .locals 2

    .line 31
    if-eqz p1, :cond_0

    .line 36
    iget-object v0, p0, Lorg/webrtc/VideoTrack;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda1;-><init>(Lorg/webrtc/VideoTrack;Lorg/webrtc/VideoSink;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->run(Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;)V

    .line 46
    return-void

    .line 32
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The VideoSink is not allowed to be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dispose()V
    .locals 2

    .line 68
    iget-object v0, p0, Lorg/webrtc/VideoTrack;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda2;-><init>(Lorg/webrtc/VideoTrack;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 79
    return-void
.end method

.method public getNativeVideoTrack()J
    .locals 2

    .line 83
    invoke-virtual {p0}, Lorg/webrtc/VideoTrack;->getNativeMediaStreamTrack()J

    move-result-wide v0

    return-wide v0
.end method

.method public removeSink(Lorg/webrtc/VideoSink;)V
    .locals 2

    .line 54
    iget-object v0, p0, Lorg/webrtc/VideoTrack;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda0;-><init>(Lorg/webrtc/VideoTrack;Lorg/webrtc/VideoSink;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->runIfAlive(Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;)Z

    .line 64
    return-void
.end method
