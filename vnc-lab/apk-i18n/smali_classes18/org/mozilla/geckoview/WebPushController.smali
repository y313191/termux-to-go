.class public Lorg/mozilla/geckoview/WebPushController;
.super Ljava/lang/Object;
.source "WebPushController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebPushController$EventListener;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "WebPushController"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

.field private mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebPushController;->mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

    return-object p0
.end method

.method constructor <init>()V
    .locals 5

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lorg/mozilla/geckoview/WebPushController$EventListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/WebPushController$EventListener;-><init>(Lorg/mozilla/geckoview/WebPushController;Lorg/mozilla/geckoview/WebPushController$EventListener-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebPushController;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    .line 27
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushController;->mEventListener:Lorg/mozilla/gecko/util/BundleEventListener;

    const-string v2, "GeckoView:PushUnsubscribe"

    const-string v3, "GeckoView:PushGetSubscription"

    const-string v4, "GeckoView:PushSubscribe"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 28
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method static synthetic lambda$onPushEvent$0(Ljava/lang/String;[BLjava/lang/Void;)V
    .locals 1

    .line 82
    new-instance p2, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v0, 0x2

    invoke-direct {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 83
    const-string v0, "scope"

    invoke-virtual {p2, v0, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-string p0, "data"

    invoke-static {p1}, Lorg/mozilla/geckoview/Base64Utils;->encode([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    const-string p1, "GeckoView:PushEvent"

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 86
    return-void
.end method

.method static synthetic lambda$onPushEvent$1(Ljava/lang/Throwable;)V
    .locals 2

    .line 87
    const-string v0, "WebPushController"

    const-string v1, "Unable to deliver Web Push message"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public getDelegate()Lorg/mozilla/geckoview/WebPushDelegate;
    .locals 1

    .line 54
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 55
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushController;->mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

    return-object v0
.end method

.method public onPushEvent(Ljava/lang/String;)V
    .locals 1

    .line 65
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 66
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/WebPushController;->onPushEvent(Ljava/lang/String;[B)V

    .line 67
    return-void
.end method

.method public onPushEvent(Ljava/lang/String;[B)V
    .locals 2

    .line 77
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 79
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->waitForState(Lorg/mozilla/gecko/GeckoThread$State;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;[B)V

    new-instance p1, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda1;-><init>()V

    .line 80
    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 88
    return-void
.end method

.method public onSubscriptionChanged(Ljava/lang/String;)V
    .locals 2

    .line 98
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 100
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 101
    const-string v1, "scope"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string v1, "GeckoView:PushSubscriptionChanged"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 103
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/WebPushDelegate;)V
    .locals 0

    .line 42
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 43
    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushController;->mDelegate:Lorg/mozilla/geckoview/WebPushDelegate;

    .line 44
    return-void
.end method
