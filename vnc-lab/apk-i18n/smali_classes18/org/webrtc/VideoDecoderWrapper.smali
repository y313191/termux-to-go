.class Lorg/webrtc/VideoDecoderWrapper;
.super Ljava/lang/Object;
.source "VideoDecoderWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;
    }
.end annotation


# direct methods
.method static bridge synthetic -$$Nest$smnativeOnDecodedFrame(JLorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lorg/webrtc/VideoDecoderWrapper;->nativeOnDecodedFrame(JLorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static createDecoderCallback(J)Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;
    .locals 1

    .line 47
    new-instance v0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;

    invoke-direct {v0, p0, p1}, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;-><init>(J)V

    return-object v0
.end method

.method private static native nativeOnDecodedFrame(JLorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;)V
.end method
