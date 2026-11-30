.class public final Lcom/termux/app/ux/FtpServer;
.super Ljava/lang/Thread;
.source "FtpServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/FtpServer$Client;
    }
.end annotation


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static sInstance:Lcom/termux/app/ux/FtpServer;

.field private static volatile sPasvHost:Ljava/lang/String;

.field private static sPort:I


# instance fields
.field private final port:I

.field private final root:Ljava/io/File;

.field private volatile running:Z

.field private final serverSocket:Ljava/net/ServerSocket;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/termux/app/ux/FtpServer;->LOCK:Ljava/lang/Object;

    .line 31
    const/4 v0, -0x1

    sput v0, Lcom/termux/app/ux/FtpServer;->sPort:I

    return-void
.end method

.method private constructor <init>(Ljava/io/File;ILjava/net/ServerSocket;)V
    .locals 1

    .line 46
    const-string v0, "ftp-server"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 42
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/FtpServer;->running:Z

    .line 47
    iput-object p1, p0, Lcom/termux/app/ux/FtpServer;->root:Ljava/io/File;

    .line 48
    iput p2, p0, Lcom/termux/app/ux/FtpServer;->port:I

    .line 49
    iput-object p3, p0, Lcom/termux/app/ux/FtpServer;->serverSocket:Ljava/net/ServerSocket;

    .line 50
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/termux/app/ux/FtpServer;->sPasvHost:Ljava/lang/String;

    return-object v0
.end method

.method public static declared-synchronized getPort()I
    .locals 2

    const-class v0, Lcom/termux/app/ux/FtpServer;

    monitor-enter v0

    .line 58
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lcom/termux/app/ux/FtpServer;->sPort:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    monitor-exit v0

    return v1

    .line 58
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static getRoot()Ljava/io/File;
    .locals 1

    .line 62
    invoke-static {}, Lcom/termux/app/ux/HttpFileServer;->getRoot()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized isRunning()Z
    .locals 2

    const-class v0, Lcom/termux/app/ux/FtpServer;

    monitor-enter v0

    .line 53
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    iget-boolean v1, v1, Lcom/termux/app/ux/FtpServer;->running:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    iget-object v1, v1, Lcom/termux/app/ux/FtpServer;->serverSocket:Ljava/net/ServerSocket;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    iget-object v1, v1, Lcom/termux/app/ux/FtpServer;->serverSocket:Ljava/net/ServerSocket;

    .line 54
    invoke-virtual {v1}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 53
    :goto_0
    monitor-exit v0

    return v1

    .line 52
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static setPasvHost(Ljava/lang/String;)V
    .locals 0

    .line 37
    sput-object p0, Lcom/termux/app/ux/FtpServer;->sPasvHost:Ljava/lang/String;

    .line 38
    return-void
.end method

.method public static startServer()I
    .locals 7

    .line 67
    sget-object v0, Lcom/termux/app/ux/FtpServer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 68
    :try_start_0
    invoke-static {}, Lcom/termux/app/ux/FtpServer;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    sget v1, Lcom/termux/app/ux/FtpServer;->sPort:I

    monitor-exit v0

    return v1

    .line 71
    :cond_0
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/termux/app/ux/ServerRoot;->resolveFor(I)Ljava/io/File;

    move-result-object v1

    .line 72
    const/4 v2, -0x1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    goto :goto_1

    .line 75
    :cond_1
    const/16 v3, 0x849

    :goto_0
    const/16 v4, 0x852

    if-gt v3, v4, :cond_2

    .line 77
    :try_start_1
    new-instance v4, Ljava/net/ServerSocket;

    const-string v5, "0.0.0.0"

    invoke-static {v5}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    const/16 v6, 0x20

    invoke-direct {v4, v3, v6, v5}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    .line 78
    new-instance v5, Lcom/termux/app/ux/FtpServer;

    invoke-direct {v5, v1, v3, v4}, Lcom/termux/app/ux/FtpServer;-><init>(Ljava/io/File;ILjava/net/ServerSocket;)V

    .line 79
    sput-object v5, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    .line 80
    sput v3, Lcom/termux/app/ux/FtpServer;->sPort:I

    .line 81
    invoke-virtual {v5}, Lcom/termux/app/ux/FtpServer;->start()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    :try_start_2
    monitor-exit v0

    return v3

    .line 83
    :catch_0
    move-exception v4

    .line 75
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 87
    :cond_2
    monitor-exit v0

    return v2

    .line 73
    :cond_3
    :goto_1
    monitor-exit v0

    return v2

    .line 88
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static stopServer()V
    .locals 3

    .line 92
    sget-object v0, Lcom/termux/app/ux/FtpServer;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 93
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    if-eqz v1, :cond_0

    .line 94
    sget-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/termux/app/ux/FtpServer;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    :try_start_1
    sget-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    iget-object v1, v1, Lcom/termux/app/ux/FtpServer;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 98
    goto :goto_0

    .line 97
    :catch_0
    move-exception v1

    .line 99
    :goto_0
    const/4 v1, 0x0

    :try_start_2
    sput-object v1, Lcom/termux/app/ux/FtpServer;->sInstance:Lcom/termux/app/ux/FtpServer;

    .line 100
    const/4 v1, -0x1

    sput v1, Lcom/termux/app/ux/FtpServer;->sPort:I

    .line 102
    :cond_0
    monitor-exit v0

    .line 103
    return-void

    .line 102
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 107
    nop

    :goto_0
    iget-boolean v0, p0, Lcom/termux/app/ux/FtpServer;->running:Z

    if-eqz v0, :cond_1

    .line 109
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/FtpServer;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 110
    const v1, 0x1d4c0

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 111
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/FtpServer$Client;

    iget-object v3, p0, Lcom/termux/app/ux/FtpServer;->root:Ljava/io/File;

    invoke-direct {v2, v0, v3}, Lcom/termux/app/ux/FtpServer$Client;-><init>(Ljava/net/Socket;Ljava/io/File;)V

    const-string v0, "ftp-conn"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 112
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 113
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 114
    :catch_0
    move-exception v0

    .line 115
    iget-boolean v0, p0, Lcom/termux/app/ux/FtpServer;->running:Z

    if-nez v0, :cond_0

    .line 116
    goto :goto_2

    .line 118
    :cond_0
    :goto_1
    goto :goto_0

    .line 120
    :cond_1
    :goto_2
    return-void
.end method
