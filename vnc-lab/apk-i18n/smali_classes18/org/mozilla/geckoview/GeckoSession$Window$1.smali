.class Lorg/mozilla/geckoview/GeckoSession$Window$1;
.super Ljava/lang/Object;
.source "GeckoSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/GeckoSession$Window;->onLoadRequest(Ljava/lang/String;IILjava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession$Window;

.field final synthetic val$addMarker:Ljava/lang/Runnable;

.field final synthetic val$flags:I

.field final synthetic val$hasUserGesture:Z

.field final synthetic val$isTopLevel:Z

.field final synthetic val$res:Lorg/mozilla/geckoview/GeckoResult;

.field final synthetic val$session:Lorg/mozilla/geckoview/GeckoSession;

.field final synthetic val$triggeringUri:Ljava/lang/String;

.field final synthetic val$uri:Ljava/lang/String;

.field final synthetic val$windowType:I


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;IIZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1636
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$triggeringUri:Ljava/lang/String;

    iput p7, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$windowType:I

    iput p8, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$flags:I

    iput-boolean p9, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$hasUserGesture:Z

    iput-boolean p10, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$isTopLevel:Z

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->this$0:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 1

    .line 1682
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p2, v0, :cond_0

    .line 1683
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    goto :goto_0

    .line 1685
    :cond_0
    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 1687
    :goto_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1688
    return-void
.end method

.method static synthetic lambda$run$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    .locals 0

    .line 1690
    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 1691
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1692
    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1639
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getNavigationDelegate()Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    move-result-object v0

    .line 1641
    const/4 v1, 0x0

    .line 1642
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 1641
    if-nez v0, :cond_0

    .line 1642
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 1643
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1644
    return-void

    .line 1647
    :cond_0
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    invoke-static {v2}, Lorg/mozilla/gecko/util/IntentUtils;->isUriSafeForScheme(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 1648
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    new-instance v4, Lorg/mozilla/geckoview/WebRequestError;

    const/16 v5, 0x35

    const/4 v6, 0x5

    invoke-direct {v4, v5, v6, v3}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    invoke-interface {v0, v1, v2, v4}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1655
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 1656
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1657
    return-void

    .line 1660
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$triggeringUri:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$triggeringUri:Ljava/lang/String;

    :goto_0
    move-object v6, v3

    .line 1661
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$uri:Ljava/lang/String;

    iget v7, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$windowType:I

    iget v8, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$flags:I

    iget-boolean v9, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$hasUserGesture:Z

    const/4 v10, 0x0

    move-object v4, v2

    invoke-direct/range {v4 .. v10}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 1670
    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$isTopLevel:Z

    if-eqz v3, :cond_3

    .line 1671
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, v3, v2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    goto :goto_1

    .line 1672
    :cond_3
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, v3, v2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onSubframeLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 1674
    :goto_1
    if-nez v0, :cond_4

    .line 1675
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 1676
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1677
    return-void

    .line 1680
    :cond_4
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    new-instance v3, Lorg/mozilla/geckoview/GeckoSession$Window$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$Window$1$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;)V

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$res:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$Window$1;->val$addMarker:Ljava/lang/Runnable;

    new-instance v4, Lorg/mozilla/geckoview/GeckoSession$Window$1$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$Window$1$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v3, v4}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1693
    return-void
.end method
