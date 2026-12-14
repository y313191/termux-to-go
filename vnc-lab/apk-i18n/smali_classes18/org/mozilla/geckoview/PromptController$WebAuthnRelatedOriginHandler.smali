.class final Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;
.super Ljava/lang/Object;
.source "PromptController.java"

# interfaces
.implements Lorg/mozilla/geckoview/PromptController$PromptHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PromptController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WebAuthnRelatedOriginHandler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 212
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;->callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 229
    invoke-interface {p3, p2, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;->onWebAuthnRelatedOriginPrompt(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 212
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;

    move-result-object p1

    return-object p1
.end method

.method public newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;
    .locals 7

    .line 216
    new-instance v6, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;

    .line 217
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 218
    const-string v0, "origin"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 219
    const-string v0, "rpId"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 220
    const-string v0, "isCreate"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V

    .line 216
    return-object v6
.end method
