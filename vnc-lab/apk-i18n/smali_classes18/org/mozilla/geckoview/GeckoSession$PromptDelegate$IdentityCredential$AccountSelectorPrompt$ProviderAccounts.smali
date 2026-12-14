.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProviderAccounts"
.end annotation


# instance fields
.field public final accounts:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

.field public final id:I

.field public final provider:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;


# direct methods
.method public constructor <init>(ILorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;)V
    .locals 0

    .line 5526
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5527
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;->id:I

    .line 5528
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;->provider:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;

    .line 5529
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;->accounts:[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    .line 5530
    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;
    .locals 5

    .line 5534
    const-string v0, "accountIndex"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 5535
    const-string v1, "provider"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;

    move-result-object v1

    .line 5537
    const-string v2, "accounts"

    invoke-virtual {p0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 5538
    const/4 v2, 0x0

    if-nez p0, :cond_0

    .line 5539
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;

    new-array v2, v2, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;-><init>(ILorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;)V

    return-object p0

    .line 5542
    :cond_0
    array-length v3, p0

    new-array v3, v3, [Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    .line 5543
    nop

    :goto_0
    array-length v4, p0

    if-ge v2, v4, :cond_1

    .line 5544
    aget-object v4, p0, v2

    invoke-static {v4}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;

    move-result-object v4

    aput-object v4, v3, v2

    .line 5543
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 5546
    :cond_1
    new-instance p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;

    invoke-direct {p0, v0, v1, v3}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$ProviderAccounts;-><init>(ILorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Provider;[Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$AccountSelectorPrompt$Account;)V

    return-object p0
.end method
