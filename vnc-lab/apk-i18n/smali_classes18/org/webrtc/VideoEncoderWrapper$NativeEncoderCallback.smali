.class Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback;
.super Ljava/lang/Object;
.source "VideoEncoderWrapper.java"

# interfaces
.implements Lorg/webrtc/VideoEncoder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoEncoderWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "NativeEncoderCallback"
.end annotation


# instance fields
.field private final lifecycleLock:Lorg/webrtc/NativeLifecycleLock;


# direct methods
.method constructor <init>(J)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Lorg/webrtc/NativeLifecycleLock;

    const-string v1, "VideoEncoderWrapper"

    invoke-direct {v0, v1, p1, p2}, Lorg/webrtc/NativeLifecycleLock;-><init>(Ljava/lang/String;J)V

    iput-object v0, p0, Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    .line 47
    return-void
.end method

.method static synthetic lambda$invalidate$0(J)V
    .locals 0

    .line 59
    return-void
.end method

.method static synthetic lambda$onEncodedFrame$0(Lorg/webrtc/EncodedImage;J)V
    .locals 0

    .line 52
    invoke-static {p1, p2, p0}, Lorg/webrtc/VideoEncoderWrapper;->-$$Nest$smnativeOnEncodedFrame(JLorg/webrtc/EncodedImage;)V

    return-void
.end method


# virtual methods
.method invalidate()V
    .locals 2

    .line 59
    iget-object v0, p0, Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->dispose(Lorg/webrtc/NativeLifecycleLock$NativeDisposer;)V

    .line 60
    return-void
.end method

.method public onEncodedFrame(Lorg/webrtc/EncodedImage;Lorg/webrtc/VideoEncoder$CodecSpecificInfo;)V
    .locals 1

    .line 51
    iget-object p2, p0, Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v0, Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lorg/webrtc/VideoEncoderWrapper$NativeEncoderCallback$$ExternalSyntheticLambda1;-><init>(Lorg/webrtc/EncodedImage;)V

    invoke-virtual {p2, v0}, Lorg/webrtc/NativeLifecycleLock;->runIfAlive(Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;)Z

    .line 53
    return-void
.end method
