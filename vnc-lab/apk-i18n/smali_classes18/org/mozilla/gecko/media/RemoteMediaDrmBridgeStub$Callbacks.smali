.class final Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;
.super Ljava/lang/Object;
.source "RemoteMediaDrmBridgeStub.java"

# interfaces
.implements Lorg/mozilla/gecko/media/GeckoMediaDrm$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Callbacks"
.end annotation


# instance fields
.field private mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

.field final synthetic this$0:Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;


# direct methods
.method public constructor <init>(Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->this$0:Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p2, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    .line 58
    return-void
.end method


# virtual methods
.method public onRejectPromise(ILjava/lang/String;)V
    .locals 1

    .line 130
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onRejectPromise(ILjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 133
    goto :goto_0

    .line 131
    :catch_0
    move-exception p1

    .line 132
    const-string p2, "RemoteDrmBridgeStub"

    const-string v0, "Exception ! Dead recipient !!"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    :goto_0
    return-void
.end method

.method public onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    .locals 1

    .line 120
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    goto :goto_0

    .line 121
    :catch_0
    move-exception p1

    .line 122
    const-string p2, "RemoteDrmBridgeStub"

    const-string v0, "Exception ! Dead recipient !!"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    :goto_0
    return-void
.end method

.method public onSessionClosed(I[B)V
    .locals 1

    .line 88
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onSessionClosed(I[B)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    goto :goto_0

    .line 89
    :catch_0
    move-exception p1

    .line 90
    const-string p2, "RemoteDrmBridgeStub"

    const-string v0, "Exception ! Dead recipient !!"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    :goto_0
    return-void
.end method

.method public onSessionCreated(II[B[B)V
    .locals 1

    .line 68
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onSessionCreated(II[B[B)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    goto :goto_0

    .line 69
    :catch_0
    move-exception p1

    .line 70
    const-string p2, "RemoteDrmBridgeStub"

    const-string p3, "Exception ! Dead recipient !!"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 72
    :goto_0
    return-void
.end method

.method public onSessionError([BLjava/lang/String;)V
    .locals 1

    .line 109
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onSessionError([BLjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    goto :goto_0

    .line 110
    :catch_0
    move-exception p1

    .line 111
    const-string p2, "RemoteDrmBridgeStub"

    const-string v0, "Exception ! Dead recipient !!"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 113
    :goto_0
    return-void
.end method

.method public onSessionMessage([BI[B)V
    .locals 1

    .line 99
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onSessionMessage([BI[B)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    goto :goto_0

    .line 100
    :catch_0
    move-exception p1

    .line 101
    const-string p2, "RemoteDrmBridgeStub"

    const-string p3, "Exception ! Dead recipient !!"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 103
    :goto_0
    return-void
.end method

.method public onSessionUpdated(I[B)V
    .locals 1

    .line 78
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteMediaDrmBridgeStub$Callbacks;->mRemoteCallbacks:Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;->onSessionUpdated(I[B)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    goto :goto_0

    .line 79
    :catch_0
    move-exception p1

    .line 80
    const-string p2, "RemoteDrmBridgeStub"

    const-string v0, "Exception ! Dead recipient !!"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 82
    :goto_0
    return-void
.end method
