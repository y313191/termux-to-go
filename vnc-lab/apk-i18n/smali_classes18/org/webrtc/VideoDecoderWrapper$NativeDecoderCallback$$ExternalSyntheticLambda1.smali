.class public final synthetic Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/VideoFrame;

.field public final synthetic f$1:Ljava/lang/Integer;

.field public final synthetic f$2:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/VideoFrame;

    iput-object p2, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Integer;

    iput-object p3, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final run(J)V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/VideoFrame;

    iget-object v1, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Integer;

    iget-object v2, p0, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Integer;

    invoke-static {v0, v1, v2, p1, p2}, Lorg/webrtc/VideoDecoderWrapper$NativeDecoderCallback;->lambda$onDecodedFrame$0(Lorg/webrtc/VideoFrame;Ljava/lang/Integer;Ljava/lang/Integer;J)V

    return-void
.end method
