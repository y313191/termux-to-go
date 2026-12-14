.class public interface abstract Lorg/mozilla/geckoview/MediaSession$Delegate;
.super Ljava/lang/Object;
.source "MediaSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/MediaSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Delegate"
.end annotation


# virtual methods
.method public onActivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 230
    return-void
.end method

.method public onAudioSessionTypeChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Ljava/lang/String;)V
    .locals 0

    .line 269
    return-void
.end method

.method public onDeactivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 242
    return-void
.end method

.method public onFeatures(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;J)V
    .locals 0

    .line 281
    return-void
.end method

.method public onFullscreen(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;ZLorg/mozilla/geckoview/MediaSession$ElementMetadata;)V
    .locals 0

    .line 334
    return-void
.end method

.method public onMetadata(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$Metadata;)V
    .locals 0

    .line 255
    return-void
.end method

.method public onPause(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 299
    return-void
.end method

.method public onPlay(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 290
    return-void
.end method

.method public onPositionState(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;Lorg/mozilla/geckoview/MediaSession$PositionState;)V
    .locals 0

    .line 320
    return-void
.end method

.method public onStop(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 0

    .line 308
    return-void
.end method
