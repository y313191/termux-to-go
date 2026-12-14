.class public final Lorg/mozilla/gecko/util/XPCOMEventTarget;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "XPCOMEventTarget.java"

# interfaces
.implements Lorg/mozilla/gecko/util/IXPCOMEventTarget;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;,
        Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

.field private static mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;


# direct methods
.method static bridge synthetic -$$Nest$smgetTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->getTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 30
    const/4 v0, 0x0

    sput-object v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 39
    sput-object v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    return-void
.end method

.method public static assertNotOnLauncherThread()V
    .locals 0

    .line 68
    return-void
.end method

.method public static assertOnLauncherThread()V
    .locals 0

    .line 62
    return-void
.end method

.method private native dispatchNative(Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;)V
.end method

.method private static declared-synchronized getTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 4

    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    monitor-enter v0

    .line 71
    :try_start_0
    const-string v1, "launcher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 72
    sget-object p0, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 73
    :cond_0
    :try_start_1
    const-string v1, "main"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 74
    sget-object p0, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 76
    :cond_1
    :try_start_2
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Attempt to assign to unknown thread named "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 70
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static synthetic lambda$setTarget$0(Ljava/lang/String;)V
    .locals 1

    .line 95
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 96
    return-void
.end method

.method public static declared-synchronized launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 3

    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;

    const-string v2, "launcher"

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 36
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 32
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized mainThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    .locals 3

    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    monitor-enter v0

    .line 24
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    if-nez v1, :cond_0

    .line 25
    new-instance v1, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;

    const-string v2, "main"

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/XPCOMEventTarget$AsyncProxy;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 27
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 23
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static declared-synchronized resolveAndDispatch(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    monitor-enter v0

    .line 107
    :try_start_0
    invoke-static {p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->getTarget(Ljava/lang/String;)Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object p0

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    monitor-exit v0

    return-void

    .line 106
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static native resolveAndDispatchNative(Ljava/lang/String;Ljava/lang/Runnable;)V
.end method

.method public static runOnLauncherThread(Ljava/lang/Runnable;)V
    .locals 2

    .line 48
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    .line 49
    invoke-interface {v0}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->isOnCurrentThread()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 51
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 52
    return-void

    .line 55
    :cond_0
    invoke-interface {v0, p0}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->execute(Ljava/lang/Runnable;)V

    .line 56
    return-void
.end method

.method private static declared-synchronized setTarget(Ljava/lang/String;Lorg/mozilla/gecko/util/XPCOMEventTarget;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const-class v0, Lorg/mozilla/gecko/util/XPCOMEventTarget;

    monitor-enter v0

    .line 82
    :try_start_0
    const-string v1, "main"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 83
    sput-object p1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    goto :goto_0

    .line 84
    :cond_0
    const-string v1, "launcher"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 85
    sput-object p1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mLauncherThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    .line 92
    :goto_0
    sget-object v1, Lorg/mozilla/gecko/util/XPCOMEventTarget;->mMainThread:Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    if-eq v1, p1, :cond_1

    .line 93
    new-instance v1, Lorg/mozilla/gecko/util/XPCOMEventTarget$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/util/XPCOMEventTarget$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    :cond_1
    monitor-exit v0

    return-void

    .line 87
    :cond_2
    :try_start_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempt to assign to unknown thread named "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method protected native disposeNative()V
.end method

.method public execute(Ljava/lang/Runnable;)V
    .locals 1

    .line 20
    new-instance v0, Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->dispatchNative(Lorg/mozilla/gecko/util/XPCOMEventTarget$JNIRunnable;)V

    .line 21
    return-void
.end method

.method public native isOnCurrentThread()Z
.end method
