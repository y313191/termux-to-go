.class public final Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mAttestationObject:[B

.field private mAuthenticatorAttachment:Ljava/lang/String;

.field private mClientDataJson:[B

.field private mCredProps:Ljava/lang/Boolean;

.field private mKeyHandle:[B

.field private mLargeBlobSupported:Ljava/lang/Boolean;

.field private mPrfEnabled:Ljava/lang/Boolean;

.field private mPrfFirst:[B

.field private mPrfSecond:[B

.field private mTransports:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAttestationObject(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAttestationObject:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mClientDataJson:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCredProps(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mCredProps:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mKeyHandle:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLargeBlobSupported(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mLargeBlobSupported:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrfEnabled(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mPrfEnabled:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrfFirst(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mPrfFirst:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPrfSecond(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mPrfSecond:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTransports(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mTransports:[Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
    .locals 1

    .line 204
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)V

    return-object v0
.end method

.method public setAttestationObject([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 164
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAttestationObject:[B

    .line 165
    return-object p0
.end method

.method public setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 174
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    .line 175
    return-object p0
.end method

.method public setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 154
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mClientDataJson:[B

    .line 155
    return-object p0
.end method

.method public setCredProps(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 179
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mCredProps:Ljava/lang/Boolean;

    .line 180
    return-object p0
.end method

.method public setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 159
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mKeyHandle:[B

    .line 160
    return-object p0
.end method

.method public setLargeBlobSupported(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 199
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mLargeBlobSupported:Ljava/lang/Boolean;

    .line 200
    return-object p0
.end method

.method public setPrfEnabled(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 184
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mPrfEnabled:Ljava/lang/Boolean;

    .line 185
    return-object p0
.end method

.method public setPrfFirst([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 189
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mPrfFirst:[B

    .line 190
    return-object p0
.end method

.method public setPrfSecond([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 194
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mPrfSecond:[B

    .line 195
    return-object p0
.end method

.method public setTransports([Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 169
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mTransports:[Ljava/lang/String;

    .line 170
    return-object p0
.end method
