.class public Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;
.super Ljava/lang/Object;
.source "MediaDrmProxy.java"

# interfaces
.implements Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/MediaDrmProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaDrmProxyCallbacks"
.end annotation


# instance fields
.field private final mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

.field private final mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/MediaDrmProxy;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    iput-object p2, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    .line 88
    iput-object p1, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    .line 89
    return-void
.end method


# virtual methods
.method public onRejectPromise(ILjava/lang/String;)V
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 142
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onRejectPromise(ILjava/lang/String;)V

    .line 144
    :cond_0
    return-void
.end method

.method public onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    .locals 1

    .line 134
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    .line 137
    :cond_0
    return-void
.end method

.method public onSessionClosed(I[B)V
    .locals 1

    .line 111
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 112
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionClosed(I[B)V

    .line 114
    :cond_0
    return-void
.end method

.method public onSessionCreated(II[B[B)V
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 98
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionCreated(II[B[B)V

    .line 100
    :cond_0
    return-void
.end method

.method public onSessionError([BLjava/lang/String;)V
    .locals 1

    .line 126
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 127
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionError([BLjava/lang/String;)V

    .line 129
    :cond_0
    return-void
.end method

.method public onSessionMessage([BI[B)V
    .locals 1

    .line 119
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 120
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionMessage([BI[B)V

    .line 122
    :cond_0
    return-void
.end method

.method public onSessionUpdated(I[B)V
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mProxy:Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 105
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;->mNativeCallbacks:Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;->onSessionUpdated(I[B)V

    .line 107
    :cond_0
    return-void
.end method
