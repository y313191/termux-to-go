.class Lorg/mozilla/geckoview/GeckoSession$2;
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
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 488
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V
    .locals 0

    .line 510
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 511
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;[Z)V
    .locals 0

    .line 523
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 524
    const-string p1, "Failed to fetch visited statuses for URIs"

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$4(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V
    .locals 0

    .line 539
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$5(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 540
    const-string p1, "Failed to determine host visited status"

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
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

    .line 488
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 10

    .line 496
    const-string v0, "GeckoView:OnVisited"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 497
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 500
    const-string v0, "url"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 501
    const-string v2, "lastVisitedURL"

    invoke-virtual {p3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 502
    const-string v3, "flags"

    invoke-virtual {p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p3

    .line 498
    invoke-interface {p1, p2, v0, v2, p3}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->onVisited(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 504
    if-nez p1, :cond_0

    .line 505
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 506
    return-void

    .line 509
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda0;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda1;

    invoke-direct {p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 512
    goto/16 :goto_1

    :cond_1
    const-string v0, "GeckoView:GetVisited"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 513
    const-string p2, "urls"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 515
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->getVisited(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 517
    if-nez p1, :cond_2

    .line 518
    invoke-interface {p4, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 519
    return-void

    .line 522
    :cond_2
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda2;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda3;

    invoke-direct {p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 525
    goto/16 :goto_1

    :cond_3
    const-string v0, "GeckoView:GetHostVisitedSince"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 526
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 529
    const-string p2, "host"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 530
    const-string p2, "after"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 531
    const-string p2, "before"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 527
    move-object v3, p1

    invoke-interface/range {v3 .. v9}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->hasVisitedHostSince(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;JJ)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 533
    if-nez p1, :cond_4

    .line 534
    invoke-interface {p4, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 535
    return-void

    .line 538
    :cond_4
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda4;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda5;

    invoke-direct {p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    goto/16 :goto_0

    .line 541
    :cond_5
    const-string p4, "GeckoView:StateUpdated"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 543
    const-string p2, "data"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 545
    if-nez p2, :cond_6

    .line 546
    return-void

    .line 548
    :cond_6
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p3

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->size()I

    move-result p3

    .line 549
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p4}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p4

    invoke-virtual {p4, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 551
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p4}, Lorg/mozilla/geckoview/GeckoSession;->getProgressDelegate()Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    move-result-object p4

    .line 552
    if-eqz p4, :cond_7

    .line 553
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 554
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 555
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p4, v2, v0}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onSessionStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 559
    :cond_7
    const-string p4, "historychange"

    invoke-virtual {p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-eqz p2, :cond_9

    .line 560
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p4}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p4

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 562
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p4, p2}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->onHistoryStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;)V

    .line 567
    const/4 p1, 0x1

    if-le p3, p1, :cond_9

    .line 568
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->size()I

    move-result p2

    if-ne p2, p1, :cond_9

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    move-result-object p1

    .line 569
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 570
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 571
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V

    goto :goto_1

    .line 541
    :cond_8
    :goto_0
    nop

    .line 575
    :cond_9
    :goto_1
    return-void
.end method
