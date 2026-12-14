.class public final synthetic Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$1:[B

.field public final synthetic f$2:[B

.field public final synthetic f$3:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

.field public final synthetic f$4:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$5:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$6:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$0:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$1:[B

    iput-object p3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$2:[B

    iput-object p4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$3:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iput-object p5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$4:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p6, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$5:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p7, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$6:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$0:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$1:[B

    iget-object v2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$2:[B

    iget-object v3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$3:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iget-object v4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$4:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$5:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v6, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;->f$6:Lorg/mozilla/geckoview/GeckoResult;

    invoke-static/range {v0 .. v6}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$3(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method
