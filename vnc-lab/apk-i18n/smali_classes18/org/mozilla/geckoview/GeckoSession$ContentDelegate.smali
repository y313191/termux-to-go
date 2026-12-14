.class public interface abstract Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ContentDelegate"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;
    }
.end annotation


# virtual methods
.method public onCloseRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4162
    return-void
.end method

.method public onContextMenu(Lorg/mozilla/geckoview/GeckoSession;IILorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V
    .locals 0

    .line 4284
    return-void
.end method

.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4305
    return-void
.end method

.method public onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 4294
    return-void
.end method

.method public onFirstComposite(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4325
    return-void
.end method

.method public onFirstContentfulPaint(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4340
    return-void
.end method

.method public onFocusRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4154
    return-void
.end method

.method public onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    .line 4172
    return-void
.end method

.method public onHideDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4417
    return-void
.end method

.method public onKill(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4316
    return-void
.end method

.method public onMetaViewportFitChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 4184
    return-void
.end method

.method public onPaintStatusReset(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4354
    return-void
.end method

.method public onPointerIconChange(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/PointerIcon;)V
    .locals 0

    .line 4367
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object p1

    .line 4368
    if-eqz p1, :cond_0

    .line 4369
    invoke-virtual {p1, p2}, Landroid/view/View;->setPointerIcon(Landroid/view/PointerIcon;)V

    .line 4371
    :cond_0
    return-void
.end method

.method public onPreviewImage(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 4145
    return-void
.end method

.method public onShowDynamicToolbar(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 4409
    return-void
.end method

.method public onSlowScript(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/SlowScriptResponse;",
            ">;"
        }
    .end annotation

    .line 4399
    const/4 p1, 0x0

    return-object p1
.end method

.method public onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V
    .locals 0

    .line 4135
    return-void
.end method

.method public onWebAppManifest(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;)V
    .locals 0

    .line 4385
    return-void
.end method
