.class public final synthetic Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$2:[B

.field public final synthetic f$3:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

.field public final synthetic f$4:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$5:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$0:Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$2:[B

    iput-object p4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$3:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iput-object p5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$4:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p6, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$5:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$0:Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$2:[B

    iget-object v3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$3:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iget-object v4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$4:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;->f$5:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$6(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
