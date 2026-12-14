.class Lorg/mozilla/geckoview/PromptController;
.super Ljava/lang/Object;
.source "PromptController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/PromptController$PromptStorage;,
        Lorg/mozilla/geckoview/PromptController$PromptHandlers;,
        Lorg/mozilla/geckoview/PromptController$PromptHandler;,
        Lorg/mozilla/geckoview/PromptController$AlertHandler;,
        Lorg/mozilla/geckoview/PromptController$BeforeUnloadHandler;,
        Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;,
        Lorg/mozilla/geckoview/PromptController$ButtonHandler;,
        Lorg/mozilla/geckoview/PromptController$TextHandler;,
        Lorg/mozilla/geckoview/PromptController$AuthHandler;,
        Lorg/mozilla/geckoview/PromptController$CertificateHandler;,
        Lorg/mozilla/geckoview/PromptController$ChoiceHandler;,
        Lorg/mozilla/geckoview/PromptController$ColorHandler;,
        Lorg/mozilla/geckoview/PromptController$DateTimeHandler;,
        Lorg/mozilla/geckoview/PromptController$FileHandler;,
        Lorg/mozilla/geckoview/PromptController$FolderUploadHandler;,
        Lorg/mozilla/geckoview/PromptController$PopupHandler;,
        Lorg/mozilla/geckoview/PromptController$RedirectHandler;,
        Lorg/mozilla/geckoview/PromptController$RepostHandler;,
        Lorg/mozilla/geckoview/PromptController$ShareHandler;,
        Lorg/mozilla/geckoview/PromptController$LoginSaveHandler;,
        Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;,
        Lorg/mozilla/geckoview/PromptController$AddressSaveHandler;,
        Lorg/mozilla/geckoview/PromptController$LoginSelectHandler;,
        Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;,
        Lorg/mozilla/geckoview/PromptController$IdentityCredentialShowPrivacyPolicyHandler;,
        Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectAccountHandler;,
        Lorg/mozilla/geckoview/PromptController$CreditCardSelectHandler;,
        Lorg/mozilla/geckoview/PromptController$AddressSelectHandler;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "Prompts"

.field private static final sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;


# instance fields
.field final mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 810
    new-instance v0, Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;-><init>(Lorg/mozilla/geckoview/PromptController$PromptHandlers-IA;)V

    sput-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    .line 813
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$AlertHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AlertHandler;-><init>(Lorg/mozilla/geckoview/PromptController$AlertHandler-IA;)V

    const-string v3, "alert"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 814
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$BeforeUnloadHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$BeforeUnloadHandler;-><init>(Lorg/mozilla/geckoview/PromptController$BeforeUnloadHandler-IA;)V

    const-string v3, "beforeUnload"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 815
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler;-><init>(Lorg/mozilla/geckoview/PromptController$WebAuthnRelatedOriginHandler-IA;)V

    const-string v3, "webauthn-related-origin"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 816
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$ButtonHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ButtonHandler;-><init>(Lorg/mozilla/geckoview/PromptController$ButtonHandler-IA;)V

    const-string v3, "button"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 817
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$TextHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$TextHandler;-><init>(Lorg/mozilla/geckoview/PromptController$TextHandler-IA;)V

    const-string v3, "text"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 818
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$AuthHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AuthHandler;-><init>(Lorg/mozilla/geckoview/PromptController$AuthHandler-IA;)V

    const-string v3, "auth"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 819
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$CertificateHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$CertificateHandler;-><init>(Lorg/mozilla/geckoview/PromptController$CertificateHandler-IA;)V

    const-string v3, "certificate"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 820
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$ChoiceHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ChoiceHandler;-><init>(Lorg/mozilla/geckoview/PromptController$ChoiceHandler-IA;)V

    const-string v3, "choice"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 821
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$ColorHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ColorHandler;-><init>(Lorg/mozilla/geckoview/PromptController$ColorHandler-IA;)V

    const-string v3, "color"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 822
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$DateTimeHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$DateTimeHandler;-><init>(Lorg/mozilla/geckoview/PromptController$DateTimeHandler-IA;)V

    const-string v3, "datetime"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 823
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$FileHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$FileHandler;-><init>(Lorg/mozilla/geckoview/PromptController$FileHandler-IA;)V

    const-string v3, "file"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 824
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$FolderUploadHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$FolderUploadHandler;-><init>(Lorg/mozilla/geckoview/PromptController$FolderUploadHandler-IA;)V

    const-string v3, "folderUpload"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 825
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$PopupHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$PopupHandler;-><init>(Lorg/mozilla/geckoview/PromptController$PopupHandler-IA;)V

    const-string v3, "popup"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 826
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$RedirectHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$RedirectHandler;-><init>(Lorg/mozilla/geckoview/PromptController$RedirectHandler-IA;)V

    const-string v3, "redirect"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 827
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$RepostHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$RepostHandler;-><init>(Lorg/mozilla/geckoview/PromptController$RepostHandler-IA;)V

    const-string v3, "repost"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 828
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$ShareHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$ShareHandler;-><init>(Lorg/mozilla/geckoview/PromptController$ShareHandler-IA;)V

    const-string v3, "share"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 829
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$LoginSaveHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$LoginSaveHandler;-><init>(Lorg/mozilla/geckoview/PromptController$LoginSaveHandler-IA;)V

    const-string v3, "Autocomplete:Save:Login"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 830
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler;-><init>(Lorg/mozilla/geckoview/PromptController$CreditCardSaveHandler-IA;)V

    const-string v3, "Autocomplete:Save:CreditCard"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 831
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$AddressSaveHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AddressSaveHandler;-><init>(Lorg/mozilla/geckoview/PromptController$AddressSaveHandler-IA;)V

    const-string v3, "Autocomplete:Save:Address"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 832
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$LoginSelectHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$LoginSelectHandler;-><init>(Lorg/mozilla/geckoview/PromptController$LoginSelectHandler-IA;)V

    const-string v3, "Autocomplete:Select:Login"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 833
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler;-><init>(Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectProviderHandler-IA;)V

    const-string v3, "IdentityCredential:Select:Provider"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 835
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$IdentityCredentialShowPrivacyPolicyHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialShowPrivacyPolicyHandler;-><init>(Lorg/mozilla/geckoview/PromptController$IdentityCredentialShowPrivacyPolicyHandler-IA;)V

    const-string v3, "IdentityCredential:Show:Policy"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 837
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectAccountHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectAccountHandler;-><init>(Lorg/mozilla/geckoview/PromptController$IdentityCredentialSelectAccountHandler-IA;)V

    const-string v3, "IdentityCredential:Select:Account"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 839
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$CreditCardSelectHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$CreditCardSelectHandler;-><init>(Lorg/mozilla/geckoview/PromptController$CreditCardSelectHandler-IA;)V

    const-string v3, "Autocomplete:Select:CreditCard"

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 840
    sget-object v0, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    new-instance v2, Lorg/mozilla/geckoview/PromptController$AddressSelectHandler;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/PromptController$AddressSelectHandler;-><init>(Lorg/mozilla/geckoview/PromptController$AddressSelectHandler-IA;)V

    const-string v1, "Autocomplete:Select:Address"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->register(Lorg/mozilla/geckoview/PromptController$PromptHandler;Ljava/lang/String;)V

    .line 841
    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    new-instance v0, Lorg/mozilla/geckoview/PromptController$PromptStorage;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;-><init>(Lorg/mozilla/geckoview/PromptController$PromptStorage-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    .line 810
    return-void
.end method

.method private getResponse(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;Lorg/mozilla/geckoview/PromptController$PromptHandler;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<PromptType:",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;",
            ">(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;",
            "Lorg/mozilla/geckoview/PromptController$PromptHandler<",
            "TPromptType;>;)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation

    .line 161
    const-string v0, "Prompts"

    iget-object v1, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    invoke-interface {p4, p1, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    move-result-object v1

    .line 162
    if-nez v1, :cond_0

    .line 164
    :try_start_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid prompt: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 167
    goto :goto_0

    .line 165
    :catch_0
    move-exception p1

    .line 166
    const-string p2, "Invalid prompt, invalid data"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    :goto_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid prompt data."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 172
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    iget-object v0, v1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->addPrompt(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 173
    invoke-interface {p4, v1, p2, p3}, Lorg/mozilla/geckoview/PromptController$PromptHandler;->callDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$handleEvent$0(Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    .locals 0

    .line 151
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;->dispatch(Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method static synthetic lambda$handleEvent$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 152
    const-string p1, "Failed to get prompt response."

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public dismissPrompt(Ljava/lang/String;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->dismiss(Ljava/lang/String;)V

    .line 106
    return-void
.end method

.method public handleEvent(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "type"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Prompts"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPromptDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    move-result-object v0

    .line 132
    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 134
    invoke-interface {p3, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 135
    return-void

    .line 138
    :cond_0
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 139
    sget-object v3, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->handlerFor(Ljava/lang/String;)Lorg/mozilla/geckoview/PromptController$PromptHandler;

    move-result-object v3

    .line 140
    if-nez v3, :cond_1

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid type: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 142
    return-void

    .line 144
    :cond_1
    invoke-direct {p0, p2, p1, v0, v3}, Lorg/mozilla/geckoview/PromptController;->getResponse(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;Lorg/mozilla/geckoview/PromptController$PromptHandler;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 146
    if-nez p1, :cond_2

    .line 148
    invoke-interface {p3, v2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    goto :goto_0

    .line 150
    :cond_2
    new-instance p2, Lorg/mozilla/geckoview/PromptController$$ExternalSyntheticLambda0;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/PromptController$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance v0, Lorg/mozilla/geckoview/PromptController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p3}, Lorg/mozilla/geckoview/PromptController$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 154
    :goto_0
    return-void
.end method

.method public updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 109
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 110
    sget-object v1, Lorg/mozilla/geckoview/PromptController;->sPromptHandlers:Lorg/mozilla/geckoview/PromptController$PromptHandlers;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/PromptController$PromptHandlers;->handlerFor(Ljava/lang/String;)Lorg/mozilla/geckoview/PromptController$PromptHandler;

    move-result-object v0

    .line 111
    if-nez v0, :cond_0

    .line 113
    return-void

    .line 115
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    invoke-interface {v0, p1, v1}, Lorg/mozilla/geckoview/PromptController$PromptHandler;->newPrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;

    move-result-object p1

    .line 116
    if-nez p1, :cond_1

    .line 118
    return-void

    .line 120
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 122
    return-void

    .line 125
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/PromptController;->mStorage:Lorg/mozilla/geckoview/PromptController$PromptStorage;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PromptController$PromptStorage;->update(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;)V

    .line 126
    return-void
.end method
