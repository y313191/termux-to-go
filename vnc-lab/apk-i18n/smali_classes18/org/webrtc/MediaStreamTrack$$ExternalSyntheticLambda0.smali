.class public final synthetic Lorg/webrtc/MediaStreamTrack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/webrtc/NativeLifecycleLock$NativePointerCallable;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call(J)Ljava/lang/Object;
    .locals 0

    .line 0
    invoke-static {p1, p2}, Lorg/webrtc/MediaStreamTrack;->lambda$enabled$0(J)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
