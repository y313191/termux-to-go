.class final Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;
.super Ljava/lang/Object;
.source "RemoteMediaDrmBridge.java"

# interfaces
.implements Lorg/mozilla/gecko/media/GeckoMediaDrm;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "RemoteMediaDrmBridge"


# instance fields
.field private mCallbacksFwd:Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;

.field private mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/IMediaDrmBridge;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->assertTrue(Z)V

    .line 74
    iput-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    .line 75
    return-void
.end method

.method static assertTrue(Z)V
    .locals 0

    .line 70
    return-void
.end method


# virtual methods
.method public declared-synchronized closeSession(ILjava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 125
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridge;->closeSession(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    goto :goto_0

    .line 124
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 126
    :catch_0
    move-exception p2

    .line 127
    :try_start_1
    const-string v0, "RemoteMediaDrmBridge"

    const-string v1, "Got exception while closing remote session."

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 128
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mCallbacksFwd:Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;

    const-string v0, "Failed to close session."

    invoke-virtual {p2, p1, v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 130
    :goto_0
    monitor-exit p0

    return-void

    .line 124
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized createSession(IILjava/lang/String;[B)V
    .locals 1

    monitor-enter p0

    .line 100
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/IMediaDrmBridge;->createSession(IILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    goto :goto_0

    .line 99
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 101
    :catch_0
    move-exception p1

    .line 102
    :try_start_1
    const-string p3, "RemoteMediaDrmBridge"

    const-string p4, "Got exception while creating remote session."

    invoke-static {p3, p4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 103
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mCallbacksFwd:Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;

    const-string p3, "Failed to create session."

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 105
    :goto_0
    monitor-exit p0

    return-void

    .line 99
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized release()V
    .locals 3

    monitor-enter p0

    .line 137
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/IMediaDrmBridge;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    goto :goto_0

    .line 136
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 138
    :catch_0
    move-exception v0

    .line 139
    :try_start_1
    const-string v1, "RemoteMediaDrmBridge"

    const-string v2, "Got exception while releasing RemoteDrmBridge."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 141
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/media/RemoteManager;->getInstance()Lorg/mozilla/gecko/media/RemoteManager;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/media/RemoteManager;->onRemoteMediaDrmBridgeReleased(Lorg/mozilla/gecko/media/IMediaDrmBridge;)V

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    .line 143
    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mCallbacksFwd:Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 144
    monitor-exit p0

    return-void

    .line 136
    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setCallbacks(Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;)V
    .locals 3

    monitor-enter p0

    .line 80
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    :try_start_0
    invoke-static {v2}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->assertTrue(Z)V

    .line 81
    iget-object v2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->assertTrue(Z)V

    .line 83
    new-instance v0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;-><init>(Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;)V

    iput-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mCallbacksFwd:Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mCallbacksFwd:Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;

    invoke-interface {p1, v0}, Lorg/mozilla/gecko/media/IMediaDrmBridge;->setCallbacks(Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    goto :goto_2

    .line 86
    :catch_0
    move-exception p1

    .line 87
    :try_start_2
    const-string v0, "RemoteMediaDrmBridge"

    const-string v1, "Got exception during setCallbacks"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 89
    :goto_2
    monitor-exit p0

    return-void

    .line 79
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setOriginID(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 159
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/IMediaDrmBridge;->setOriginID(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    nop

    .line 164
    monitor-exit p0

    return-void

    .line 158
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 160
    :catch_0
    move-exception p1

    .line 161
    :try_start_1
    const-string v0, "RemoteMediaDrmBridge"

    const-string v1, "Got exception while setting origin ID."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 162
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 158
    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setServerCertificate([B)V
    .locals 2

    monitor-enter p0

    .line 149
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/media/IMediaDrmBridge;->setServerCertificate([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    nop

    .line 154
    monitor-exit p0

    return-void

    .line 148
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 150
    :catch_0
    move-exception p1

    .line 151
    :try_start_1
    const-string v0, "RemoteMediaDrmBridge"

    const-string v1, "Got exception while setting server certificate."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 148
    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateSession(ILjava/lang/String;[B)V
    .locals 1

    monitor-enter p0

    .line 113
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mRemote:Lorg/mozilla/gecko/media/IMediaDrmBridge;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/IMediaDrmBridge;->updateSession(ILjava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    goto :goto_0

    .line 112
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 114
    :catch_0
    move-exception p2

    .line 115
    :try_start_1
    const-string p3, "RemoteMediaDrmBridge"

    const-string v0, "Got exception while updating remote session."

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    iget-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge;->mCallbacksFwd:Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;

    const-string p3, "Failed to update session."

    invoke-virtual {p2, p1, p3}, Lorg/mozilla/gecko/media/RemoteMediaDrmBridge$CallbacksForwarder;->onRejectPromise(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    :goto_0
    monitor-exit p0

    return-void

    .line 112
    :goto_1
    monitor-exit p0

    throw p1
.end method
