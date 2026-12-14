.class public final Lorg/mozilla/gecko/EventDispatcher;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "EventDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/EventDispatcher$CallbackResult;,
        Lorg/mozilla/gecko/EventDispatcher$Message;,
        Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;,
        Lorg/mozilla/gecko/EventDispatcher$NativeCallbackDelegate;,
        Lorg/mozilla/gecko/EventDispatcher$QueryException;
    }
.end annotation


# static fields
.field private static final ATTACHED:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final DEFAULT_UI_EVENTS_COUNT:I = 0x80

.field private static final DETACHED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEventDispatcher"

.field private static final REATTACHING:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static sDispatchers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/EventDispatcher;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAttachedToGecko:Z

.field private final mListeners:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/BundleEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mName:Ljava/lang/String;

.field private final mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private mPendingMessages:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lorg/mozilla/gecko/EventDispatcher$Message;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmAttachedToGecko(Lorg/mozilla/gecko/EventDispatcher;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {v0}, Lorg/mozilla/gecko/EventDispatcher;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/EventDispatcher;->INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 100
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 53
    new-instance v0, Lorg/mozilla/gecko/MultiMap;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/MultiMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    .line 55
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 101
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getNativeQueue()Lorg/mozilla/gecko/NativeQueue;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 102
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 103
    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 105
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 53
    new-instance v0, Lorg/mozilla/gecko/MultiMap;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/MultiMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    .line 55
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 106
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->getNativeQueue()Lorg/mozilla/gecko/NativeQueue;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 107
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 108
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/gecko/NativeQueue;)V
    .locals 2

    .line 110
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 53
    new-instance v0, Lorg/mozilla/gecko/MultiMap;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/MultiMap;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    .line 55
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 111
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 112
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    .line 113
    return-void
.end method

.method public static byName(Ljava/lang/String;)Lorg/mozilla/gecko/EventDispatcher;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 88
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    monitor-enter v0

    .line 89
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/EventDispatcher;

    .line 91
    if-nez v1, :cond_0

    .line 92
    new-instance v1, Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/EventDispatcher;-><init>(Ljava/lang/String;)V

    .line 93
    sget-object v2, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    :cond_0
    monitor-exit v0

    return-object v1

    .line 97
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 390
    monitor-enter p0

    .line 391
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/gecko/EventDispatcher;->isReadyForDispatchingToGecko()Z

    move-result v0

    .line 392
    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/EventDispatcher;->hasGeckoListener(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 393
    invoke-static {p3}, Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;->wrap(Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/gecko/util/EventCallback;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToGecko(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 394
    monitor-exit p0

    return-void

    .line 396
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z

    .line 399
    return-void

    .line 396
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private native dispatchToGecko(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 404
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z

    move-result p1

    return p1
.end method

.method private dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Z)Z
    .locals 10

    .line 416
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v0

    .line 417
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/MultiMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 419
    invoke-static {p3}, Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;->wrap(Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/gecko/util/EventCallback;

    move-result-object p3

    .line 422
    iget-object p4, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {p4, p1}, Lorg/mozilla/gecko/MultiMap;->get(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lorg/mozilla/gecko/util/BundleEventListener;

    .line 423
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v9, Lorg/mozilla/gecko/EventDispatcher$2;

    move-object v3, v9

    move-object v4, p0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v3 .. v8}, Lorg/mozilla/gecko/EventDispatcher$2;-><init>(Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/gecko/util/BundleEventListener;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 424
    invoke-virtual {v1, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 434
    goto :goto_0

    .line 435
    :cond_0
    monitor-exit v0

    return v2

    .line 437
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 439
    if-nez p4, :cond_2

    .line 446
    iget-object p4, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    const-string v0, "dispatchToGecko"

    const-class v3, Ljava/lang/String;

    const-class v5, Lorg/mozilla/gecko/util/GeckoBundle;

    const-class v7, Lorg/mozilla/gecko/util/EventCallback;

    .line 454
    invoke-static {p3}, Lorg/mozilla/gecko/EventDispatcher$JavaCallbackDelegate;->wrap(Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/gecko/util/EventCallback;

    move-result-object v8

    move-object v4, p1

    move-object v6, p2

    filled-new-array/range {v3 .. v8}, [Ljava/lang/Object;

    move-result-object p1

    .line 446
    invoke-virtual {p4, p0, v0, p1}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 455
    return v2

    .line 459
    :cond_2
    iget-object p4, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    if-eqz p4, :cond_3

    .line 460
    iget-object p4, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    monitor-enter p4

    .line 461
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    new-instance v1, Lorg/mozilla/gecko/EventDispatcher$Message;

    invoke-direct {v1, p1, p2, p3}, Lorg/mozilla/gecko/EventDispatcher$Message;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-interface {v0, v1}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 462
    monitor-exit p4

    .line 463
    return v2

    .line 462
    :catchall_0
    move-exception p1

    monitor-exit p4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 466
    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "No listener for "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 467
    if-eqz p3, :cond_4

    .line 468
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 471
    :cond_4
    const-string p2, "GeckoEventDispatcher"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    const/4 p1, 0x0

    return p1

    .line 437
    :catchall_1
    move-exception p1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method private dispose(Z)V
    .locals 2

    .line 159
    sget-object v0, Lorg/mozilla/gecko/util/ThreadUtils;->sGeckoHandler:Landroid/os/Handler;

    .line 160
    if-nez v0, :cond_0

    .line 161
    return-void

    .line 164
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/EventDispatcher$1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/gecko/EventDispatcher$1;-><init>(Lorg/mozilla/gecko/EventDispatcher;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 173
    return-void
.end method

.method private flush([Ljava/lang/String;)V
    .locals 4

    .line 358
    new-instance v0, Ljava/util/HashSet;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 361
    iget-object p1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    monitor-enter p1

    .line 362
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 363
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    .line 364
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 367
    :goto_0
    invoke-interface {v1}, Ljava/util/Deque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 368
    invoke-interface {v1}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/EventDispatcher$Message;

    .line 369
    iget-object v2, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->type:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 370
    iget-object v2, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->type:Ljava/lang/String;

    iget-object v3, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/gecko/EventDispatcher$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-direct {p0, v2, v3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatchToThreads(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)Z

    goto :goto_0

    .line 372
    :cond_0
    iget-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    monitor-enter v2

    .line 373
    :try_start_1
    iget-object v3, p0, Lorg/mozilla/gecko/EventDispatcher;->mPendingMessages:Ljava/util/Deque;

    invoke-interface {v3, p1}, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V

    .line 374
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 377
    :cond_1
    return-void

    .line 364
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public static getInstance()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 66
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->INSTANCE:Lorg/mozilla/gecko/EventDispatcher;

    return-object v0
.end method

.method private native hasGeckoListener(Ljava/lang/String;)Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private isReadyForDispatchingToGecko()Z
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->isReady()Z

    move-result v0

    return v0
.end method

.method private query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;"
        }
    .end annotation

    .line 344
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;-><init>(Ljava/lang/String;)V

    .line 345
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 346
    return-object v0
.end method

.method private declared-synchronized setAttachedToGecko(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 132
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 133
    invoke-direct {p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 135
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    move v1, v0

    :cond_1
    iput-boolean v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    monitor-exit p0

    return-void

    .line 131
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 216
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 217
    return-void
.end method

.method protected native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 484
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 485
    return-void
.end method

.method public hasListener(Ljava/lang/String;)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 477
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v0

    .line 478
    :try_start_0
    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/MultiMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    .line 479
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 280
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryBoolean(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 292
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation

    .line 327
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ">;"
        }
    .end annotation

    .line 340
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 303
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryString(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 315
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 257
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 269
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public varargs registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V
    .locals 5

    .line 177
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 178
    :try_start_1
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 182
    iget-object v4, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v4, v3, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 178
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 184
    :cond_0
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/EventDispatcher;->flush([Ljava/lang/String;)V

    .line 185
    monitor-exit v0

    .line 188
    nop

    .line 189
    return-void

    .line 185
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 186
    :catch_0
    move-exception p1

    .line 187
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid new list type"

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public shutdown()V
    .locals 4

    .line 145
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 149
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mAttachedToGecko:Z

    .line 150
    invoke-virtual {p0}, Lorg/mozilla/gecko/EventDispatcher;->shutdownNative()V

    .line 151
    invoke-direct {p0, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispose(Z)V

    .line 153
    sget-object v0, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    monitor-enter v0

    .line 154
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/EventDispatcher;->sDispatchers:Ljava/util/Map;

    iget-object v2, p0, Lorg/mozilla/gecko/EventDispatcher;->mName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    monitor-exit v0

    .line 156
    return-void

    .line 155
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 146
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Only named EventDispatcher\'s can be shut down."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected native shutdownNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "Shutdown"
    .end annotation
.end method

.method public varargs unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V
    .locals 5

    .line 193
    iget-object v0, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    monitor-enter v0

    .line 194
    :try_start_0
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 195
    iget-object v4, p0, Lorg/mozilla/gecko/EventDispatcher;->mListeners:Lorg/mozilla/gecko/MultiMap;

    invoke-virtual {v4, v3, p1}, Lorg/mozilla/gecko/MultiMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 194
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 199
    :cond_0
    monitor-exit v0

    .line 200
    return-void

    .line 199
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
