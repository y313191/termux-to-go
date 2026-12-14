.class Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HlsMediaTracksInfo"
.end annotation


# instance fields
.field private mAudioDataArrived:Z

.field private mAudioInfoUpdated:Z

.field private mNumAudioTracks:I

.field private mNumVideoTracks:I

.field private mVideoDataArrived:Z

.field private mVideoInfoUpdated:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    .line 124
    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    .line 125
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    .line 126
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    .line 127
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    .line 128
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    .line 130
    return-void
.end method


# virtual methods
.method public audioReady()Z
    .locals 1

    .line 186
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public getNumOfAudioTracks()I
    .locals 1

    .line 162
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    return v0
.end method

.method public getNumOfVideoTracks()I
    .locals 1

    .line 158
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    return v0
.end method

.method public hasAudio()Z
    .locals 1

    .line 154
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasVideo()Z
    .locals 1

    .line 150
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onAudioInfoUpdated()V
    .locals 1

    .line 170
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    .line 171
    return-void
.end method

.method public onDataArrived(I)V
    .locals 2

    .line 174
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 175
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    goto :goto_0

    .line 176
    :cond_0
    if-ne p1, v1, :cond_1

    .line 177
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    .line 179
    :cond_1
    :goto_0
    return-void
.end method

.method public onVideoInfoUpdated()V
    .locals 1

    .line 166
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    .line 167
    return-void
.end method

.method public reset()V
    .locals 1

    .line 133
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    .line 134
    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    .line 135
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    .line 136
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    .line 137
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    .line 138
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    .line 139
    return-void
.end method

.method public updateNumOfAudioTracks(I)V
    .locals 0

    .line 146
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    .line 147
    return-void
.end method

.method public updateNumOfVideoTracks(I)V
    .locals 0

    .line 142
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    .line 143
    return-void
.end method

.method public videoReady()Z
    .locals 1

    .line 182
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
