.class public Lorg/mozilla/geckoview/WebExtension$Port;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Port"
.end annotation


# instance fields
.field delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

.field disconnected:Z

.field final id:J

.field final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

.field mListenersRegistered:Z

.field public final name:Ljava/lang/String;

.field public final sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;


# direct methods
.method static bridge synthetic -$$Nest$mdisconnectFromExtension(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnectFromExtension(Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mportMessage(Lorg/mozilla/geckoview/WebExtension$Port;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtension$Port;->portMessage(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 490
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 479
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 481
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 506
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port$1;-><init>(Lorg/mozilla/geckoview/WebExtension$Port;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 491
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    .line 492
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 493
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 494
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->name:Ljava/lang/String;

    .line 495
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 496
    return-void
.end method

.method constructor <init>(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 1

    .line 498
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 479
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 481
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 506
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$Port$1;-><init>(Lorg/mozilla/geckoview/WebExtension$Port;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 499
    iput-wide p2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    .line 500
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 501
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtension$Port;->sender:Lorg/mozilla/geckoview/WebExtension$MessageSender;

    .line 502
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->name:Ljava/lang/String;

    .line 503
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "port:"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/EventDispatcher;->byName(Ljava/lang/String;)Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 504
    return-void
.end method

.method private disconnectFromExtension(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 520
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/WebExtension$PortDelegate;->onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 521
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected()V

    .line 522
    return-void
.end method

.method private disconnected()V
    .locals 1

    .line 566
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->unregisterListeners()V

    .line 567
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    invoke-virtual {v0}, Lorg/mozilla/gecko/EventDispatcher;->shutdown()V

    .line 568
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    .line 569
    return-void
.end method

.method private portMessage(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 527
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "data"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 531
    nop

    .line 533
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    invoke-interface {p2, p1, p0}, Lorg/mozilla/geckoview/WebExtension$PortDelegate;->onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 534
    return-void

    .line 528
    :catch_0
    move-exception p1

    .line 529
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 530
    return-void
.end method

.method private registerListeners()V
    .locals 4

    .line 599
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    if-eqz v0, :cond_0

    .line 600
    return-void

    .line 603
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v2, "GeckoView:WebExtension:Disconnect"

    const-string v3, "GeckoView:WebExtension:PortMessage"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 607
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 608
    return-void
.end method

.method private unregisterListeners()V
    .locals 4

    .line 587
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    if-nez v0, :cond_0

    .line 588
    return-void

    .line 591
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v2, "GeckoView:WebExtension:Disconnect"

    const-string v3, "GeckoView:WebExtension:PortMessage"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 595
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mListenersRegistered:Z

    .line 596
    return-void
.end method


# virtual methods
.method public disconnect()V
    .locals 4

    .line 554
    iget-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected:Z

    if-eqz v0, :cond_0

    .line 555
    return-void

    .line 558
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 559
    const-string v1, "portId"

    iget-wide v2, p0, Lorg/mozilla/geckoview/WebExtension$Port;->id:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->putLong(Ljava/lang/String;J)V

    .line 561
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v2, "GeckoView:WebExtension:PortDisconnect"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 562
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->disconnected()V

    .line 563
    return-void
.end method

.method public postMessage(Lorg/json/JSONObject;)V
    .locals 2

    .line 542
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 544
    :try_start_0
    const-string v1, "message"

    invoke-static {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 547
    nop

    .line 549
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:WebExtension:PortMessageFromApp"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 550
    return-void

    .line 545
    :catch_0
    move-exception p1

    .line 546
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V
    .locals 0

    .line 577
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$Port;->delegate:Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    .line 579
    if-eqz p1, :cond_0

    .line 580
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->registerListeners()V

    goto :goto_0

    .line 582
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtension$Port;->unregisterListeners()V

    .line 584
    :goto_0
    return-void
.end method
