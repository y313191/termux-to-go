.class final Lorg/mozilla/gecko/media/AsyncCodecImpl;
.super Ljava/lang/Object;
.source "AsyncCodecImpl.java"

# interfaces
.implements Lorg/mozilla/gecko/media/AsyncCodec;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;
    }
.end annotation


# instance fields
.field private final mCodec:Landroid/media/MediaCodec;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 141
    :try_start_0
    invoke-static {p1}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 144
    nop

    .line 145
    return-void

    .line 143
    :catchall_0
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 144
    throw p1
.end method


# virtual methods
.method public configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V
    .locals 1

    .line 159
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 160
    return-void
.end method

.method public flush()V
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    .line 192
    return-void
.end method

.method public getInputBuffer(I)Ljava/nio/ByteBuffer;
    .locals 1

    .line 213
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public getInputFormat()Landroid/media/MediaFormat;
    .locals 1

    .line 223
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getInputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    return-object v0
.end method

.method public getOutputBuffer(I)Ljava/nio/ByteBuffer;
    .locals 1

    .line 218
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public isAdaptivePlaybackSupported(Ljava/lang/String;)Z
    .locals 1

    .line 164
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-static {v0, p1}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->checkSupportsAdaptivePlayback(Landroid/media/MediaCodec;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isTunneledPlaybackSupported(Ljava/lang/String;)Z
    .locals 1

    .line 170
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    .line 171
    invoke-virtual {v0}, Landroid/media/MediaCodec;->getCodecInfo()Landroid/media/MediaCodecInfo;

    move-result-object v0

    .line 172
    invoke-virtual {v0, p1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object p1

    const-string v0, "tunneled-playback"

    .line 173
    invoke-virtual {p1, v0}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    return p1

    .line 174
    :catch_0
    move-exception p1

    .line 175
    const/4 p1, 0x0

    return p1
.end method

.method public queueInputBuffer(IIIJI)V
    .locals 9

    .line 233
    and-int/lit8 v0, p6, 0x1

    if-eqz v0, :cond_0

    .line 234
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 235
    const-string v1, "request-sync"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 236
    iget-object v1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v1, v0}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V

    .line 238
    :cond_0
    iget-object v2, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    move v3, p1

    move v4, p2

    move v5, p3

    move-wide v6, p4

    move v8, p6

    invoke-virtual/range {v2 .. v8}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 239
    return-void
.end method

.method public queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V
    .locals 7

    .line 248
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-wide v4, p4

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    .line 249
    return-void
.end method

.method public release()V
    .locals 1

    .line 208
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    .line 209
    return-void
.end method

.method public releaseOutputBuffer(IZ)V
    .locals 1

    .line 253
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1, p2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 254
    return-void
.end method

.method public resumeReceivingInputs()V
    .locals 1

    .line 196
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    .line 197
    return-void
.end method

.method public setBitrate(I)V
    .locals 2

    .line 201
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 202
    const-string v1, "video-bitrate"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 203
    iget-object p1, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {p1, v0}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V

    .line 204
    return-void
.end method

.method public setCallbacks(Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Landroid/os/Handler;)V
    .locals 3

    .line 149
    if-nez p1, :cond_0

    .line 150
    return-void

    .line 153
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    new-instance v1, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback;-><init>(Lorg/mozilla/gecko/media/AsyncCodecImpl;Lorg/mozilla/gecko/media/AsyncCodec$Callbacks;Landroid/os/Handler;Lorg/mozilla/gecko/media/AsyncCodecImpl$CodecCallback-IA;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;)V

    .line 154
    return-void
.end method

.method public start()V
    .locals 1

    .line 181
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    .line 182
    return-void
.end method

.method public stop()V
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/mozilla/gecko/media/AsyncCodecImpl;->mCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 187
    return-void
.end method
