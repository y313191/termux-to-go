.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AutocompleteRequest"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/mozilla/geckoview/Autocomplete$Option<",
        "*>;>",
        "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;"
    }
.end annotation


# instance fields
.field public final options:[Lorg/mozilla/geckoview/Autocomplete$Option;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Ljava/lang/String;[Lorg/mozilla/geckoview/Autocomplete$Option;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[TT;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;",
            ")V"
        }
    .end annotation

    .line 6633
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p3, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 6634
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;->options:[Lorg/mozilla/geckoview/Autocomplete$Option;

    .line 6635
    return-void
.end method


# virtual methods
.method public confirm(Lorg/mozilla/geckoview/Autocomplete$Option;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/Autocomplete$Option<",
            "*>;)",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;"
        }
    .end annotation

    .line 6647
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AutocompleteRequest;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "selection"

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autocomplete$Option;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 6648
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method

.method public dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 1

    .line 6659
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object v0

    return-object v0
.end method
