.class public Lorg/webrtc/AudioTrack;
.super Lorg/webrtc/MediaStreamTrack;
.source "AudioTrack.java"


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lorg/webrtc/MediaStreamTrack;-><init>(J)V

    .line 17
    return-void
.end method

.method static synthetic lambda$setVolume$0(DJ)V
    .locals 0

    .line 23
    invoke-static {p2, p3, p0, p1}, Lorg/webrtc/AudioTrack;->nativeSetVolume(JD)V

    return-void
.end method

.method private static native nativeSetVolume(JD)V
.end method


# virtual methods
.method getNativeAudioTrack()J
    .locals 2

    .line 28
    invoke-virtual {p0}, Lorg/webrtc/AudioTrack;->getNativeMediaStreamTrack()J

    move-result-wide v0

    return-wide v0
.end method

.method public setVolume(D)V
    .locals 2

    .line 23
    iget-object v0, p0, Lorg/webrtc/AudioTrack;->lifecycleLock:Lorg/webrtc/NativeLifecycleLock;

    new-instance v1, Lorg/webrtc/AudioTrack$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lorg/webrtc/AudioTrack$$ExternalSyntheticLambda0;-><init>(D)V

    invoke-virtual {v0, v1}, Lorg/webrtc/NativeLifecycleLock;->run(Lorg/webrtc/NativeLifecycleLock$NativePointerRunnable;)V

    .line 24
    return-void
.end method
