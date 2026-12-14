.class final Lorg/mozilla/geckoview/GeckoSession$Window;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoSession.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Window"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;
    }
.end annotation


# instance fields
.field private mBinder:Landroid/os/Binder;

.field private mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private mOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field public final runtime:Lorg/mozilla/geckoview/GeckoRuntime;


# direct methods
.method static bridge synthetic -$$Nest$mprintToPdf(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoResult;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$Window;->printToPdf(Lorg/mozilla/geckoview/GeckoResult;J)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V
    .locals 0

    .line 1450
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 1451
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 1452
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 1453
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 1454
    return-void
.end method

.method static synthetic lambda$onHideDynamicToolbar$0(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 1

    .line 1732
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1733
    if-nez p0, :cond_0

    .line 1734
    return-void

    .line 1736
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object v0

    .line 1737
    if-eqz v0, :cond_1

    .line 1738
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onHideDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1740
    :cond_1
    return-void
.end method

.method static synthetic lambda$onLoadRequest$0(Ljava/lang/Double;)V
    .locals 1

    .line 1625
    const-string v0, "GeckoSession.onLoadRequest"

    invoke-static {v0, p0}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;)V

    return-void
.end method

.method static synthetic lambda$onShowDynamicToolbar$0(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 1

    .line 1716
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1717
    if-nez p0, :cond_0

    .line 1718
    return-void

    .line 1720
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object v0

    .line 1721
    if-eqz v0, :cond_1

    .line 1722
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onShowDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1724
    :cond_1
    return-void
.end method

.method static synthetic lambda$performHapticFeedback$0(Lorg/mozilla/geckoview/GeckoSession$Window;I)V
    .locals 0

    .line 1748
    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1749
    if-nez p0, :cond_0

    .line 1750
    return-void

    .line 1752
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/HapticFeedbackController;->performHapticFeedback(I)V

    .line 1753
    return-void
.end method

.method private native nativeClose()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
        stubName = "Close"
    .end annotation
.end method

.method private native nativeDisposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
        stubName = "DisposeNative"
    .end annotation
.end method

.method private onHideDynamicToolbar()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1729
    nop

    .line 1730
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1741
    return-void
.end method

.method private onLoadRequest(Ljava/lang/String;IILjava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/lang/String;",
            "ZZ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1622
    invoke-static {}, Lorg/mozilla/geckoview/ProfilerController;->getProfilerTime()Ljava/lang/Double;

    move-result-object v0

    .line 1623
    new-instance v5, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;

    invoke-direct {v5, v0}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Double;)V

    .line 1628
    move-object v0, p0

    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;

    .line 1629
    if-nez v3, :cond_0

    .line 1631
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    return-object v1

    .line 1633
    :cond_0
    new-instance v12, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v12}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 1635
    new-instance v13, Lorg/mozilla/geckoview/GeckoSession$Window$1;

    move-object v1, v13

    move-object v2, p0

    move-object v4, v12

    move-object v6, p1

    move-object/from16 v7, p4

    move/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-direct/range {v1 .. v11}, Lorg/mozilla/geckoview/GeckoSession$Window$1;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;IIZZ)V

    invoke-static {v13}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThread(Ljava/lang/Runnable;)V

    .line 1696
    return-object v12
.end method

.method private declared-synchronized onReady(Lorg/mozilla/gecko/NativeQueue;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    monitor-enter p0

    .line 1599
    if-nez p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1598
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 1599
    :cond_0
    :goto_0
    if-eqz p1, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v0, p1, :cond_2

    .line 1600
    :cond_1
    monitor-exit p0

    return-void

    .line 1603
    :cond_2
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    sget-object v2, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/NativeQueue;->checkAndSetState(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez p1, :cond_3

    .line 1604
    const-string p1, "GeckoSession"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "zerdatime "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - chrome startup finished"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1606
    :cond_3
    monitor-exit p0

    return-void

    .line 1598
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method private onShowDynamicToolbar()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1713
    nop

    .line 1714
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1725
    return-void
.end method

.method public static native open(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/String;Ljava/lang/String;Z)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method private passExternalWebResponse(Lorg/mozilla/geckoview/WebResponse;)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 1701
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1702
    if-nez v0, :cond_0

    .line 1703
    return-void

    .line 1705
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object v1

    .line 1706
    if-eqz v1, :cond_1

    .line 1707
    invoke-interface {v1, v0, p1}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V

    .line 1709
    :cond_1
    return-void
.end method

.method private performHapticFeedback(I)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1745
    nop

    .line 1746
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoSession$Window;I)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1754
    return-void
.end method

.method private native printToPdf(Lorg/mozilla/geckoview/GeckoResult;J)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;J)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method


# virtual methods
.method public asBinder()Landroid/os/Binder;
    .locals 2

    .line 1483
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    if-nez v0, :cond_0

    .line 1484
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    .line 1485
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    const-class v1, Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 1487
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mBinder:Landroid/os/Binder;

    return-object v0
.end method

.method public bridge synthetic asBinder()Landroid/os/IBinder;
    .locals 1

    .line 1441
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->asBinder()Landroid/os/Binder;

    move-result-object v0

    return-object v0
.end method

.method public native attachAccessibility(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native attachEditable(Lorg/mozilla/gecko/IGeckoEditableParent;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public close()V
    .locals 3

    .line 1519
    monitor-enter p0

    .line 1520
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    if-nez v0, :cond_0

    .line 1522
    monitor-exit p0

    return-void

    .line 1524
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    sget-object v1, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/NativeQueue;->reset(Lorg/mozilla/gecko/NativeQueue$State;)V

    .line 1525
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 1526
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window;->mOwner:Ljava/lang/ref/WeakReference;

    .line 1527
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1531
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->asBinder()Landroid/os/Binder;

    move-result-object v1

    const-class v2, Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 1533
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1534
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->nativeClose()V

    goto :goto_0

    .line 1536
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string v1, "nativeClose"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, p0, v1, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1538
    :goto_0
    return-void

    .line 1527
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public disposeNative()V
    .locals 3

    .line 1505
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1506
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->nativeDisposeNative()V

    goto :goto_0

    .line 1508
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "nativeDisposeNative"

    invoke-static {v0, p0, v2, v1}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1511
    :goto_0
    return-void
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1610
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->close()V

    .line 1611
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$Window;->disposeNative()V

    .line 1612
    return-void
.end method

.method public native printToPdf(Lorg/mozilla/geckoview/GeckoResult;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native recordScrollCaptureOutcome(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native recordScrollCaptureTileResult(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native requestContentMetrics(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;",
            ">;",
            "Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;",
            ")V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native requestFullScreenshot(Lorg/mozilla/geckoview/GeckoResult;Landroid/graphics/Bitmap;IIIIF)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "IIIIF)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method

.method public native requestRegionToSurface(Lorg/mozilla/geckoview/GeckoResult;Landroid/view/Surface;IIIIF)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;",
            "Landroid/view/Surface;",
            "IIIIF)V"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "proxy"
    .end annotation
.end method
