.class public Lorg/webrtc/MediaSource;
.super Ljava/lang/Object;
.source "MediaSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/MediaSource$State;
    }
.end annotation


# instance fields
.field final lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

.field private final refCountDelegate:Lorg/webrtc/RefCountDelegate;


# direct methods
.method public static synthetic $r8$lambda$P-L7ZMy6Byz86-SQ1UY7wSc5w2U(Lorg/webrtc/MediaSource;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/webrtc/MediaSource;->lambda$dispose$0(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Lorg/webrtc/RefCountDelegate;

    new-instance v1, Lorg/webrtc/MediaSource$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2}, Lorg/webrtc/MediaSource$$ExternalSyntheticLambda1;-><init>(J)V

    invoke-direct {v0, v1}, Lorg/webrtc/RefCountDelegate;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lorg/webrtc/MediaSource;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    .line 33
    new-instance v0, Lorg/webrtc/NativeLifecycleLock;

    const-string v1, "MediaSource"

    invoke-direct {v0, v1, p1, p2}, Lorg/webrtc/NativeLifecycleLock;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lorg/webrtc/MediaSource;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    .line 34
    return-void
.end method

.method private synthetic lambda$dispose$0(J)V
    .locals 0

    .line 41
    iget-object p1, p0, Lorg/webrtc/MediaSource;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    invoke-virtual {p1}, Lorg/webrtc/RefCountDelegate;->release()V

    return-void
.end method

.method static synthetic lambda$new$0(J)V
    .locals 0

    .line 32
    invoke-static {p0, p1}, Lorg/webrtc/JniCommon;->nativeReleaseRef(J)V

    return-void
.end method

.method static synthetic lambda$state$0(J)Lorg/webrtc/MediaSource$State;
    .locals 0

    .line 37
    invoke-static {p0, p1}, Lorg/webrtc/MediaSource;->nativeGetState(J)Lorg/webrtc/MediaSource$State;

    move-result-object p0

    return-object p0
.end method

.method private static native nativeGetState(J)Lorg/webrtc/MediaSource$State;
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 41
    iget-object v0, p0, Lorg/webrtc/MediaSource;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/MediaSource$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lorg/webrtc/MediaSource$$ExternalSyntheticLambda2;-><init>(Lorg/webrtc/MediaSource;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 42
    return-void
.end method

.method protected getNativeMediaSource()J
    .locals 2

    .line 46
    iget-object v0, p0, Lorg/webrtc/MediaSource;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    invoke-virtual {v0}, Lorg/webrtc/NativeLifecycleLock;->getNativePointer()J

    move-result-wide v0

    return-wide v0
.end method

.method runWithReference(Ljava/lang/Runnable;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lorg/webrtc/MediaSource;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    invoke-virtual {v0}, Lorg/webrtc/RefCountDelegate;->safeRetain()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    iget-object p1, p0, Lorg/webrtc/MediaSource;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    invoke-virtual {p1}, Lorg/webrtc/RefCountDelegate;->release()V

    .line 59
    goto :goto_0

    .line 58
    :catchall_0
    move-exception p1

    iget-object v0, p0, Lorg/webrtc/MediaSource;->refCountDelegate:Lorg/webrtc/RefCountDelegate;

    invoke-virtual {v0}, Lorg/webrtc/RefCountDelegate;->release()V

    .line 59
    throw p1

    .line 61
    :cond_0
    :goto_0
    return-void
.end method

.method public state()Lorg/webrtc/MediaSource$State;
    .locals 2

    .line 37
    iget-object v0, p0, Lorg/webrtc/MediaSource;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/MediaSource$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/webrtc/MediaSource$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->call(Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/webrtc/MediaSource$State;

    return-object v0
.end method
