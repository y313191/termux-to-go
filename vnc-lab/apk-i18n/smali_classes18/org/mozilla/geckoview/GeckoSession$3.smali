.class Lorg/mozilla/geckoview/GeckoSession$3;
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
        "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$SEQ1l3ZO7duiZJRDZwYG0o8u0k0(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3;->lambda$handleMessage$1(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yzZXpJr6hPHZVAU5W3ngsqvF2JI(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3;->lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method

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

    .line 601
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 1

    .line 681
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$handleMessage$1(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 1

    .line 682
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, v0, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 684
    if-eqz p0, :cond_0

    .line 685
    const-string p1, "Failed to create response"

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 687
    :cond_0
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

    .line 601
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$3;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 10

    .line 611
    const-string v0, "GeckoView:ContentCrash"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 612
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    .line 613
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCrash(Lorg/mozilla/geckoview/GeckoSession;)V

    goto/16 :goto_1

    .line 614
    :cond_0
    const-string v0, "GeckoView:ContentKill"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 615
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    .line 616
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onKill(Lorg/mozilla/geckoview/GeckoSession;)V

    goto/16 :goto_1

    .line 617
    :cond_1
    const-string v0, "GeckoView:ContextMenu"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "title"

    if-eqz v0, :cond_2

    .line 618
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;

    .line 620
    const-string p4, "baseUri"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 621
    const-string p4, "uri"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 622
    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 623
    const-string p4, "alt"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 624
    const-string p4, "elementType"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 625
    const-string p4, "elementSrc"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 626
    const-string p4, "linkText"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v2, p2

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 628
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 629
    const-string v0, "screenX"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "screenY"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p3

    .line 628
    invoke-interface {p1, p4, v0, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onContextMenu(Lorg/mozilla/geckoview/GeckoSession;IILorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V

    .line 631
    goto/16 :goto_1

    :cond_2
    const-string v0, "GeckoView:DOMMetaViewportFit"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 632
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string p4, "viewportfit"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onMetaViewportFitChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 633
    :cond_3
    const-string v0, "GeckoView:PageTitleChanged"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 634
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 635
    :cond_4
    const-string v0, "GeckoView:FocusRequest"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 636
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFocusRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    goto/16 :goto_1

    .line 637
    :cond_5
    const-string v0, "GeckoView:DOMWindowClose"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 638
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 639
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object p2

    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p2, p3}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 641
    :cond_6
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCloseRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    goto/16 :goto_1

    .line 642
    :cond_7
    const-string v0, "GeckoView:FullScreenEnter"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 643
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const/4 p3, 0x1

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V

    goto/16 :goto_1

    .line 644
    :cond_8
    const-string v0, "GeckoView:FullScreenExit"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 645
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const/4 p3, 0x0

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V

    goto/16 :goto_1

    .line 646
    :cond_9
    const-string v0, "GeckoView:WebAppManifest"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 647
    const-string p2, "manifest"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 648
    if-nez p2, :cond_a

    .line 649
    return-void

    .line 653
    :cond_a
    :try_start_0
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 654
    invoke-virtual {p2}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$smfixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    .line 653
    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onWebAppManifest(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 657
    goto :goto_0

    .line 655
    :catch_0
    move-exception p1

    .line 656
    const-string p2, "GeckoSession"

    const-string p3, "Failed to convert web app manifest to JSON"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 658
    :goto_0
    goto/16 :goto_1

    :cond_b
    const-string v0, "GeckoView:FirstContentfulPaint"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 659
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFirstContentfulPaint(Lorg/mozilla/geckoview/GeckoSession;)V

    goto :goto_1

    .line 660
    :cond_c
    const-string v0, "GeckoView:PaintStatusReset"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 661
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPaintStatusReset(Lorg/mozilla/geckoview/GeckoSession;)V

    goto :goto_1

    .line 662
    :cond_d
    const-string v0, "GeckoView:PreviewImage"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 663
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string p4, "previewImageUrl"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPreviewImage(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    goto :goto_1

    .line 664
    :cond_e
    const-string v0, "GeckoView:SavePdf"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_11

    .line 665
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 668
    const-string p2, "url"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 669
    const-string p2, "filename"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 670
    const-string p2, "originalUrl"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 671
    const-string p2, "skipConfirmation"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 672
    const-string p2, "requestExternalApp"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 666
    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 673
    if-nez p2, :cond_10

    .line 674
    if-eqz p4, :cond_f

    .line 675
    const-string p1, "Failed to create response"

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 677
    :cond_f
    return-void

    .line 679
    :cond_10
    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda1;

    invoke-direct {p1, p4}, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 689
    :cond_11
    :goto_1
    return-void
.end method
