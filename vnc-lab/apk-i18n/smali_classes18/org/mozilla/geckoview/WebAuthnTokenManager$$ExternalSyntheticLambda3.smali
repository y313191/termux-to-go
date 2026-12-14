.class public final synthetic Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnFailureListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public final onFailure(Ljava/lang/Exception;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V

    return-void
.end method
