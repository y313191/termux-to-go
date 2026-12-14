.class public final synthetic Lorg/webrtc/MediaStreamTrack$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/webrtc/MediaStreamTrack$$ExternalSyntheticLambda1;->f$0:Z

    return-void
.end method


# virtual methods
.method public final call(J)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-boolean v0, p0, Lorg/webrtc/MediaStreamTrack$$ExternalSyntheticLambda1;->f$0:Z

    invoke-static {v0, p1, p2}, Lorg/webrtc/MediaStreamTrack;->lambda$setEnabled$0(ZJ)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
