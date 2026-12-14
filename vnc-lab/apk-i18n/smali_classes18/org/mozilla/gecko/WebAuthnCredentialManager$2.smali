.class Lorg/mozilla/gecko/WebAuthnCredentialManager$2;
.super Ljava/lang/Object;
.source "WebAuthnCredentialManager.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/WebAuthnCredentialManager;->prepareGetAssertion(Ljava/lang/String;[BLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/credentials/PrepareGetCredentialResponse;",
        "Landroid/credentials/GetCredentialException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$completed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$result:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 267
    iput-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$completed:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/credentials/GetCredentialException;)V
    .locals 3

    .line 297
    iget-object v0, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$completed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 298
    return-void

    .line 300
    :cond_0
    invoke-virtual {p1}, Landroid/credentials/GetCredentialException;->getType()Ljava/lang/String;

    move-result-object p1

    .line 304
    const-string v0, "android.credentials.GetCredentialException.TYPE_NO_CREDENTIAL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 305
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 306
    return-void

    .line 308
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "UNKNOWN_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 309
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 267
    check-cast p1, Landroid/credentials/GetCredentialException;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->onError(Landroid/credentials/GetCredentialException;)V

    return-void
.end method

.method public onResult(Landroid/credentials/PrepareGetCredentialResponse;)V
    .locals 3

    .line 270
    iget-object v0, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$completed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    .line 271
    return-void

    .line 273
    :cond_0
    nop

    .line 274
    const-string v0, "androidx.credentials.TYPE_PUBLIC_KEY_CREDENTIAL"

    invoke-virtual {p1, v0}, Landroid/credentials/PrepareGetCredentialResponse;->hasCredentialResults(Ljava/lang/String;)Z

    move-result v0

    .line 275
    nop

    .line 276
    invoke-virtual {p1}, Landroid/credentials/PrepareGetCredentialResponse;->hasAuthenticationResults()Z

    move-result v1

    .line 286
    if-nez v0, :cond_1

    if-nez v1, :cond_1

    .line 288
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 289
    return-void

    .line 292
    :cond_1
    iget-object v0, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-virtual {p1}, Landroid/credentials/PrepareGetCredentialResponse;->getPendingGetCredentialHandle()Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 293
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 267
    check-cast p1, Landroid/credentials/PrepareGetCredentialResponse;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->onResult(Landroid/credentials/PrepareGetCredentialResponse;)V

    return-void
.end method
