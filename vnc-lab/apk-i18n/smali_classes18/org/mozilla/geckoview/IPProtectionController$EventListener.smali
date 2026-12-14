.class Lorg/mozilla/geckoview/IPProtectionController$EventListener;
.super Ljava/lang/Object;
.source "IPProtectionController.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/IPProtectionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/IPProtectionController;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/IPProtectionController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 770
    iput-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/IPProtectionController;Lorg/mozilla/geckoview/IPProtectionController$EventListener-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;-><init>(Lorg/mozilla/geckoview/IPProtectionController;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 1

    .line 777
    const-string v0, "state"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$smparseServiceState(Ljava/lang/String;)I

    move-result p0

    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onServiceStateChanged(I)V

    return-void
.end method

.method static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 1

    .line 780
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$ProxyState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onProxyStateChanged(Lorg/mozilla/geckoview/IPProtectionController$ProxyState;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 1

    .line 783
    new-instance v0, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onUsageChanged(Lorg/mozilla/geckoview/IPProtectionController$UsageInfo;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/IPProtectionController$Delegate;)V
    .locals 0

    .line 786
    invoke-static {p0}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$smcountriesFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/IPProtectionController$Delegate;->onCountryListChanged(Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$4(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 797
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 800
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 801
    const-string v1, "token"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 802
    return-object v0

    .line 798
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "login_needed"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$handleMessage$5(Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 829
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 830
    const-string v0, "GeckoView:IPProtection:GPI:WarmUpCompleted"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 831
    return-object v1
.end method

.method static synthetic lambda$handleMessage$6(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 834
    const-string v0, "IPProtectionController"

    const-string v1, "GPI warm-up failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 835
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p0

    .line 836
    const-string v0, "GeckoView:IPProtection:GPI:WarmUpFailed"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 837
    return-object v1
.end method

.method static synthetic lambda$handleMessage$7(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 850
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 853
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 854
    const-string v1, "token"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 855
    return-object v0

    .line 851
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "no_gpi_token"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private tryAuthProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;
    .locals 2

    .line 872
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-static {v0}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$fgetmAuthProvider(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    move-result-object v0

    if-nez v0, :cond_0

    .line 873
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " but no auth provider is set"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "IPProtectionController"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    const-string p1, "no_auth_provider"

    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 875
    const/4 p1, 0x0

    return-object p1

    .line 877
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$fgetmAuthProvider(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    move-result-object p1

    return-object p1
.end method

.method private tryGpiProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;
    .locals 2

    .line 881
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-static {v0}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$fgetmGpiProvider(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    move-result-object v0

    if-nez v0, :cond_0

    .line 882
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " but no GPI provider is set"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "IPProtectionController"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 883
    const-string p1, "no_gpi_provider"

    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 884
    const/4 p1, 0x0

    return-object p1

    .line 886
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$fgetmGpiProvider(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    move-result-object p1

    return-object p1
.end method

.method private withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Lorg/mozilla/geckoview/IPProtectionController$Delegate;",
            ">;)V"
        }
    .end annotation

    .line 863
    iget-object v0, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-static {v0}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    move-result-object v0

    if-nez v0, :cond_0

    .line 864
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Received event "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no delegate is set"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "IPProtectionController"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    return-void

    .line 867
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$fgetmDelegate(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$Delegate;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 868
    return-void
.end method


# virtual methods
.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 774
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "GeckoView:IPProtection:GetToken"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_1
    const-string v0, "GeckoView:IPProtection:GPI:RequestToken"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_2
    const-string v0, "GeckoView:IPProtection:GPI:WarmUp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_3
    const-string v0, "GeckoView:IPProtection:ServerList:ListChanged"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_4
    const-string v0, "GeckoView:IPProtection:IPPProxyManager:StateChanged"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_5
    const-string v0, "GeckoView:IPProtection:IPPProxyManager:UsageChanged"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_6
    const-string v0, "GeckoView:IPProtection:TokenRejected"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_7
    const-string v0, "GeckoView:IPProtection:IPProtectionService:StateChanged"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    .line 843
    :pswitch_0
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->tryGpiProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    move-result-object p1

    .line 844
    if-nez p1, :cond_1

    return-void

    .line 845
    :cond_1
    nop

    .line 847
    invoke-interface {p1}, Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;->onTokenRequest()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda7;

    invoke-direct {p2}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda7;-><init>()V

    .line 848
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 845
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 857
    goto/16 :goto_2

    .line 820
    :pswitch_1
    iget-object p2, p0, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->this$0:Lorg/mozilla/geckoview/IPProtectionController;

    invoke-static {p2}, Lorg/mozilla/geckoview/IPProtectionController;->-$$Nest$fgetmGpiProvider(Lorg/mozilla/geckoview/IPProtectionController;)Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;

    move-result-object p2

    .line 821
    if-nez p2, :cond_2

    .line 822
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Received "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no GPI provider is set"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "IPProtectionController"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    goto/16 :goto_2

    .line 825
    :cond_2
    nop

    .line 826
    invoke-interface {p2}, Lorg/mozilla/geckoview/IPProtectionController$GpiProvider;->warmUp()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda5;

    invoke-direct {p2}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda5;-><init>()V

    new-instance p3, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda6;

    invoke-direct {p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda6;-><init>()V

    .line 827
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 839
    goto :goto_2

    .line 808
    :pswitch_2
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->tryAuthProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    move-result-object p1

    .line 809
    if-nez p1, :cond_3

    return-void

    .line 810
    :cond_3
    const-string v0, "token"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 811
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 812
    const-string p1, "login_needed"

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 813
    goto :goto_2

    .line 815
    :cond_4
    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;->onTokenRejected(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 816
    goto :goto_2

    .line 790
    :pswitch_3
    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->tryAuthProvider(Ljava/lang/String;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;

    move-result-object p1

    .line 791
    if-nez p1, :cond_5

    return-void

    .line 792
    :cond_5
    nop

    .line 794
    invoke-interface {p1}, Lorg/mozilla/geckoview/IPProtectionController$AuthProvider;->onTokenRequest()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda4;

    invoke-direct {p2}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda4;-><init>()V

    .line 795
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 792
    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 804
    goto :goto_2

    .line 786
    :pswitch_4
    new-instance p3, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda3;

    invoke-direct {p3, p2}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 787
    goto :goto_2

    .line 783
    :pswitch_5
    new-instance p3, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda2;

    invoke-direct {p3, p2}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 784
    goto :goto_2

    .line 780
    :pswitch_6
    new-instance p3, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda1;

    invoke-direct {p3, p2}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 781
    goto :goto_2

    .line 776
    :pswitch_7
    new-instance p3, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda0;

    invoke-direct {p3, p2}, Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-direct {p0, p1, p3}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->withDelegate(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 778
    nop

    .line 860
    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x4355e2ea -> :sswitch_7
        -0x3fb4f3b7 -> :sswitch_6
        -0x207d50ed -> :sswitch_5
        -0x138245dd -> :sswitch_4
        0x2c4b622b -> :sswitch_3
        0x4868d2c8 -> :sswitch_2
        0x4d61a572 -> :sswitch_1
        0x5de21651 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
