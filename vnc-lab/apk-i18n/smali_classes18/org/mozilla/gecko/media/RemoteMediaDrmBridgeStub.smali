.class final Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;
.super Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;
.source "RemoteMediaDrmBridgeStub.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "RemoteDrmBridgeStub"

.field public static final mBridgeStubs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

.field private volatile mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

.field private mStubId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 143
    invoke-direct {p0}, Lorg/mozilla/gecko/media/IMediaDrmBridge$Stub;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    .line 20
    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    .line 28
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;

    .line 145
    :try_start_0
    new-instance v0, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    .line 146
    iput-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;

    .line 147
    const-class p1, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    monitor-enter p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    :try_start_1
    sget-object p2, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    monitor-exit p1

    .line 152
    nop

    .line 153
    return-void

    .line 149
    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 150
    :catch_0
    move-exception p1

    .line 151
    new-instance p1, Landroid/os/RemoteException;

    const-string p2, "RemoteMediaDrmBridgeStub cannot create bridge implementation."

    invoke-direct {p1, p2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getId()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;

    return-object v0
.end method

.method public static declared-synchronized getMediaCrypto(Ljava/lang/String;)Landroid/media/MediaCrypto;
    .locals 3

    const-class v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    monitor-enter v0

    .line 44
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    sget-object v2, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 45
    sget-object v2, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    sget-object v2, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    invoke-direct {v2}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 46
    sget-object p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->getMediaCryptoFromBridge()Landroid/media/MediaCrypto;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 44
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 49
    :cond_1
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 43
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getMediaCryptoFromBridge()Landroid/media/MediaCrypto;
    .locals 1

    .line 38
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->getMediaCrypto()Landroid/media/MediaCrypto;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method


# virtual methods
.method assertTrue(Z)V
    .locals 0

    .line 141
    return-void
.end method

.method public declared-synchronized binderDied()V
    .locals 3

    monitor-enter p0

    .line 215
    :try_start_0
    const-string v0, "RemoteDrmBridgeStub"

    const-string v1, "Binder died !!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    :try_start_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 220
    goto :goto_0

    .line 218
    :catch_0
    move-exception v0

    .line 219
    :try_start_2
    const-string v1, "RemoteDrmBridgeStub"

    const-string v2, "Exception ! Dead recipient !!"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 221
    :goto_0
    monitor-exit p0

    return-void

    .line 214
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized closeSession(ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 203
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 204
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 205
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->closeSession(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    goto :goto_2

    .line 202
    :catchall_0
    move-exception p1

    goto :goto_3

    .line 206
    :catch_0
    move-exception p2

    .line 207
    :try_start_1
    const-string v0, "RemoteDrmBridgeStub"

    const-string v1, "Failed to closeSession."

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 208
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const-string v0, "Failed to closeSession."

    invoke-interface {p2, p1, v0}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 210
    :goto_2
    monitor-exit p0

    return-void

    .line 202
    :goto_3
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized createSession(IILjava/lang/String;[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 175
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 176
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 177
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->createSession(IILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    goto :goto_2

    .line 174
    :catchall_0
    move-exception p1

    goto :goto_3

    .line 178
    :catch_0
    move-exception p1

    .line 179
    :try_start_1
    const-string p3, "RemoteDrmBridgeStub"

    const-string p4, "Failed to createSession."

    invoke-static {p3, p4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const-string p3, "Failed to createSession."

    invoke-interface {p1, p2, p3}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 182
    :goto_2
    monitor-exit p0

    return-void

    .line 174
    :goto_3
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized release()V
    .locals 3

    monitor-enter p0

    .line 226
    :try_start_0
    const-class v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 227
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridgeStubs:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 228
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 229
    :try_start_2
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 230
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->release()V

    .line 231
    iput-object v1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    .line 233
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v0, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 234
    iput-object v1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    .line 235
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mStubId:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 236
    monitor-exit p0

    return-void

    .line 228
    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 225
    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setCallbacks(Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 159
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 160
    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 161
    iput-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    .line 162
    invoke-interface {p1}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-interface {p1, p0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 163
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    new-instance v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;

    iget-object v1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;-><init>(Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->setCallbacks(Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 164
    monitor-exit p0

    return-void

    .line 158
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setOriginID(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 251
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->setOriginID(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    nop

    .line 256
    monitor-exit p0

    return-void

    .line 250
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 252
    :catch_0
    move-exception p1

    .line 253
    :try_start_1
    const-string v0, "RemoteDrmBridgeStub"

    const-string v1, "Failed to setOriginID."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 254
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 250
    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setServerCertificate([B)V
    .locals 2

    monitor-enter p0

    .line 241
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->setServerCertificate([B)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    nop

    .line 246
    monitor-exit p0

    return-void

    .line 240
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 242
    :catch_0
    move-exception p1

    .line 243
    :try_start_1
    const-string v0, "RemoteDrmBridgeStub"

    const-string v1, "Failed to setServerCertificate."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 244
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 240
    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateSession(ILjava/lang/String;[B)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    .line 189
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 190
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->assertTrue(Z)V

    .line 191
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mBridge:Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/GeckoMediaDrmBridge;->updateSession(ILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    goto :goto_2

    .line 188
    :catchall_0
    move-exception p1

    goto :goto_3

    .line 192
    :catch_0
    move-exception p2

    .line 193
    :try_start_1
    const-string p3, "RemoteDrmBridgeStub"

    const-string v0, "Failed to updateSession."

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 194
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;->mCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    const-string p3, "Failed to updateSession."

    invoke-interface {p2, p1, p3}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 196
    :goto_2
    monitor-exit p0

    return-void

    .line 188
    :goto_3
    monitor-exit p0

    throw p1
.end method
