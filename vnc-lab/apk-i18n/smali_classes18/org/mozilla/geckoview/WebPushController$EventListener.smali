.class Lorg/mozilla/geckoview/WebPushController$EventListener;
.super Ljava/lang/Object;
.source "WebPushController.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebPushController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/WebPushController;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/WebPushController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/WebPushController;Lorg/mozilla/geckoview/WebPushController$EventListener-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;-><init>(Lorg/mozilla/geckoview/WebPushController;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/WebPushSubscription;)V
    .locals 0

    .line 133
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/geckoview/WebPushSubscription;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 134
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$2(Ljava/lang/Void;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 145
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$handleMessage$3(Lorg/mozilla/geckoview/WebPushSubscription;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 158
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebPushSubscription;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 3

    .line 110
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    invoke-static {v0}, Lorg/mozilla/geckoview/WebPushController;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    move-result-object v0

    if-nez v0, :cond_0

    .line 111
    const-string p1, "Not allowed"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 112
    return-void

    .line 115
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v0, "GeckoView:PushGetSubscription"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_1
    const-string v0, "GeckoView:PushSubscribe"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_2
    const-string v0, "GeckoView:PushUnsubscribe"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    const-string v0, "scope"

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_3

    .line 150
    :pswitch_0
    iget-object p1, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    invoke-static {p1}, Lorg/mozilla/geckoview/WebPushController;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    move-result-object p1

    .line 151
    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/WebPushDelegate;->onGetSubscription(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 152
    if-nez p1, :cond_2

    .line 153
    invoke-interface {p3, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 154
    return-void

    .line 157
    :cond_2
    new-instance p2, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda3;

    invoke-direct {p2}, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda3;-><init>()V

    .line 158
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 157
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 159
    goto :goto_3

    .line 139
    :pswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    invoke-static {p1}, Lorg/mozilla/geckoview/WebPushController;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    move-result-object p1

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/WebPushDelegate;->onUnsubscribe(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 140
    if-nez p1, :cond_3

    .line 141
    invoke-interface {p3, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 142
    return-void

    .line 145
    :cond_3
    new-instance p2, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 146
    goto :goto_3

    .line 118
    :pswitch_2
    nop

    .line 119
    const-string p1, "appServerKey"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 120
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/Base64Utils;->decode(Ljava/lang/String;)[B

    move-result-object p1

    goto :goto_2

    .line 119
    :cond_4
    move-object p1, v1

    .line 123
    :goto_2
    iget-object v2, p0, Lorg/mozilla/geckoview/WebPushController$EventListener;->this$0:Lorg/mozilla/geckoview/WebPushController;

    invoke-static {v2}, Lorg/mozilla/geckoview/WebPushController;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/WebPushController;)Lorg/mozilla/geckoview/WebPushDelegate;

    move-result-object v2

    .line 124
    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v2, p2, p1}, Lorg/mozilla/geckoview/WebPushDelegate;->onSubscribe(Ljava/lang/String;[B)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 126
    if-nez p1, :cond_5

    .line 127
    invoke-interface {p3, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 128
    return-void

    .line 131
    :cond_5
    new-instance p2, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda0;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance v0, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3}, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 135
    nop

    .line 162
    :goto_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1ba37eb5 -> :sswitch_2
        0x557f8a44 -> :sswitch_1
        0x6d7d750d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
