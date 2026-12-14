.class public final synthetic Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Boolean;

.field public final synthetic f$1:[B

.field public final synthetic f$2:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

.field public final synthetic f$3:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$4:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$5:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$6:[B

.field public final synthetic f$7:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Boolean;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$0:Ljava/lang/Boolean;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$1:[B

    iput-object p3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$2:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iput-object p4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$3:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$4:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p6, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$5:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p7, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$6:[B

    iput-object p8, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$7:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$0:Ljava/lang/Boolean;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$1:[B

    iget-object v2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$2:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iget-object v3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$3:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$4:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$5:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v6, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$6:[B

    iget-object v7, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;->f$7:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnGetAssertion$2(Ljava/lang/Boolean;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    return-void
.end method
