.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$CertificateRequest;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CertificateRequest"
.end annotation


# instance fields
.field public final host:Ljava/lang/String;

.field public final issuers:[Ljava/security/Principal;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Ljava/lang/String;[Ljava/security/Principal;)V
    .locals 1

    .line 6593
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 6594
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$CertificateRequest;->host:Ljava/lang/String;

    .line 6595
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$CertificateRequest;->issuers:[Ljava/security/Principal;

    .line 6596
    return-void
.end method


# virtual methods
.method public confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 6608
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$CertificateRequest;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "alias"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 6609
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method
