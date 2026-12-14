.class final Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;
.super Ljava/lang/Object;
.source "RemoteManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/RemoteManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RemoteConnection"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/media/RemoteManager;


# direct methods
.method static bridge synthetic -$$Nest$mconnect(Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;)Z
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->connect()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$munlink(Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->unlink()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwaitDisconnect(Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->waitDisconnect()V

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/media/RemoteManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/media/RemoteManager;Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;-><init>(Lorg/mozilla/gecko/media/RemoteManager;)V

    return-void
.end method

.method private connect()Z
    .locals 4

    .line 63
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 64
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/mozilla/gecko/media/MediaManager;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    iget-object v2, v2, Lorg/mozilla/gecko/media/RemoteManager;->mConnection:Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;

    const/16 v3, 0x41

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 68
    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->waitConnect()V

    .line 69
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteManager;->-$$Nest$fgetmRemote(Lorg/mozilla/gecko/media/RemoteManager;)Lorg/mozilla/gecko/media/IMediaManager;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private declared-synchronized unlink()V
    .locals 3

    monitor-enter p0

    .line 105
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteManager;->-$$Nest$fgetmRemote(Lorg/mozilla/gecko/media/RemoteManager;)Lorg/mozilla/gecko/media/IMediaManager;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 106
    monitor-exit p0

    return-void

    .line 109
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteManager;->-$$Nest$fgetmRemote(Lorg/mozilla/gecko/media/RemoteManager;)Lorg/mozilla/gecko/media/IMediaManager;

    move-result-object v0

    invoke-interface {v0}, Lorg/mozilla/gecko/media/IMediaManager;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_1
    .catch Ljava/util/NoSuchElementException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    goto :goto_0

    .line 110
    :catch_0
    move-exception v0

    .line 111
    :try_start_2
    const-string v0, "GeckoRemoteManager"

    const-string v1, "death recipient already released"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    :goto_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/gecko/media/RemoteManager;->-$$Nest$fputmRemote(Lorg/mozilla/gecko/media/RemoteManager;Lorg/mozilla/gecko/media/IMediaManager;)V

    .line 114
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 115
    monitor-exit p0

    return-void

    .line 104
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized waitConnect()V
    .locals 3

    monitor-enter p0

    .line 74
    const/4 v0, 0x0

    .line 75
    :goto_0
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-static {v1}, Lorg/mozilla/gecko/media/RemoteManager;->-$$Nest$fgetmRemote(Lorg/mozilla/gecko/media/RemoteManager;)Lorg/mozilla/gecko/media/IMediaManager;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    .line 77
    const-wide/16 v1, 0x3e8

    :try_start_1
    invoke-virtual {p0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 78
    add-int/lit8 v0, v0, 0x1

    .line 83
    :goto_1
    goto :goto_0

    .line 79
    :catch_0
    move-exception v1

    goto :goto_1

    .line 90
    :cond_0
    monitor-exit p0

    return-void

    .line 73
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized waitDisconnect()V
    .locals 2

    monitor-enter p0

    .line 93
    nop

    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-static {v0}, Lorg/mozilla/gecko/media/RemoteManager;->-$$Nest$fgetmRemote(Lorg/mozilla/gecko/media/RemoteManager;)Lorg/mozilla/gecko/media/IMediaManager;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 95
    const-wide/16 v0, 0x3e8

    :try_start_1
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 100
    :goto_1
    goto :goto_0

    .line 96
    :catch_0
    move-exception v0

    goto :goto_1

    .line 102
    :cond_0
    monitor-exit p0

    return-void

    .line 92
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .line 46
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    goto :goto_0

    .line 47
    :catch_0
    move-exception p1

    .line 48
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 50
    :goto_0
    monitor-enter p0

    .line 51
    :try_start_1
    iget-object p1, p0, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->this$0:Lorg/mozilla/gecko/media/RemoteManager;

    invoke-static {p2}, Lorg/mozilla/gecko/media/IMediaManager$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/IMediaManager;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/mozilla/gecko/media/RemoteManager;->-$$Nest$fputmRemote(Lorg/mozilla/gecko/media/RemoteManager;Lorg/mozilla/gecko/media/IMediaManager;)V

    .line 52
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 53
    monitor-exit p0

    .line 54
    return-void

    .line 53
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Lorg/mozilla/gecko/media/RemoteManager$RemoteConnection;->unlink()V

    .line 60
    return-void
.end method
