.class public Lorg/mozilla/gecko/GeckoThread;
.super Ljava/lang/Thread;
.source "GeckoThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoThread$InitInfo;,
        Lorg/mozilla/gecko/GeckoThread$State;,
        Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;
    }
.end annotation


# static fields
.field static final EXTRA_ARGS:Ljava/lang/String; = "args"

.field public static final FLAG_CHILD:I = 0x10

.field public static final FLAG_DEBUGGING:I = 0x1

.field public static final FLAG_DISABLE_LOW_MEMORY_DETECTION:I = 0x8

.field public static final FLAG_ENABLE_NATIVE_CRASHREPORTER:I = 0x4

.field private static final INSTANCE:Lorg/mozilla/gecko/GeckoThread;

.field private static final INVALID_FD:I = -0x1

.field private static final LOGTAG:Ljava/lang/String; = "GeckoThread"

.field public static final MAX_STATE:Lorg/mozilla/gecko/GeckoThread$State;

.field public static final MIN_STATE:Lorg/mozilla/gecko/GeckoThread$State;

.field private static final UI_THREAD_CALLBACK:Ljava/lang/Runnable;

.field private static final clsLoader:Ljava/lang/ClassLoader;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static msgQueue:Landroid/os/MessageQueue;
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private static sStateListeners:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;",
            ">;"
        }
    .end annotation
.end field

.field private static final sUiThreadCallbackTime:Ljava/util/concurrent/atomic/AtomicLong;

.field private static uiThreadId:I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field


# instance fields
.field private mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

.field private mInitialized:Z

.field private mMemoryController:Lorg/mozilla/gecko/process/MemoryController;


# direct methods
.method public static synthetic $r8$lambda$gar-17I8S1oTE6yv94S41iYCeMc(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/GeckoThread;->lambda$maybeRegisterMemoryController$0(Landroid/content/Context;Ljava/lang/Void;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r6gMpE9vk52NZwytPy25aIWyf_U(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/GeckoThread;->lambda$maybeRegisterMemoryController$2(Landroid/content/Context;Ljava/lang/Void;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsUiThreadCallbackTime()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sUiThreadCallbackTime:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smscheduleAndroidUiThreadCallback(J)V
    .locals 0

    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoThread;->scheduleAndroidUiThreadCallback(J)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 111
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 117
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->MIN_STATE:Lorg/mozilla/gecko/GeckoThread$State;

    .line 118
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->MAX_STATE:Lorg/mozilla/gecko/GeckoThread$State;

    .line 120
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide v1, 0x7fffffffffffffffL

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sUiThreadCallbackTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 122
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoThread$1;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->UI_THREAD_CALLBACK:Ljava/lang/Runnable;

    .line 138
    new-instance v0, Lorg/mozilla/gecko/GeckoThread;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoThread;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    .line 140
    const-class v0, Lorg/mozilla/gecko/GeckoThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->clsLoader:Ljava/lang/ClassLoader;

    .line 144
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    return-void
.end method

.method constructor <init>()V
    .locals 6

    .line 267
    const-string v3, "Gecko"

    const-wide/32 v4, 0x800000

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 268
    return-void
.end method

.method private static checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 754
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1}, Lorg/mozilla/gecko/NativeQueue;->checkAndSetState(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    .line 755
    if-eqz p0, :cond_0

    .line 756
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "State changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoThread"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 757
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->notifyStateListeners()V

    .line 759
    :cond_0
    return p0
.end method

.method public static native crash()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static createServices(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 829
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 830
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoThread;->nativeCreateServices(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 832
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    filled-new-array {v1, p0, v2, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoThread;

    const-string v1, "nativeCreateServices"

    invoke-static {v0, p1, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 841
    :goto_0
    return-void
.end method

.method public static native forceQuit()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static getActiveExtras()Landroid/os/Bundle;
    .locals 3

    .line 377
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    monitor-enter v0

    .line 378
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-boolean v1, v1, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    if-nez v1, :cond_0

    .line 379
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 381
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    sget-object v2, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    invoke-direct {v1, v2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    monitor-exit v0

    return-object v1

    .line 382
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getActiveFlags()I
    .locals 2

    .line 386
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    monitor-enter v0

    .line 387
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-boolean v1, v1, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    if-nez v1, :cond_0

    .line 388
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 391
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-object v1, v1, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    monitor-exit v0

    return v1

    .line 392
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getEnvFromExtras(Landroid/os/Bundle;)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 403
    if-nez p0, :cond_0

    .line 404
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 407
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 408
    if-eqz p0, :cond_1

    .line 409
    const-string v1, "env0"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 410
    const/4 v2, 0x1

    move v3, v2

    :goto_0
    if-eqz v1, :cond_1

    .line 414
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 415
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "env"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 410
    add-int/2addr v3, v2

    goto :goto_0

    .line 419
    :cond_1
    return-object v0
.end method

.method private getMainProcessArgs()[Ljava/lang/String;
    .locals 6

    .line 343
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 344
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 347
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 349
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-nez v2, :cond_0

    .line 350
    const-string v2, "-greomni"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    invoke-virtual {v0}, Landroid/content/Context;->getPackageResourcePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 354
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 355
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 359
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    const-string v2, "args"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 360
    if-eqz v0, :cond_2

    .line 361
    new-instance v2, Ljava/util/StringTokenizer;

    invoke-direct {v2, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 362
    :goto_0
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 363
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 368
    :cond_2
    const/4 v0, 0x0

    move v2, v0

    :goto_1
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "arg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 369
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 370
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 368
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 373
    :cond_3
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method static getNativeQueue()Lorg/mozilla/gecko/NativeQueue;
    .locals 1

    .line 114
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    return-object v0
.end method

.method public static init(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z
    .locals 1

    .line 277
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread;->initInternal(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z

    move-result p0

    return p0
.end method

.method private static initGeckoEnvironment()V
    .locals 3

    .line 330
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 331
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "zh_hk"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 332
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->useTraditionalChineseLocale(Landroid/content/res/Resources;)V

    .line 335
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    move-result v1

    if-nez v1, :cond_1

    .line 336
    invoke-static {}, Lorg/mozilla/gecko/GeckoSystemStateListener;->getInstance()Lorg/mozilla/gecko/GeckoSystemStateListener;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/GeckoSystemStateListener;->initialize(Landroid/content/Context;)V

    .line 339
    :cond_1
    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->loadGeckoLibs(Landroid/content/Context;)V

    .line 340
    return-void
.end method

.method private declared-synchronized initInternal(Lorg/mozilla/gecko/GeckoThread$InitInfo;)Z
    .locals 1

    monitor-enter p0

    .line 281
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 282
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    sput v0, Lorg/mozilla/gecko/GeckoThread;->uiThreadId:I

    .line 284
    iget-boolean v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 285
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 288
    :cond_0
    :try_start_1
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    .line 289
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z

    .line 290
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    monitor-exit p0

    return p1

    .line 280
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static isChildProcess()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 272
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    iget-object v0, v0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    .line 273
    if-eqz v0, :cond_0

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isLaunched()Z
    .locals 1

    .line 305
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 309
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    return v0
.end method

.method public static isState(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 710
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/NativeQueue$State;->is(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 721
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/NativeQueue$State;->isAtLeast(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateAtMost(Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 1

    .line 732
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->getState()Lorg/mozilla/gecko/NativeQueue$State;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/GeckoThread$State;->isAtLeast(Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result p0

    return p0
.end method

.method public static isStateBetween(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z
    .locals 0

    .line 744
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtMost(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic lambda$maybeRegisterMemoryController$0(Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    .line 581
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoThread;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    invoke-virtual {p1, p2}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 582
    return-void
.end method

.method static synthetic lambda$maybeRegisterMemoryController$1(Ljava/lang/Throwable;)V
    .locals 2

    .line 583
    const-string v0, "GeckoThread"

    const-string v1, "Unable to register the MemoryController"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$maybeRegisterMemoryController$2(Landroid/content/Context;Ljava/lang/Void;)V
    .locals 0

    .line 587
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoThread;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    invoke-virtual {p1, p2}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 588
    return-void
.end method

.method static synthetic lambda$maybeRegisterMemoryController$3(Ljava/lang/Throwable;)V
    .locals 2

    .line 589
    const-string v0, "GeckoThread"

    const-string v1, "Unable to unregister the MemoryController"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static launch()Z
    .locals 2

    .line 295
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 297
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->INITIAL:Lorg/mozilla/gecko/GeckoThread$State;

    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->LAUNCHED:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 298
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->INSTANCE:Lorg/mozilla/gecko/GeckoThread;

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoThread;->start()V

    .line 299
    const/4 v0, 0x1

    return v0

    .line 301
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static loadGeckoLibs(Landroid/content/Context;)V
    .locals 0

    .line 313
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadSQLiteLibs(Landroid/content/Context;)V

    .line 314
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadNSSLibs(Landroid/content/Context;)V

    .line 315
    invoke-static {p0}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadGeckoLibs(Landroid/content/Context;)V

    .line 316
    sget-object p0, Lorg/mozilla/gecko/GeckoThread$State;->LIBS_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 317
    return-void
.end method

.method private maybeRegisterMemoryController(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 553
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    .line 554
    return-void

    .line 557
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 558
    if-nez v0, :cond_1

    .line 559
    goto :goto_0

    .line 564
    :cond_1
    const-string v1, "MOZ_IN_AUTOMATION="

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 565
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 567
    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 570
    return-void

    .line 573
    :cond_2
    goto :goto_0

    .line 575
    :cond_3
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 577
    new-instance v0, Lorg/mozilla/gecko/process/MemoryController;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/MemoryController;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mMemoryController:Lorg/mozilla/gecko/process/MemoryController;

    .line 578
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;)V

    new-instance v2, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda1;-><init>()V

    .line 579
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 584
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->EXITING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/GeckoThread;Landroid/content/Context;)V

    new-instance p1, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda3;-><init>()V

    .line 585
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 590
    return-void
.end method

.method private static maybeStartGeckoProfiler(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 600
    nop

    .line 603
    nop

    .line 618
    nop

    .line 622
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 625
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x1

    const/high16 v3, 0x1000000

    move v4, v2

    move v5, v3

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 626
    if-nez v6, :cond_0

    .line 627
    goto :goto_0

    .line 630
    :cond_0
    const-string v7, "MOZ_PROFILER_STARTUP="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 632
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 633
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "0"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "n"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const-string v7, "N"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 637
    goto :goto_4

    .line 640
    :cond_1
    nop

    .line 641
    move v0, v2

    goto :goto_3

    :cond_2
    const-string v7, "MOZ_PROFILER_STARTUP_INTERVAL="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 643
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 646
    :try_start_0
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 647
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 650
    goto :goto_1

    .line 648
    :catch_0
    move-exception v6

    .line 651
    :goto_1
    goto :goto_3

    :cond_3
    const-string v7, "MOZ_PROFILER_STARTUP_ENTRIES="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 653
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 656
    :try_start_1
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 658
    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 661
    goto :goto_2

    .line 659
    :catch_1
    move-exception v6

    goto :goto_2

    .line 662
    :cond_4
    const-string v7, "MOZ_PROFILER_STARTUP_FILTERS="

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 663
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v6, ","

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 662
    :cond_5
    :goto_2
    nop

    .line 665
    :goto_3
    goto/16 :goto_0

    .line 667
    :cond_6
    :goto_4
    if-eqz v0, :cond_7

    .line 668
    invoke-static {v1, v4, v5}, Lorg/mozilla/gecko/GeckoJavaSampler;->start([Ljava/lang/Object;II)V

    .line 670
    :cond_7
    return-void
.end method

.method private static native nativeCreateServices(Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "CreateServices"
    .end annotation
.end method

.method private static native nativeOnPause()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "OnPause"
    .end annotation
.end method

.method private static native nativeOnResume()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "OnResume"
    .end annotation
.end method

.method private static notifyStateListeners()V
    .locals 5

    .line 788
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    monitor-enter v0

    .line 789
    :try_start_0
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 790
    sget-object v2, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;

    .line 791
    iget-object v4, v3, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->state:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 792
    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 793
    goto :goto_0

    .line 796
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->complete(Ljava/lang/Object;)V

    .line 797
    goto :goto_0

    .line 799
    :cond_1
    sput-object v1, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    .line 800
    monitor-exit v0

    .line 801
    return-void

    .line 800
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static onPause()V
    .locals 4

    .line 807
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 808
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnPause()V

    goto :goto_0

    .line 810
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    const-string v3, "nativeOnPause"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 812
    :goto_0
    return-void
.end method

.method public static onResume()V
    .locals 4

    .line 818
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 819
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->nativeOnResume()V

    goto :goto_0

    .line 821
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    const-string v3, "nativeOnResume"

    invoke-static {v0, v2, v3, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 823
    :goto_0
    return-void
.end method

.method private processType()I
    .locals 1

    .line 424
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    if-eqz v0, :cond_0

    .line 425
    const/4 v0, 0x2

    return v0

    .line 426
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v0, v0, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    .line 427
    const/4 v0, 0x1

    return v0

    .line 429
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static pumpMessageLoop(Landroid/os/Message;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 674
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 676
    iget-object v1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-ne v1, v0, :cond_0

    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 678
    const/4 p0, 0x0

    return p0

    .line 681
    :cond_0
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_1

    .line 682
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->quit()V

    goto :goto_0

    .line 684
    :cond_1
    invoke-virtual {p0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    .line 687
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 866
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 867
    return-void
.end method

.method public static varargs queueNativeCall(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 878
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 879
    return-void
.end method

.method public static varargs queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/GeckoThread$State;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 904
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/NativeQueue;->queueUntil(Lorg/mozilla/gecko/NativeQueue$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 905
    return-void
.end method

.method public static varargs queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 891
    sget-object v0, Lorg/mozilla/gecko/GeckoThread;->sNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/mozilla/gecko/NativeQueue;->queueUntil(Lorg/mozilla/gecko/NativeQueue$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 892
    return-void
.end method

.method private static requestUiThreadCallback(J)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 854
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoThread;->scheduleAndroidUiThreadCallback(J)V

    .line 855
    return-void
.end method

.method static native runUiThreadCallback()J
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation
.end method

.method private static scheduleAndroidUiThreadCallback(J)V
    .locals 4

    .line 691
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    .line 693
    sget-object v2, Lorg/mozilla/gecko/GeckoThread;->sUiThreadCallbackTime:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v3, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Lorg/mozilla/gecko/GeckoThread$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v2, v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicLong;->getAndAccumulate(JLjava/util/function/LongBinaryOperator;)J

    move-result-wide v2

    .line 694
    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 697
    return-void

    .line 700
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->UI_THREAD_CALLBACK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 701
    return-void
.end method

.method private static setState(Lorg/mozilla/gecko/GeckoThread$State;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 749
    const/4 v0, 0x0

    invoke-static {v0, p0}, Lorg/mozilla/gecko/GeckoThread;->checkAndSetState(Lorg/mozilla/gecko/GeckoThread$State;Lorg/mozilla/gecko/GeckoThread$State;)Z

    .line 750
    return-void
.end method

.method public static speculativeConnect(Ljava/lang/String;)V
    .locals 3

    .line 770
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string v1, "speculativeConnectNative"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-class v2, Lorg/mozilla/gecko/GeckoThread;

    invoke-static {v0, v2, v1, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 771
    return-void
.end method

.method private static native speculativeConnectNative(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "SpeculativeConnect"
    .end annotation
.end method

.method private static useTraditionalChineseLocale(Landroid/content/res/Resources;)V
    .locals 2

    .line 322
    sget-object v0, Ljava/util/Locale;->TRADITIONAL_CHINESE:Ljava/util/Locale;

    .line 323
    invoke-static {v0}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    .line 324
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 325
    iput-object v0, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 326
    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    .line 327
    return-void
.end method

.method public static waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/GeckoThread$State;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 775
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;-><init>(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 776
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 777
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/GeckoThread$StateGeckoResult;->complete(Ljava/lang/Object;)V

    .line 778
    return-object v0

    .line 781
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    monitor-enter p0

    .line 782
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoThread;->sStateListeners:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 783
    monitor-exit p0

    .line 784
    return-object v0

    .line 783
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 435
    const-string v0, "GeckoThread"

    const-string v1, "preparing to run Gecko"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 438
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoThread;->msgQueue:Landroid/os/MessageQueue;

    .line 439
    sput-object p0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoThread:Ljava/lang/Thread;

    .line 440
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 443
    new-instance v0, Lorg/mozilla/gecko/GeckoThread$2;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/GeckoThread$2;-><init>(Lorg/mozilla/gecko/GeckoThread;)V

    .line 456
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 459
    monitor-enter p0

    .line 460
    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 462
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 464
    :goto_1
    goto :goto_0

    .line 463
    :catch_0
    move-exception v1

    goto :goto_1

    .line 466
    :cond_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 468
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 469
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->extras:Landroid/os/Bundle;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->getEnvFromExtras(Landroid/os/Bundle;)Ljava/util/ArrayList;

    move-result-object v5

    .line 475
    const-string v1, "MOZ_CRASHREPORTER=1"

    invoke-interface {v5, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v8, 0x0

    if-nez v1, :cond_3

    const-string v1, "MOZ_CRASHREPORTER_DISABLE=1"

    invoke-interface {v5, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 478
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_2

    .line 480
    const-string v1, "MOZ_CRASHREPORTER_DISABLE=1"

    invoke-interface {v5, v8, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_2

    .line 481
    :cond_2
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    .line 486
    :cond_3
    :goto_2
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v1, v1, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    if-eqz v1, :cond_4

    .line 487
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MOZ_ANDROID_USER_SERIAL_NUMBER="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v3, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->userSerialNumber:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v8, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 490
    :cond_4
    invoke-direct {p0, v5}, Lorg/mozilla/gecko/GeckoThread;->maybeRegisterMemoryController(Ljava/util/List;)V

    .line 494
    invoke-static {v5}, Lorg/mozilla/gecko/GeckoThread;->maybeStartGeckoProfiler(Ljava/util/List;)V

    .line 496
    invoke-static {v2}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->loadMozGlue(Landroid/content/Context;)V

    .line 497
    sget-object v1, Lorg/mozilla/gecko/GeckoThread$State;->MOZGLUE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 499
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isChildProcess()Z

    move-result v1

    .line 501
    nop

    .line 504
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->prefs:Ljava/util/Map;

    iget-object v3, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-boolean v7, v3, Lorg/mozilla/gecko/GeckoThread$InitInfo;->xpcshell:Z

    .line 501
    move v3, v1

    invoke-static/range {v2 .. v7}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->setupGeckoEnvironment(Landroid/content/Context;ZLjava/lang/String;Ljava/util/Collection;Ljava/util/Map;Z)V

    .line 509
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->initGeckoEnvironment()V

    .line 511
    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-eqz v2, :cond_5

    .line 513
    const-wide/16 v4, 0x1388

    :try_start_3
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1

    .line 515
    goto :goto_3

    .line 514
    :catch_1
    move-exception v2

    .line 518
    :cond_5
    :goto_3
    const-string v2, "GeckoThread"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "zerdatime "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " - runGecko"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    if-eqz v1, :cond_6

    iget-object v2, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v2, v2, Lorg/mozilla/gecko/GeckoThread$InitInfo;->args:[Ljava/lang/String;

    goto :goto_4

    :cond_6
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoThread;->getMainProcessArgs()[Ljava/lang/String;

    move-result-object v2

    .line 522
    :goto_4
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget v4, v4, Lorg/mozilla/gecko/GeckoThread$InitInfo;->flags:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_7

    .line 523
    const-string v4, "GeckoThread"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RunGecko - args = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-static {v6, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    :cond_7
    iget-object v4, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v4, v4, Lorg/mozilla/gecko/GeckoThread$InitInfo;->fds:[I

    .line 528
    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoThread;->processType()I

    move-result v5

    if-eqz v1, :cond_8

    const/4 v6, 0x0

    goto :goto_5

    :cond_8
    iget-object v6, p0, Lorg/mozilla/gecko/GeckoThread;->mInitInfo:Lorg/mozilla/gecko/GeckoThread$InitInfo;

    iget-object v6, v6, Lorg/mozilla/gecko/GeckoThread$InitInfo;->outFilePath:Ljava/lang/String;

    .line 527
    :goto_5
    invoke-static {v2, v4, v5, v6}, Lorg/mozilla/gecko/mozglue/GeckoLoader;->nativeRun([Ljava/lang/String;[IILjava/lang/String;)V

    .line 531
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->RESTARTING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->isState(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v2

    .line 532
    sget-object v4, Lorg/mozilla/gecko/GeckoThread$State;->EXITED:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoThread;->setState(Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 534
    new-instance v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v4, v3}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 535
    const-string v3, "restart"

    invoke-virtual {v4, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 536
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v2

    const-string v3, "Gecko:Exited"

    invoke-virtual {v2, v3, v4}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 539
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/os/MessageQueue;->removeIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 541
    if-eqz v1, :cond_9

    .line 544
    invoke-static {v8}, Ljava/lang/System;->exit(I)V

    .line 546
    :cond_9
    return-void

    .line 466
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method
