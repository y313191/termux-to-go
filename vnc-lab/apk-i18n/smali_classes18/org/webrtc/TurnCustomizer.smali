.class public Lorg/webrtc/TurnCustomizer;
.super Ljava/lang/Object;
.source "TurnCustomizer.java"


# instance fields
.field private final lifecycleLock:Lorg/webrtc/NativeLifecycleLock;


# direct methods
.method public constructor <init>(J)V
    .locals 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lorg/webrtc/NativeLifecycleLock;

    const-string v1, "TurnCustomizer"

    invoke-direct {v0, v1, p1, p2}, Lorg/webrtc/NativeLifecycleLock;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lorg/webrtc/TurnCustomizer;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    .line 19
    return-void
.end method

.method static synthetic lambda$dispose$0(J)V
    .locals 0

    .line 23
    invoke-static {p0, p1}, Lorg/webrtc/TurnCustomizer;->nativeFreeTurnCustomizer(J)V

    return-void
.end method

.method private static native nativeFreeTurnCustomizer(J)V
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 22
    iget-object v0, p0, Lorg/webrtc/TurnCustomizer;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/TurnCustomizer$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/webrtc/TurnCustomizer$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 24
    return-void
.end method

.method getNativeTurnCustomizer()J
    .locals 2

    .line 31
    iget-object v0, p0, Lorg/webrtc/TurnCustomizer;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    invoke-virtual {v0}, Lorg/webrtc/NativeLifecycleLock;->getNativePointer()J

    move-result-wide v0

    return-wide v0
.end method
