.class Lorg/mozilla/geckoview/GeckoSession$4;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$eti3ha1UgHWme-TxuiMHJthf5UA(Lorg/mozilla/geckoview/GeckoSession$4;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$4;->lambda$handleMessage$2(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 699
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4, p5}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method private convertGeckoTarget(I)I
    .locals 0

    .line 702
    packed-switch p1, :pswitch_data_0

    .line 707
    const/4 p1, 0x2

    return p1

    .line 705
    :pswitch_0
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 782
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 783
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    .line 784
    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 786
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_1

    .line 787
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 789
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid response"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$handleMessage$1(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 809
    if-eqz p0, :cond_1

    .line 812
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 813
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 817
    return-object p0

    .line 814
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unsupported URI scheme for an error page"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 810
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "abort"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$handleMessage$2(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 838
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 839
    if-nez p2, :cond_0

    .line 840
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 843
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_2

    .line 847
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_1

    .line 851
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 852
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 848
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Session is not attached to a window"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 844
    :cond_2
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "Must use an unopened GeckoSession instance"

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method


# virtual methods
.method public handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 715
    const-string v0, "GeckoView:OnLoadRequest"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 716
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 717
    :cond_0
    const-string v0, "GeckoView:OnLoadError"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 718
    const/4 p1, 0x0

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 720
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSessionHandler;->handleDefaultMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 722
    :goto_0
    return-void
.end method

.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 699
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$4;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 17

    .line 733
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleMessage "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " uri="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "uri"

    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "GeckoSession"

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 734
    const-string v5, "GeckoView:LocationChange"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "hasUserGesture"

    if-eqz v5, :cond_1

    .line 735
    const-string v2, "isTopLevel"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 736
    const-string v2, "permissions"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    .line 737
    nop

    .line 738
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate$ContentPermission;->fromBundleArray([Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/ArrayList;

    move-result-object v2

    .line 739
    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 741
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 743
    invoke-virtual {v3, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 739
    invoke-interface {v1, v4, v5, v2, v6}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLocationChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/util/List;Ljava/lang/Boolean;)V

    .line 745
    :cond_0
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string v4, "canGoBack"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-interface {v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 746
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string v4, "canGoForward"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-interface {v1, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V

    goto/16 :goto_1

    .line 747
    :cond_1
    const-string v5, "GeckoView:OnLoadRequest"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v5, :cond_4

    .line 748
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    .line 750
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 751
    const-string v5, "triggerUri"

    invoke-virtual {v3, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 752
    const-string v5, "where"

    invoke-virtual {v3, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 753
    const-string v5, "flags"

    invoke-virtual {v3, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 754
    invoke-virtual {v3, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v15

    const/16 v16, 0x0

    move-object v10, v2

    invoke-direct/range {v10 .. v16}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 757
    iget-object v3, v2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    invoke-static {v3}, Lorg/mozilla/gecko/util/IntentUtils;->isUriSafeForScheme(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 758
    const-string v3, "Blocked unsafe intent URI"

    invoke-interface {v4, v3}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 760
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, v2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;->uri:Ljava/lang/String;

    new-instance v4, Lorg/mozilla/geckoview/WebRequestError;

    const/16 v5, 0x35

    const/4 v6, 0x5

    invoke-direct {v4, v5, v6, v9}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    invoke-interface {v1, v3, v2, v4}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 768
    return-void

    .line 771
    :cond_2
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 772
    invoke-interface {v1, v3, v2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 774
    if-nez v1, :cond_3

    .line 775
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 776
    return-void

    .line 779
    :cond_3
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda0;-><init>()V

    .line 780
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 779
    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 791
    goto/16 :goto_1

    :cond_4
    const-string v5, "GeckoView:OnLoadError"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 792
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 793
    const-string v5, "error"

    invoke-virtual {v3, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 794
    const-string v7, "errorModule"

    invoke-virtual {v3, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 795
    const-string v8, "errorClass"

    invoke-virtual {v3, v8}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 797
    nop

    .line 798
    invoke-static {v5, v6, v7, v3, v9}, Lorg/mozilla/geckoview/WebRequestError;->fromGeckoError(JII[B)Lorg/mozilla/geckoview/WebRequestError;

    move-result-object v3

    .line 800
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v1, v5, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 801
    if-nez v1, :cond_5

    .line 802
    const-string v1, "abort"

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 803
    return-void

    .line 806
    :cond_5
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda1;-><init>()V

    .line 807
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 806
    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_0

    .line 819
    :cond_6
    const-string v5, "GeckoView:OnNewSession"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 820
    invoke-virtual {v3, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 823
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v5

    if-nez v5, :cond_7

    .line 824
    const-string v1, "Parent session is closed or isn\'t opened yet"

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 825
    return-void

    .line 828
    :cond_7
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession$4;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v1, v5, v2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onNewSession(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 829
    if-nez v1, :cond_8

    .line 830
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 831
    return-void

    .line 834
    :cond_8
    const-string v2, "newSessionId"

    invoke-virtual {v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 835
    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v2}, Lorg/mozilla/geckoview/GeckoSession$4$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoSession$4;Ljava/lang/String;)V

    .line 836
    invoke-virtual {v1, v3}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    .line 835
    invoke-interface {v4, v1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_1

    .line 819
    :cond_9
    :goto_0
    nop

    .line 855
    :goto_1
    return-void
.end method
