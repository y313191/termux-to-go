.class public Lorg/webrtc/TimestampAligner;
.super Ljava/lang/Object;
.source "TimestampAligner.java"


# instance fields
.field private final lifecycleLock:Lorg/webrtc/NativeLifecycleLock;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 36
    invoke-static {}, Lorg/webrtc/Environment;->builder()Lorg/webrtc/Environment$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/Environment$Builder;->build()Lorg/webrtc/Environment;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/webrtc/TimestampAligner;-><init>(Lorg/webrtc/Environment;)V

    .line 37
    return-void
.end method

.method public constructor <init>(Lorg/webrtc/Environment;)V
    .locals 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Lorg/webrtc/NativeLifecycleLock;

    .line 42
    invoke-virtual {p1}, Lorg/webrtc/Environment;->ref()J

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/webrtc/TimestampAligner;->nativeCreateTimestampAligner(J)J

    move-result-wide v1

    const-string p1, "TimestampAligner"

    invoke-direct {v0, p1, v1, v2}, Lorg/webrtc/NativeLifecycleLock;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lorg/webrtc/TimestampAligner;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    .line 43
    return-void
.end method

.method public static getRtcTimeNanos()J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 29
    invoke-static {}, Lorg/webrtc/Environment;->builder()Lorg/webrtc/Environment$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/Environment$Builder;->build()Lorg/webrtc/Environment;

    move-result-object v0

    invoke-virtual {v0}, Lorg/webrtc/Environment;->getCurrentTimeNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic lambda$dispose$0(J)V
    .locals 0

    .line 60
    invoke-static {p0, p1}, Lorg/webrtc/TimestampAligner;->nativeReleaseTimestampAligner(J)V

    return-void
.end method

.method static synthetic lambda$translateTimestamp$0(JJ)Ljava/lang/Long;
    .locals 0

    .line 53
    invoke-static {p2, p3, p0, p1}, Lorg/webrtc/TimestampAligner;->nativeTranslateTimestamp(JJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method private static native nativeCreateTimestampAligner(J)J
.end method

.method private static native nativeReleaseTimestampAligner(J)V
.end method

.method private static native nativeTranslateTimestamp(JJ)J
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 58
    iget-object v0, p0, Lorg/webrtc/TimestampAligner;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/TimestampAligner$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/webrtc/TimestampAligner$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 61
    return-void
.end method

.method public translateTimestamp(J)J
    .locals 2

    .line 51
    iget-object v0, p0, Lorg/webrtc/TimestampAligner;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/TimestampAligner$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lorg/webrtc/TimestampAligner$$ExternalSyntheticLambda0;-><init>(J)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1
.end method
