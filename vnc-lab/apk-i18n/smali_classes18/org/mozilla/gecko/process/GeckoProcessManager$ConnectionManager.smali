.class final Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoProcessManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoProcessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ConnectionManager"
.end annotation


# instance fields
.field private final mContentConnections:Landroidx/collection/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArraySet<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentPids:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/Integer;",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mNonContentConnections:Landroidx/collection/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArrayMap<",
            "Lorg/mozilla/gecko/process/GeckoProcessType;",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mNonStartedContentConnections:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;


# direct methods
.method public static synthetic $r8$lambda$2VtBohH2SK9Sv0lbg6OcI5S34S8(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onForeground$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$6HTHbEpdycgPWe2ji7468XaUyWo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->lambda$onBackground$0()V

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 460
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 461
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    .line 462
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0}, Landroidx/collection/SimpleArrayMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    .line 463
    new-instance v0, Landroidx/collection/ArraySet;

    invoke-direct {v0}, Landroidx/collection/ArraySet;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    .line 464
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    .line 465
    new-instance v0, Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0}, Lorg/mozilla/gecko/process/ServiceAllocator;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    .line 468
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 469
    invoke-static {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    goto :goto_0

    .line 471
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string v1, "attachTo"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    const-class v3, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;

    invoke-static {v0, v3, v1, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 474
    :goto_0
    return-void
.end method

.method private static native attachTo(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private getContentConnectionForStart(I)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 604
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 606
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 607
    sget-object v0, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object p1

    return-object p1

    .line 610
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 611
    sget-object v1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->FOREGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->setPriorityLevel(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;)Z

    .line 612
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->setChildId(I)V

    .line 613
    return-object v0
.end method

.method private getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;
    .locals 1

    .line 565
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 566
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 570
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getPid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    return-object p1

    .line 567
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Selector is not for content!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;
    .locals 2

    .line 576
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)V

    .line 578
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {p1, v0}, Landroidx/collection/ArraySet;->add(Ljava/lang/Object;)Z

    .line 580
    return-object v0
.end method

.method private getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 619
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 620
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 624
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 625
    if-nez v0, :cond_1

    .line 626
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p1, v0, :cond_0

    .line 627
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$GpuProcessConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;I)V

    goto :goto_0

    .line 629
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mServiceAllocator:Lorg/mozilla/gecko/process/ServiceAllocator;

    invoke-direct {v0, v1, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;-><init>(Lorg/mozilla/gecko/process/ServiceAllocator;Lorg/mozilla/gecko/process/GeckoProcessType;I)V

    .line 632
    :goto_0
    iget-object p2, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {p2, p1, v0}, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 633
    :cond_1
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->getChildId()I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_2

    .line 636
    invoke-virtual {v0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->setChildId(I)V

    .line 639
    :cond_2
    :goto_1
    return-object v0

    .line 621
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Content processes not supported by this method"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private synthetic lambda$onBackground$0()V
    .locals 0

    .line 481
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppBackgroundInternal()V

    return-void
.end method

.method private synthetic lambda$onForeground$0()V
    .locals 0

    .line 486
    invoke-direct {p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->onAppForegroundInternal()V

    return-void
.end method

.method private onAppBackgroundInternal()V
    .locals 2

    .line 493
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 495
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 496
    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->onAppBackground()V

    .line 497
    goto :goto_0

    .line 498
    :cond_0
    return-void
.end method

.method private onAppForegroundInternal()V
    .locals 2

    .line 501
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 503
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;

    .line 504
    invoke-virtual {v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$NonContentConnection;->onAppForeground()V

    .line 505
    goto :goto_0

    .line 506
    :cond_0
    return-void
.end method

.method private onBackground()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 481
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 482
    return-void
.end method

.method private onForeground()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 486
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->runOnLauncherThread(Ljava/lang/Runnable;)V

    .line 487
    return-void
.end method

.method private removeContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 3

    .line 509
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentConnections:Landroidx/collection/ArraySet;

    invoke-virtual {v0, p1}, Landroidx/collection/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 512
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    .line 517
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result v0
    :try_end_0
    .catch Lorg/mozilla/gecko/process/GeckoProcessManager$IncompleteChildConnectionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 522
    nop

    .line 524
    if-nez v0, :cond_0

    .line 525
    return-void

    .line 528
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 529
    if-eqz v1, :cond_2

    if-ne v1, p1, :cond_1

    goto :goto_0

    .line 530
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Integrity error - connection mismatch for pid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 531
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 533
    :cond_2
    :goto_0
    return-void

    .line 518
    :catch_0
    move-exception p1

    .line 521
    return-void

    .line 510
    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Attempt to remove non-registered connection"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected native disposeNative()V
.end method

.method public getConnectionForPreload(Lorg/mozilla/gecko/process/GeckoProcessType;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 654
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 655
    sget-object p1, Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;->BACKGROUND:Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;

    .line 656
    invoke-direct {p0, p1, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNewContentConnection(Lorg/mozilla/gecko/process/ServiceAllocator$PriorityLevel;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object p1

    .line 657
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonStartedContentConnections:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 658
    return-object p1

    .line 661
    :cond_0
    invoke-direct {p0, p1, v1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1
.end method

.method public getConnectionForStart(Lorg/mozilla/gecko/process/GeckoProcessType;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 1

    .line 645
    invoke-static {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 646
    invoke-direct {p0, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getContentConnectionForStart(I)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1

    .line 649
    :cond_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getNonContentConnection(Lorg/mozilla/gecko/process/GeckoProcessType;I)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    move-result-object p1

    return-object p1
.end method

.method public getExistingConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;
    .locals 2

    .line 585
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 587
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    .line 589
    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 590
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->getExistingContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$Selector;)Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    move-result-object p1

    return-object p1

    .line 593
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {p1, v0}, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    return-object p1
.end method

.method public onBindComplete(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 2

    .line 552
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 553
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getPid()I

    move-result v0

    .line 554
    if-eqz v0, :cond_0

    .line 559
    iget-object v1, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mContentPids:Landroidx/collection/SimpleArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast p1, Lorg/mozilla/gecko/process/GeckoProcessManager$ContentConnection;

    invoke-virtual {v1, v0, p1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 555
    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "PID is invalid even though our caller just successfully retrieved it after binding"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    .line 561
    :cond_1
    :goto_0
    return-void
.end method

.method public removeConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V
    .locals 3

    .line 536
    invoke-static {}, Lorg/mozilla/gecko/util/XPCOMEventTarget;->assertOnLauncherThread()V

    .line 538
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isContent(Lorg/mozilla/gecko/process/GeckoProcessType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 539
    invoke-direct {p0, p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->removeContentConnection(Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;)V

    .line 540
    return-void

    .line 543
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessManager$ConnectionManager;->mNonContentConnections:Landroidx/collection/ArrayMap;

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;

    .line 544
    if-ne v0, p1, :cond_1

    .line 548
    return-void

    .line 545
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Integrity error - connection mismatch for process type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 546
    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessManager$ChildConnection;->getType()Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/gecko/process/GeckoProcessType;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
