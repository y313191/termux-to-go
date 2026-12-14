.class final Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;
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
    name = "CreditCardSaveHandler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest<",
        "Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;",
        ">;>;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 552
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest<",
            "Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;",
            ">;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 581
    invoke-interface {p3, p2, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;->onCreditCardSave(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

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

    .line 552
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;->callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;",
            ")",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest<",
            "Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;",
            ">;"
        }
    .end annotation

    .line 557
    const-string v0, "hint"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 558
    const-string v1, "creditCards"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 560
    if-nez v1, :cond_0

    .line 561
    const/4 p1, 0x0

    return-object p1

    .line 564
    :cond_0
    array-length v2, v1

    new-array v3, v2, [Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;

    .line 567
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    .line 568
    new-instance v5, Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;

    new-instance v6, Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    aget-object v7, v1, v4

    invoke-direct {v6, v7}, Lorg/mozilla/geckoview/Autocomplete$CreditCard;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-direct {v5, v6, v0}, Lorg/mozilla/geckoview/Autocomplete$CreditCardSaveOption;-><init>(Lorg/mozilla/geckoview/Autocomplete$CreditCard;I)V

    aput-object v5, v3, v4

    .line 567
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 573
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, v3, p2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;-><init>(Ljava/lang/String;[Lorg/mozilla/geckoview/Autocomplete$Option;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V

    return-object v0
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

    .line 552
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;

    move-result-object p1

    return-object p1
.end method
