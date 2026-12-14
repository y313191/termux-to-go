.class final Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;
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
    name = "IdentityCredentialSelectProviderHandler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 646
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;-><init>()V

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

    .line 646
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;->callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 670
    invoke-interface {p3, p2, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;->onSelectIdentityCredentialProvider(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;)Lorg/mozilla/geckoview/GeckoResult;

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

    .line 646
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;

    move-result-object p1

    return-object p1
.end method

.method public newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;
    .locals 4

    .line 650
    const-string v0, "providers"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 651
    if-nez v0, :cond_0

    .line 652
    const/4 p1, 0x0

    return-object p1

    .line 655
    :cond_0
    array-length v1, v0

    new-array v1, v1, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;

    .line 658
    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 659
    aget-object v3, v0, v2

    invoke-static {v3}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;

    move-result-object v3

    aput-object v3, v1, v2

    .line 658
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 662
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;

    const-string v2, "id"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, v1, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;-><init>(Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V

    return-object v0
.end method
