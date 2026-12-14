.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProviderSelectorPrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;
    }
.end annotation


# instance fields
.field public final providers:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;


# direct methods
.method protected constructor <init>(Ljava/lang/String;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    .line 5402
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p3, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 5403
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;->providers:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt$Provider;

    .line 5404
    return-void
.end method


# virtual methods
.method public confirm(I)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5416
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$ProviderSelectorPrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "providerIndex"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 5417
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method
