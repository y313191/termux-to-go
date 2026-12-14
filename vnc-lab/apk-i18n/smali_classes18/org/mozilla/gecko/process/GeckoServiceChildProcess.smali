.class public Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.super Landroid/app/Service;
.source "GeckoServiceChildProcess.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;,
        Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ServiceChildProcess"

.field private static sOwnerProcessId:Ljava/lang/String;

.field private static sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

.field private static sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;


# instance fields
.field private mBinder:Landroid/os/Binder;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsOwnerProcessId()Ljava/lang/String;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sOwnerProcessId:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsProcessManager()Lorg/mozilla/gecko/process/IProcessManager;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsOwnerProcessId(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sOwnerProcessId:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsProcessManager(Lorg/mozilla/gecko/process/IProcessManager;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsState(Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;)V
    .locals 0

    sput-object p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 42
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->NEW:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private static getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;J)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 47
    :try_start_0
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    invoke-interface {v0, p0, p1, p2}, Lorg/mozilla/gecko/process/IProcessManager;->getEditableParent(Lorg/mozilla/gecko/IGeckoEditableChild;J)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 50
    goto :goto_0

    .line 48
    :catch_0
    move-exception p0

    .line 49
    const-string p1, "ServiceChildProcess"

    const-string p2, "Cannot get editable"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    :goto_0
    return-void
.end method

.method public static getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 219
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sProcessManager:Lorg/mozilla/gecko/process/IProcessManager;

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/process/IProcessManager;->getSurfaceAllocator(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected createBinder()Landroid/os/Binder;
    .locals 1

    .line 187
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ChildProcessBinder;-><init>()V

    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 202
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->stopSelf()V

    .line 203
    sget-object p1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->BOUND:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object p1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 204
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->mBinder:Landroid/os/Binder;

    if-nez p1, :cond_0

    .line 205
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->createBinder()Landroid/os/Binder;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->mBinder:Landroid/os/Binder;

    .line 207
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->mBinder:Landroid/os/Binder;

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 55
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCreate"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 58
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    .line 59
    const-string v1, ", process name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    :cond_0
    const-string v1, "ServiceChildProcess"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->NEW:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    if-ne v0, v1, :cond_1

    .line 69
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->CREATED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 71
    invoke-virtual {p0}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->setApplicationContext(Landroid/content/Context;)V

    .line 72
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->launch()Z

    .line 73
    return-void

    .line 66
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    .line 67
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Cannot reuse process %s: %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onDestroy()V
    .locals 2

    .line 194
    const-string v0, "ServiceChildProcess"

    const-string v1, "Destroying GeckoServiceChildProcess"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->DESTROYED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess;->sState:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 196
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 197
    return-void
.end method
