.class public final Lorg/mozilla/gecko/media/RemoteManager;
.super Ljava/lang/Object;
.source "RemoteManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoRemoteManager"

.field private static sRemoteManager:Lorg/mozilla/gecko/media/RemoteManager;


# instance fields
.field private mCodecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/media/CodecProxy;",
            ">;"
        }
    .end annotation
.end field

.field mConnection:Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

.field private mDrmBridges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/gecko/media/IMediaDrmBridge;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mRemote:Lorg/mozilla/gecko/media/IMediaManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmRemote(Lorg/mozilla/gecko/media/RemoteManager;)Lorg/mozilla/gecko/media/IMediaManager;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmRemote(Lorg/mozilla/gecko/media/RemoteManager;Lorg/mozilla/gecko/media/IMediaManager;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 25
    const/4 v0, 0x0

    sput-object v0, Lorg/mozilla/gecko/media/RemoteManager;->sRemoteManager:Lorg/mozilla/gecko/media/RemoteManager;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mCodecs:Ljava/util/List;

    .line 37
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mDrmBridges:Ljava/util/List;

    .line 118
    new-instance v0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;-><init>(Lorg/mozilla/gecko/media/RemoteManager;Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection-IA;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mConnection:Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

    return-void
.end method

.method public static declared-synchronized getInstance()Lorg/mozilla/gecko/media/RemoteManager;
    .locals 2

    const-class v0, Lorg/mozilla/gecko/media/RemoteManager;

    monitor-enter v0

    .line 28
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/media/RemoteManager;->sRemoteManager:Lorg/mozilla/gecko/media/RemoteManager;

    if-nez v1, :cond_0

    .line 29
    new-instance v1, Lorg/mozilla/gecko/media/RemoteManager;

    invoke-direct {v1}, Lorg/mozilla/gecko/media/RemoteManager;-><init>()V

    sput-object v1, Lorg/mozilla/gecko/media/RemoteManager;->sRemoteManager:Lorg/mozilla/gecko/media/RemoteManager;

    .line 32
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/media/RemoteManager;->sRemoteManager:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-direct {v1}, Lorg/mozilla/gecko/media/RemoteManager;->init()Z

    .line 33
    sget-object v1, Lorg/mozilla/gecko/media/RemoteManager;->sRemoteManager:Lorg/mozilla/gecko/media/RemoteManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 27
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private declared-synchronized handleRemoteDeath()V
    .locals 1

    monitor-enter p0

    .line 190
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mConnection:Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->-$$Nest$mwaitDisconnect(Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;)V

    .line 192
    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager;->init()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager;->recoverRemoteCodec()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/media/RemoteManager;->notifyError(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    monitor-exit p0

    return-void

    .line 189
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized init()Z
    .locals 1

    monitor-enter p0

    .line 121
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 122
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 126
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mConnection:Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->-$$Nest$mconnect(Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    .line 120
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized notifyError(Z)V
    .locals 2

    monitor-enter p0

    .line 196
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mCodecs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/media/CodecProxy;

    .line 197
    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/media/CodecProxy;->reportError(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    goto :goto_0

    .line 199
    :cond_0
    monitor-exit p0

    return-void

    .line 195
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized recoverRemoteCodec()Z
    .locals 4

    monitor-enter p0

    .line 203
    nop

    .line 205
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mCodecs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/gecko/media/CodecProxy;

    .line 206
    iget-object v3, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    invoke-interface {v3}, Lorg/mozilla/gecko/media/IMediaManager;->createCodec()Lorg/mozilla/gecko/media/ICodec;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/media/CodecProxy;->init(Lorg/mozilla/gecko/media/ICodec;)Z

    move-result v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/2addr v1, v2

    .line 207
    goto :goto_0

    .line 208
    :cond_0
    monitor-exit p0

    return v1

    .line 202
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 209
    :catch_0
    move-exception v0

    .line 210
    monitor-exit p0

    const/4 v0, 0x0

    return v0
.end method

.method private releaseIfNeeded()V
    .locals 2

    .line 233
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mCodecs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mDrmBridges:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 238
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mConnection:Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->-$$Nest$munlink(Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;)V

    .line 239
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 240
    iget-object v1, p0, Lorg/mozilla/gecko/media/RemoteManager;->mConnection:Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 241
    return-void

    .line 234
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 2

    .line 185
    const-string v0, "GeckoRemoteManager"

    const-string v1, "remote codec is dead"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager;->handleRemoteDeath()V

    .line 187
    return-void
.end method

.method public declared-synchronized createCodec(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;
    .locals 2

    monitor-enter p0

    .line 135
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 137
    monitor-exit p0

    return-object v1

    .line 140
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/IMediaManager;->createCodec()Lorg/mozilla/gecko/media/ICodec;

    move-result-object v0

    .line 141
    nop

    .line 142
    invoke-static {p1, p2, p3, p4, p5}, Lorg/mozilla/gecko/media/CodecProxy;->createCodecProxy(ZLandroid/media/MediaFormat;Lorg/mozilla/gecko/gfx/GeckoSurface;Lorg/mozilla/gecko/media/CodecProxy$Callbacks;Ljava/lang/String;)Lorg/mozilla/gecko/media/CodecProxy;

    move-result-object p1

    .line 143
    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/media/CodecProxy;->init(Lorg/mozilla/gecko/media/ICodec;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 144
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteManager;->mCodecs:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 145
    monitor-exit p0

    return-object p1

    .line 153
    :cond_1
    :try_start_2
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    invoke-interface {p1}, Lorg/mozilla/gecko/media/IMediaManager;->endRequest()V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 156
    goto :goto_1

    .line 154
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 155
    :goto_0
    :try_start_3
    const-string p2, "GeckoRemoteManager"

    const-string p3, "fail to report remote codec creation failure"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 157
    :goto_1
    monitor-exit p0

    return-object v1

    .line 159
    :catch_2
    move-exception p1

    .line 160
    :try_start_4
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 161
    monitor-exit p0

    return-object v1

    .line 134
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized createRemoteMediaDrmBridge(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/gecko/media/IMediaDrmBridge;
    .locals 2

    monitor-enter p0

    .line 167
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 169
    monitor-exit p0

    return-object v1

    .line 172
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/IMediaManager;->createRemoteMediaDrmBridge(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/gecko/media/IMediaDrmBridge;

    move-result-object p1

    .line 173
    if-eqz p1, :cond_1

    .line 174
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteManager;->mDrmBridges:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    :cond_1
    monitor-exit p0

    return-object p1

    .line 177
    :catch_0
    move-exception p1

    .line 178
    :try_start_2
    const-string p2, "GeckoRemoteManager"

    const-string v0, "Got exception during createRemoteMediaDrmBridge()."

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 179
    monitor-exit p0

    return-object v1

    .line 166
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onRemoteMediaDrmBridgeReleased(Lorg/mozilla/gecko/media/IMediaDrmBridge;)V
    .locals 3

    .line 244
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mDrmBridges:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 245
    const-string v0, "GeckoRemoteManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Try to release unknown remote MediaDrm bridge: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    return-void

    .line 249
    :cond_0
    monitor-enter p0

    .line 250
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mDrmBridges:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    .line 252
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    invoke-interface {p1}, Lorg/mozilla/gecko/media/IMediaManager;->endRequest()V

    .line 253
    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager;->releaseIfNeeded()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 256
    goto :goto_1

    .line 254
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 255
    :goto_0
    :try_start_2
    const-string p1, "GeckoRemoteManager"

    const-string v0, "Fail to report remote DRM bridge disconnection"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    :cond_1
    :goto_1
    monitor-exit p0

    .line 259
    return-void

    .line 258
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public releaseCodec(Lorg/mozilla/gecko/media/CodecProxy;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/DeadObjectException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 215
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    if-nez v0, :cond_0

    .line 217
    return-void

    .line 219
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/media/CodecProxy;->deinit()Z

    .line 220
    monitor-enter p0

    .line 221
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager;->mCodecs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    .line 223
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteManager;->mRemote:Lorg/mozilla/gecko/media/IMediaManager;

    invoke-interface {p1}, Lorg/mozilla/gecko/media/IMediaManager;->endRequest()V

    .line 224
    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager;->releaseIfNeeded()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 227
    goto :goto_1

    .line 225
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 226
    :goto_0
    :try_start_2
    const-string p1, "GeckoRemoteManager"

    const-string v0, "fail to report remote codec disconnection"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    :cond_1
    :goto_1
    monitor-exit p0

    .line 230
    return-void

    .line 229
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
