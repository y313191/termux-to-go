.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WebAuthnRelatedOriginPrompt"
.end annotation


# instance fields
.field public final isCreate:Z

.field public final origin:Ljava/lang/String;

.field public final rpId:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    .line 5303
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p5, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt-IA;)V

    .line 5304
    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;->origin:Ljava/lang/String;

    .line 5305
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;->rpId:Ljava/lang/String;

    .line 5306
    iput-boolean p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;->isCreate:Z

    .line 5307
    return-void
.end method


# virtual methods
.method public confirm(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5318
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$WebAuthnRelatedOriginPrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-eq p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v1, "allow"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 5319
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method
