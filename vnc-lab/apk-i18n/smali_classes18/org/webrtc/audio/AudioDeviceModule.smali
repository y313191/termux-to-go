.class public interface abstract Lorg/webrtc/audio/AudioDeviceModule;
.super Ljava/lang/Object;
.source "AudioDeviceModule.java"


# virtual methods
.method public abstract getNative(J)J
.end method

.method public abstract release()V
.end method

.method public abstract setMicrophoneMute(Z)V
.end method

.method public setNoiseSuppressorEnabled(Z)Z
    .locals 0

    .line 47
    const/4 p1, 0x0

    return p1
.end method

.method public setPreferredMicrophoneFieldDimension(F)Z
    .locals 0

    .line 57
    const/4 p1, 0x0

    return p1
.end method

.method public abstract setSpeakerMute(Z)V
.end method
