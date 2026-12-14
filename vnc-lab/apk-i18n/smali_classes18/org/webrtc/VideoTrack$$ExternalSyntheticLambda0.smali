.class public final synthetic Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/VideoTrack;

.field public final synthetic f$1:Lorg/webrtc/VideoSink;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/VideoTrack;Lorg/webrtc/VideoSink;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda0;->f$0:Lorg/webrtc/VideoTrack;

    iput-object p2, p0, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda0;->f$1:Lorg/webrtc/VideoSink;

    return-void
.end method


# virtual methods
.method public final run(J)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda0;->f$0:Lorg/webrtc/VideoTrack;

    iget-object v1, p0, Lorg/webrtc/VideoTrack$$ExternalSyntheticLambda0;->f$1:Lorg/webrtc/VideoSink;

    invoke-static {v0, v1, p1, p2}, Lorg/webrtc/VideoTrack;->$r8$lambda$jjpOJlAxq5hUbVwlwHr_zD6f1sg(Lorg/webrtc/VideoTrack;Lorg/webrtc/VideoSink;J)V

    return-void
.end method
