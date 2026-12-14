.class public final synthetic Lorg/webrtc/AudioTrack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;


# instance fields
.field public final synthetic f$0:D


# direct methods
.method public synthetic constructor <init>(D)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lorg/webrtc/AudioTrack$$ExternalSyntheticLambda0;->f$0:D

    return-void
.end method


# virtual methods
.method public final run(J)V
    .locals 2

    .line 0
    iget-wide v0, p0, Lorg/webrtc/AudioTrack$$ExternalSyntheticLambda0;->f$0:D

    invoke-static {v0, v1, p1, p2}, Lorg/webrtc/AudioTrack;->lambda$setVolume$0(DJ)V

    return-void
.end method
