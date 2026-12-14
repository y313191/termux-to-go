.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$PrivacyPolicyPrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PrivacyPolicyPrompt"
.end annotation


# instance fields
.field public final host:Ljava/lang/String;

.field public final icon:Ljava/lang/String;

.field public final privacyPolicyUrl:Ljava/lang/String;

.field public final providerDomain:Ljava/lang/String;

.field public final termsOfServiceUrl:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    .line 5672
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p7, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 5673
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$PrivacyPolicyPrompt;->privacyPolicyUrl:Ljava/lang/String;

    .line 5674
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$PrivacyPolicyPrompt;->termsOfServiceUrl:Ljava/lang/String;

    .line 5675
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$PrivacyPolicyPrompt;->providerDomain:Ljava/lang/String;

    .line 5676
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$PrivacyPolicyPrompt;->host:Ljava/lang/String;

    .line 5677
    iput-object p6, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$PrivacyPolicyPrompt;->icon:Ljava/lang/String;

    .line 5678
    return-void
.end method


# virtual methods
.method public confirm(Z)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5690
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$IdentityCredential$PrivacyPolicyPrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "accept"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 5691
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method
