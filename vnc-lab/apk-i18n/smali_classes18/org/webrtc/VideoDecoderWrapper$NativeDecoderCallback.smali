.class Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;
.super Ljava/lang/Object;
.source "VideoDecoderWrapper.java"

# interfaces
.implements Lorg/webrtc/VideoDecoder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoDecoderWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NativeDecoderCallback"
.end annotation


# instance fields
.field private final lifecycleLock:Lorg/webrtc/NativeLifecycleLock;


# direct methods
.method constructor <init>(J)V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lorg/webrtc/NativeLifecycleLock;

    const-string v1, "VideoDecoderWrapper"

    invoke-direct {v0, v1, p1, p2}, Lorg/webrtc/NativeLifecycleLock;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    .line 28
    return-void
.end method

.method static synthetic lambda$invalidate$0(J)V
    .locals 0

    .line 41
    return-void
.end method

.method static synthetic lambda$onDecodedFrame$0(Lorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;J)V
    .locals 0

    .line 34
    invoke-static {p3, p4, p0, p1, p2}, Lorg/webrtc/VideoDecoderWrapper;->-$$Nest$smnativeOnDecodedFrame(JLorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method


# virtual methods
.method invalidate()V
    .locals 2

    .line 41
    iget-object v0, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 42
    return-void
.end method

.method public onDecodedFrame(Lorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 2

    .line 32
    iget-object v0, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2, p3}, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;-><init>(Lorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->runIfAlive(Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;)Z

    .line 35
    return-void
.end method
