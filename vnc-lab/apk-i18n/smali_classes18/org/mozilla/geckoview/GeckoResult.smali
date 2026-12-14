.class public Lorg/mozilla/geckoview/GeckoResult;
.super Ljava/lang/Object;
.source "GeckoResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$Dispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$OnValueListener;,
        Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;,
        Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;,
        Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;,
        Lorg/mozilla/geckoview/GeckoResult$Consumer;,
        Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;,
        Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;,
        Lorg/mozilla/geckoview/GeckoResult$AllOfResult;,
        Lorg/mozilla/geckoview/GeckoResult$UncaughtException;,
        Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoResult"


# instance fields
.field private mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

.field private mComplete:Z

.field private final mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

.field private mError:Ljava/lang/Throwable;

.field private mIsUncaughtError:Z

.field private mListeners:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Lorg/mozilla/geckoview/GeckoResult$Dispatcher;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;>;"
        }
    .end annotation
.end field

.field private mParent:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "*>;"
        }
    .end annotation
.end field

.field private mValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$MlKmBRc7OFSNFO_lqyQawTujEfc(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$completeFrom$0(Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RSMFUiF1WOSdRYzVpkHVi_6SBnU(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->lambda$thenInternal$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mhoHpXuKv-UQ3VyvIJK7DRsN8_k(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$cancel$0(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    .line 299
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 300
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    goto :goto_0

    .line 301
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 302
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    goto :goto_0

    .line 303
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v0

    invoke-interface {v0}, Lorg/mozilla/gecko/util/IXPCOMEventTarget;->isOnCurrentThread()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 304
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;

    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->launcherThread()Lorg/mozilla/gecko/util/IXPCOMEventTarget;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoResult$XPCOMEventTargetDispatcher;-><init>(Lorg/mozilla/gecko/util/IXPCOMEventTarget;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    goto :goto_0

    .line 306
    :cond_2
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 308
    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .locals 1

    .line 317
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    .line 318
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 319
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;)V"
        }
    .end annotation

    .line 328
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 329
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 330
    return-void
.end method

.method public static allOf(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TV;>;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "TV;>;>;"
        }
    .end annotation

    .line 720
    if-nez p0, :cond_0

    .line 721
    const/4 p0, 0x0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 724
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoResult$AllOfResult;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public static varargs allOf([Lorg/mozilla/geckoview/GeckoResult;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">([",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TV;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "TV;>;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 698
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->allOf(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static allow()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 278
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public static deny()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 271
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method private dispatchLocked()V
    .locals 4

    .line 773
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-eqz v0, :cond_4

    .line 777
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 778
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    if-nez v0, :cond_0

    .line 783
    return-void

    .line 781
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 786
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    if-eqz v0, :cond_3

    .line 790
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1}, Landroidx/collection/SimpleArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 791
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v1, v0}, Landroidx/collection/SimpleArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    .line 792
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v2, v0}, Landroidx/collection/SimpleArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 793
    new-instance v3, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda8;

    invoke-direct {v3, v2}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda8;-><init>(Ljava/util/ArrayList;)V

    invoke-interface {v1, v3}, Lorg/mozilla/geckoview/GeckoResult$Dispatcher;->dispatch(Ljava/lang/Runnable;)V

    .line 790
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 800
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0}, Landroidx/collection/SimpleArrayMap;->clear()V

    .line 801
    return-void

    .line 787
    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Shouldn\'t have listeners with null dispatcher"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 774
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot dispatch unless result is complete"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Throwable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 355
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 356
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 357
    return-object v0
.end method

.method public static fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(TU;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 341
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 342
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 343
    return-object v0
.end method

.method private haveError()Z
    .locals 1

    .line 1019
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private haveValue()Z
    .locals 1

    .line 1015
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$accept$0(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 489
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 490
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$accept$1(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 497
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 498
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$cancel$0(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1050
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1052
    :try_start_0
    new-instance v0, Ljava/util/concurrent/CancellationException;

    invoke-direct {v0}, Ljava/util/concurrent/CancellationException;-><init>()V

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1055
    goto :goto_0

    .line 1053
    :catch_0
    move-exception v0

    .line 1057
    :cond_0
    :goto_0
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$completeFrom$0(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 818
    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 819
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    goto :goto_0

    .line 821
    :cond_0
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 822
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 824
    :goto_0
    return-void
.end method

.method static synthetic lambda$dispatchLocked$0(Ljava/util/ArrayList;)V
    .locals 1

    .line 795
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 796
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 797
    goto :goto_0

    .line 798
    :cond_0
    return-void
.end method

.method static synthetic lambda$finally_$0(Ljava/lang/Runnable;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 519
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 520
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$finally_$1(Ljava/lang/Runnable;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 524
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 525
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$map$0(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 420
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;->onValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$map$1(Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 423
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;->onException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$thenInternal$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V
    .locals 1

    .line 591
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 592
    if-eqz p2, :cond_0

    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    invoke-interface {p2, p3}, Lorg/mozilla/geckoview/GeckoResult$OnValueListener;->onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_1

    .line 593
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 596
    if-eqz p3, :cond_2

    .line 597
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    invoke-interface {p3, p2}, Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;->onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_1

    .line 599
    :cond_2
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    iput-boolean p2, p1, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 600
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 611
    :goto_1
    goto :goto_2

    .line 595
    :cond_3
    new-instance p2, Ljava/lang/AssertionError;

    invoke-direct {p2}, Ljava/lang/AssertionError;-><init>()V

    throw p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 602
    :catchall_0
    move-exception p2

    .line 603
    iget-boolean p3, p1, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-nez p3, :cond_4

    .line 604
    const/4 p3, 0x1

    iput-boolean p3, p1, Lorg/mozilla/geckoview/GeckoResult;->mIsUncaughtError:Z

    .line 605
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    goto :goto_2

    .line 606
    :cond_4
    instance-of p1, p2, Ljava/lang/RuntimeException;

    if-nez p1, :cond_5

    .line 612
    :goto_2
    return-void

    .line 609
    :cond_5
    check-cast p2, Ljava/lang/RuntimeException;

    throw p2
.end method

.method private nativeThen(Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 633
    sget-object v0, Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;->sInstance:Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;

    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoResult$1;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V

    new-instance p1, Lorg/mozilla/geckoview/GeckoResult$2;

    invoke-direct {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoResult$2;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$GeckoCallback;)V

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 649
    return-void
.end method

.method private static objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 367
    if-eq p0, p1, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$Dispatcher;",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
            "TT;TU;>;",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
            "TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 581
    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 582
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "At least one listener should be non-null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 585
    :cond_1
    :goto_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 586
    iput-object p0, v0, Lorg/mozilla/geckoview/GeckoResult;->mParent:Lorg/mozilla/geckoview/GeckoResult;

    .line 587
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0, p2, p3}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)V

    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Ljava/lang/Runnable;)V

    .line 613
    return-object v0
.end method

.method private declared-synchronized thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Ljava/lang/Runnable;)V
    .locals 3

    monitor-enter p0

    .line 618
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-eqz v0, :cond_0

    .line 619
    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoResult$Dispatcher;->dispatch(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 621
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 622
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0, p1, v1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mListeners:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 626
    :goto_0
    monitor-exit p0

    return-void

    .line 617
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 465
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 486
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 487
    move-object v1, v0

    goto :goto_0

    .line 488
    :cond_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 494
    :goto_0
    if-nez p2, :cond_1

    .line 495
    goto :goto_1

    .line 496
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V

    .line 501
    :goto_1
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized cancel()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 1041
    :try_start_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1045
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    if-eqz v0, :cond_1

    .line 1046
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    .line 1047
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;->cancel()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1048
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1046
    monitor-exit p0

    return-object v0

    .line 1061
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mParent:Lorg/mozilla/geckoview/GeckoResult;

    if-eqz v0, :cond_2

    .line 1062
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mParent:Lorg/mozilla/geckoview/GeckoResult;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoResult;->cancel()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1065
    :cond_2
    :try_start_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1042
    :cond_3
    :goto_0
    :try_start_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1040
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized complete(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 893
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-nez v0, :cond_0

    .line 897
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 898
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 900
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->dispatchLocked()V

    .line 901
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 902
    monitor-exit p0

    return-void

    .line 894
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "result is already complete"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 892
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized completeExceptionally(Ljava/lang/Throwable;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    monitor-enter p0

    .line 913
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-nez v0, :cond_1

    .line 917
    if-eqz p1, :cond_0

    .line 921
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 922
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    .line 924
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->dispatchLocked()V

    .line 925
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 926
    monitor-exit p0

    return-void

    .line 918
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Throwable must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 914
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "result is already complete"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 912
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;)V"
        }
    .end annotation

    .line 809
    if-nez p1, :cond_0

    .line 810
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 811
    return-void

    .line 814
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    .line 815
    sget-object v0, Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;->sInstance:Lorg/mozilla/geckoview/GeckoResult$DirectDispatcher;

    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-direct {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Ljava/lang/Runnable;)V

    .line 825
    return-void
.end method

.method public declared-synchronized equals(Ljava/lang/Object;)Z
    .locals 3

    monitor-enter p0

    .line 372
    :try_start_0
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoResult;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 373
    check-cast p1, Lorg/mozilla/geckoview/GeckoResult;

    .line 374
    iget-boolean v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    iget-boolean v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-ne v0, v2, :cond_0

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    .line 375
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/GeckoResult;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    .line 376
    invoke-static {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->objectEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 374
    :goto_0
    monitor-exit p0

    return v1

    .line 379
    :cond_1
    monitor-exit p0

    return v1

    .line 371
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public exceptionally(Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
            "TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 438
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public finally_(Ljava/lang/Runnable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 517
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    .line 522
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda6;

    invoke-direct {v1, p1}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    .line 527
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public getLooper()Landroid/os/Looper;
    .locals 1

    .line 656
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    instance-of v0, v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    if-nez v0, :cond_0

    goto :goto_0

    .line 660
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    check-cast v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoResult$HandlerDispatcher;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0

    .line 657
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 532
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "TT;>;",
            "Lorg/mozilla/geckoview/GeckoResult$Consumer<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 539
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 540
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 541
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 544
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 545
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    invoke-interface {p2, p1}, Lorg/mozilla/geckoview/GeckoResult$Consumer;->accept(Ljava/lang/Object;)V

    .line 546
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 549
    :cond_1
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized hashCode()I
    .locals 3

    monitor-enter p0

    .line 362
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 362
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueMapper<",
            "TT;TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 403
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueMapper<",
            "TT;TU;>;",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 420
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    new-instance v1, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)V

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 422
    :goto_0
    if-eqz p2, :cond_1

    .line 423
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2}, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)V

    goto :goto_1

    .line 424
    :cond_1
    nop

    .line 425
    :goto_1
    invoke-virtual {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized poll()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    monitor-enter p0

    .line 840
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    .line 844
    const-wide v0, 0x7fffffffffffffffL

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->poll(J)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 841
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    const-string v1, "Cannot poll indefinitely from thread with Looper"

    invoke-direct {v0, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 839
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized poll(J)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    monitor-enter p0

    .line 862
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 863
    move-wide v2, p1

    .line 864
    :goto_0
    iget-boolean v4, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_0

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_0

    .line 866
    :try_start_1
    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 868
    goto :goto_1

    .line 867
    :catch_0
    move-exception v2

    .line 870
    :goto_1
    :try_start_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    sub-long v2, p1, v2

    goto :goto_0

    .line 873
    :cond_0
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mComplete:Z

    if-eqz p1, :cond_2

    .line 877
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;->haveError()Z

    move-result p1

    if-nez p1, :cond_1

    .line 881
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mValue:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p1

    .line 878
    :cond_1
    :try_start_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mError:Ljava/lang/Throwable;

    throw p1

    .line 874
    :cond_2
    new-instance p1, Ljava/util/concurrent/TimeoutException;

    invoke-direct {p1}, Ljava/util/concurrent/TimeoutException;-><init>()V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 861
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setCancellationDelegate(Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;)V
    .locals 0

    .line 1074
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult;->mCancellationDelegate:Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;

    .line 1075
    return-void
.end method

.method public then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
            "TT;TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 391
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult$OnValueListener<",
            "TT;TU;>;",
            "Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener<",
            "TU;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TU;>;"
        }
    .end annotation

    .line 570
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    if-eqz v0, :cond_0

    .line 574
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult;->mDispatcher:Lorg/mozilla/geckoview/GeckoResult$Dispatcher;

    invoke-direct {p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->thenInternal(Lorg/mozilla/geckoview/GeckoResult$Dispatcher;Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 571
    :cond_0
    new-instance p1, Ljava/lang/IllegalThreadStateException;

    const-string p2, "Must have a Handler"

    invoke-direct {p1, p2}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public withHandler(Landroid/os/Handler;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Handler;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;"
        }
    .end annotation

    .line 672
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>(Landroid/os/Handler;)V

    .line 673
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 674
    return-object v0
.end method
