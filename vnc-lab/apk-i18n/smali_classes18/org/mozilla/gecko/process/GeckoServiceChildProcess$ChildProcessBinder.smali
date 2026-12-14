.class public Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;
.super Lorg/mozilla/gecko/process/IChildProcess$Stub;
.source "GeckoServiceChildProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ChildProcessBinder"
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 75
    invoke-direct {p0}, Lorg/mozilla/gecko/process/IChildProcess$Stub;-><init>()V

    return-void
.end method

.method private closeFds([Landroid/os/ParcelFileDescriptor;)V
    .locals 5

    .line 176
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 178
    :try_start_0
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 181
    goto :goto_1

    .line 179
    :catch_0
    move-exception v2

    .line 180
    const-string v3, "ServiceChildProcess"

    const-string v4, "Failed to close File Descriptors."

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 183
    :cond_0
    return-void
.end method


# virtual methods
.method public crash()V
    .locals 0

    .line 157
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->crash()V

    .line 158
    return-void
.end method

.method public getCompositorSurfaceManager()Lorg/mozilla/gecko/gfx/ICompositorSurfaceManager;
    .locals 2

    .line 162
    const-string v0, "ServiceChildProcess"

    const-string v1, "Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Invalid call to IChildProcess.getCompositorSurfaceManager for non-GPU process."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public getPid()I
    .locals 1

    .line 78
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    return v0
.end method

.method public getSurfaceAllocator(ILandroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 0

    .line 170
    const-string p1, "ServiceChildProcess"

    const-string p2, "Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "Invalid call to IChildProcess.getSurfaceAllocator for non-GPU process."

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method public start(Lorg/mozilla/gecko/process/IProcessManager;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Ljava/lang/String;[Landroid/os/ParcelFileDescriptor;)I
    .locals 11

    .line 92
    move-object v9, p0

    move-object v0, p2

    move-object/from16 v1, p8

    const-class v2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;

    monitor-enter v2

    .line 93
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 94
    const-string v3, "ServiceChildProcess"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "This process belongs to a different GeckoRuntime owner: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " process: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;->closeFds([Landroid/os/ParcelFileDescriptor;)V

    .line 103
    monitor-exit v2

    const/4 v0, 0x2

    return v0

    .line 105
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfgetsProcessManager()Lorg/mozilla/gecko/process/IProcessManager;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 106
    const-string v0, "ServiceChildProcess"

    const-string v3, "Child process already started"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;->closeFds([Landroid/os/ParcelFileDescriptor;)V

    .line 108
    monitor-exit v2

    const/4 v0, 0x1

    return v0

    .line 110
    :cond_1
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsProcessManager(Lorg/mozilla/gecko/process/IProcessManager;)V

    .line 111
    invoke-static {p2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsOwnerProcessId(Ljava/lang/String;)V

    .line 112
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    array-length v0, v1

    new-array v8, v0, [I

    .line 115
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_2

    .line 116
    aget-object v3, v1, v2

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->detachFd()I

    move-result v3

    aput v3, v8, v2

    .line 115
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 119
    :cond_2
    new-instance v10, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;

    move-object v1, v10

    move-object v2, p0

    move-object/from16 v3, p7

    move-object v4, p3

    move-object v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v8}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder$1;-><init>(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;[I)V

    invoke-static {v10}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 151
    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->STARTED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    invoke-static {v1}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->-$$Nest$sfputsState(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;)V

    .line 152
    return v0

    .line 112
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
