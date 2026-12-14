.class public final Lorg/mozilla/gecko/media/MediaDrmProxy;
.super Ljava/lang/Object;
.source "MediaDrmProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;,
        Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;,
        Lorg/mozilla/gecko/media/MediaDrmProxy$NativeMediaDrmProxyCallbacks;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoMediaDrmProxy"


# instance fields
.field private mDestroyed:Z

.field private mDrmStubId:Ljava/lang/String;

.field private mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)V
    .locals 2

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    :try_start_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mDrmStubId:Ljava/lang/String;

    .line 162
    invoke-static {}, Lorg/mozilla/gecko/media/RemoteManager;->getInstance()Lorg/mozilla/gecko/media/RemoteManager;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mDrmStubId:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/gecko/media/RemoteManager;->createRemoteMediaDrmBridge(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/gecko/media/IMediaDrmBridge;

    move-result-object p1

    .line 163
    if-eqz p1, :cond_0

    .line 166
    new-instance v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;-><init>(Lorg/mozilla/gecko/media/IMediaDrmBridge;)V

    .line 167
    new-instance p1, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;

    invoke-direct {p1, p0, p2}, Lorg/mozilla/gecko/media/MediaDrmProxy$MediaDrmProxyCallbacks;-><init>(Lorg/mozilla/gecko/media/MediaDrmProxy;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)V

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->setCallbacks(Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;)V

    .line 168
    iput-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    .line 171
    goto :goto_0

    .line 164
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No remote MediaDrm bridge"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    :catch_0
    move-exception p1

    .line 170
    const-string p2, "GeckoMediaDrmProxy"

    const-string v0, "Constructing MediaDrmProxy ... error"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 172
    :goto_0
    return-void
.end method

.method private closeSession(ILjava/lang/String;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 195
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->closeSession(ILjava/lang/String;)V

    .line 196
    return-void
.end method

.method public static create(Ljava/lang/String;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)Lorg/mozilla/gecko/media/MediaDrmProxy;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 153
    new-instance v0, Lorg/mozilla/gecko/media/MediaDrmProxy;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/media/MediaDrmProxy;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/media/MediaDrmProxy$Callbacks;)V

    .line 154
    iget-object p0, v0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private createSession(IILjava/lang/String;[B)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 181
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->createSession(IILjava/lang/String;[B)V

    .line 182
    return-void
.end method

.method private destroy()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 226
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mDestroyed:Z

    if-eqz v0, :cond_0

    .line 227
    return-void

    .line 229
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mDestroyed:Z

    .line 230
    invoke-direct {p0}, Lorg/mozilla/gecko/media/MediaDrmProxy;->release()V

    .line 231
    return-void
.end method

.method private getStubId()Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 200
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mDrmStubId:Ljava/lang/String;

    return-object v0
.end method

.method private release()V
    .locals 1

    .line 235
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->release()V

    .line 236
    return-void
.end method

.method private updateSession(ILjava/lang/String;[B)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 188
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->updateSession(ILjava/lang/String;[B)V

    .line 189
    return-void
.end method


# virtual methods
.method public isDestroyed()Z
    .locals 1

    .line 148
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mDestroyed:Z

    return v0
.end method

.method public setOriginID(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 217
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->setOriginID(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 220
    goto :goto_0

    .line 218
    :catch_0
    move-exception p1

    .line 219
    const-string v0, "GeckoMediaDrmProxy"

    const-string v1, "setOriginID failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 221
    :goto_0
    return-void
.end method

.method public setServerCertificate([B)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 206
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/MediaDrmProxy;->mImpl:Lorg/mozilla/gecko/media/GeckoMediaDrm;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrm;->setServerCertificate([B)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    const/4 p1, 0x1

    return p1

    .line 208
    :catch_0
    move-exception p1

    .line 209
    const/4 p1, 0x0

    return p1
.end method
