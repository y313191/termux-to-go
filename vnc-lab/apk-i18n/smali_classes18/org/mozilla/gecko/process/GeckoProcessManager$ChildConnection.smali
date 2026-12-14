.class Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
.super Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ChildConnection"
.end annotation


# instance fields
.field private mChild:Lorg/mozilla/gecko/process/IChildProcess;

.field private mChildId:I

.field private mPendingBind:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/process/IChildProcess;",
            ">;"
        }
    .end annotation
.end field

.field private mPid:I


# direct methods
.method public static synthetic $r8$lambda$sEEnlC5liwXdPKt1CeYUiSEmjCc(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;Lorg/mozilla/gecko/process/IChildProcess;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->lambda$unbind$0(Lorg/mozilla/gecko/process/IChildProcess;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method protected constructor <init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V
    .locals 0

    .line 218
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/process/ServiceAllocator$InstanceInfo;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)V

    .line 219
    const/4 p1, 0x0

    iput p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPid:I

    .line 220
    iput p4, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChildId:I

    .line 221
    return-void
.end method

.method private completeFailedBind(Lorg/mozilla/gecko/process/ServiceAllocator$BindException;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/process/ServiceAllocator$BindException;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/process/IChildProcess;",
            ">;"
        }
    .end annotation

    .line 257
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 258
    const-string v0, "GeckoProcessManager"

    const-string v1, "Failed bind"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 260
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_0

    .line 264
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    .line 265
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    .line 266
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/ServiceAllocator$BindException;)V

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 267
    return-object v0

    .line 261
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Bind failed with null mPendingBind"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$completeFailedBind$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/process/ServiceAllocator$BindException;Ljava/lang/Void;)V
    .locals 0

    .line 266
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$unbind$0(Lorg/mozilla/gecko/process/IChildProcess;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 300
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbind()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bind()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/process/IChildProcess;",
            ">;"
        }
    .end annotation

    .line 271
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 273
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 278
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_1

    .line 280
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    return-object v0

    .line 283
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    .line 285
    :try_start_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->bindService()Z

    move-result v0
    :try_end_0
    .catch Lorg/mozilla/gecko/process/ServiceAllocator$BindException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    .line 290
    nop

    .line 292
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    return-object v0

    .line 286
    :cond_2
    :try_start_1
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator$BindException;

    const-string v1, "Cannot connect to process"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/ServiceAllocator$BindException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Lorg/mozilla/gecko/process/ServiceAllocator$BindException; {:try_start_1 .. :try_end_1} :catch_0

    .line 288
    :catch_0
    move-exception v0

    .line 289
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->completeFailedBind(Lorg/mozilla/gecko/process/ServiceAllocator$BindException;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method protected createProcessManagerProxy()Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;
    .locals 2

    .line 243
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 244
    iget v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChildId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 248
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ProcessManagerProxy;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    return-object v0

    .line 245
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Starting a child process with preload child ID"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getChild()Lorg/mozilla/gecko/process/IChildProcess;
    .locals 1

    .line 252
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    return-object v0
.end method

.method public getChildId()I
    .locals 1

    .line 234
    iget v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChildId:I

    return v0
.end method

.method public getPid()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/AssertionError;,
            Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException;
        }
    .end annotation

    .line 224
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 225
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    if-eqz v0, :cond_0

    .line 230
    iget v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPid:I

    return v0

    .line 226
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException;

    const-string v1, "Calling ChildConnection.getPid() on an incomplete connection"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected onBinderConnected(Landroid/os/IBinder;)V
    .locals 2

    .line 315
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 317
    invoke-static {p1}, Lorg/mozilla/gecko/process/IChildProcess$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/process/IChildProcess;

    move-result-object p1

    .line 319
    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p1}, Lorg/mozilla/gecko/process/IChildProcess;->getPid()I

    move-result v1

    iput v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPid:I
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 332
    nop

    .line 334
    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    .line 335
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$fgetmConnections(Lorg/mozilla/gecko/process/GeckoProcessManager;)Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onBindComplete(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 338
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz p1, :cond_0

    .line 339
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 340
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    .line 342
    :cond_0
    return-void

    .line 330
    :catch_0
    move-exception p1

    .line 331
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 320
    :catch_1
    move-exception p1

    .line 321
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbindService()V

    .line 324
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v1, :cond_1

    .line 325
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 326
    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    .line 329
    :cond_1
    return-void
.end method

.method protected onReleaseResources()V
    .locals 1

    .line 346
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 349
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$sfgetINSTANCE()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->-$$Nest$fgetmConnections(Lorg/mozilla/gecko/process/GeckoProcessManager;)Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->removeConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 351
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    .line 352
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPid:I

    .line 353
    return-void
.end method

.method protected setChildId(I)V
    .locals 0

    .line 238
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 239
    iput p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChildId:I

    .line 240
    return-void
.end method

.method public unbind()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 296
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 298
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_0

    .line 300
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mPendingBind:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v1, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 303
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->mChild:Lorg/mozilla/gecko/process/IChildProcess;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 305
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0

    .line 308
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->unbindService()V

    .line 310
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method
