.class public final synthetic Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/webrtc/VideoSource$1;

.field public final synthetic f$1:Lorg/webrtc/VideoFrame;


# direct methods
.method public synthetic constructor <init>(Lorg/webrtc/VideoSource$1;Lorg/webrtc/VideoFrame;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/VideoSource$1;

    iput-object p2, p0, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda1;->f$1:Lorg/webrtc/VideoFrame;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda1;->f$0:Lorg/webrtc/VideoSource$1;

    iget-object v1, p0, Lorg/webrtc/VideoSource$1$$ExternalSyntheticLambda1;->f$1:Lorg/webrtc/VideoFrame;

    invoke-static {v0, v1}, Lorg/webrtc/VideoSource$1;->$r8$lambda$BjyChM6mcZJ-72cBesXTlOa5rnU(Lorg/webrtc/VideoSource$1;Lorg/webrtc/VideoFrame;)V

    return-void
.end method
