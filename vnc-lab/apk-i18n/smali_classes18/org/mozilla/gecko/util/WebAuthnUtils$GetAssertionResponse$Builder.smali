.class public final Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mAuthData:[B

.field private mAuthenticatorAttachment:Ljava/lang/String;

.field private mClientDataJson:[B

.field private mKeyHandle:[B

.field private mLargeBlobBlob:[B

.field private mLargeBlobWritten:Ljava/lang/Boolean;

.field private mPrfFirst:[B

.field private mPrfSecond:[B

.field private mSignature:[B

.field private mUserHandle:[B


# direct methods
.method static bridge synthetic -$$Nest$fgetmAuthData(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthData:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mClientDataJson:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mKeyHandle:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLargeBlobBlob(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mLargeBlobBlob:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLargeBlobWritten(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mLargeBlobWritten:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrfFirst(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mPrfFirst:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrfSecond(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mPrfSecond:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSignature(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mSignature:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mUserHandle:[B

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
    .locals 1

    .line 347
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)V

    return-object v0
.end method

.method public setAuthData([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 307
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthData:[B

    .line 308
    return-object p0
.end method

.method public setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 322
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    .line 323
    return-object p0
.end method

.method public setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 297
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mClientDataJson:[B

    .line 298
    return-object p0
.end method

.method public setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 302
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mKeyHandle:[B

    .line 303
    return-object p0
.end method

.method public setLargeBlobBlob([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 337
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mLargeBlobBlob:[B

    .line 338
    return-object p0
.end method

.method public setLargeBlobWritten(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 342
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mLargeBlobWritten:Ljava/lang/Boolean;

    .line 343
    return-object p0
.end method

.method public setPrfFirst([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 327
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mPrfFirst:[B

    .line 328
    return-object p0
.end method

.method public setPrfSecond([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 332
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mPrfSecond:[B

    .line 333
    return-object p0
.end method

.method public setSignature([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 312
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mSignature:[B

    .line 313
    return-object p0
.end method

.method public setUserHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 317
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mUserHandle:[B

    .line 318
    return-object p0
.end method
