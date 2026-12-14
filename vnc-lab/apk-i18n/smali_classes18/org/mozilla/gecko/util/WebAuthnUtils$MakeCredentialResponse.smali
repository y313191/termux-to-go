.class public Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MakeCredentialResponse"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final attestationObject:[B

.field public final authenticatorAttachment:Ljava/lang/String;

.field public final clientDataJson:[B

.field public final credProps:Ljava/lang/Boolean;

.field public final keyHandle:[B

.field public final largeBlobSupported:Ljava/lang/Boolean;

.field public final prfEnabled:Ljava/lang/Boolean;

.field public final prfFirst:[B

.field public final prfSecond:[B

.field public final transports:[Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 210
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->clientDataJson:[B

    .line 211
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->keyHandle:[B

    .line 212
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmAttestationObject(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->attestationObject:[B

    .line 213
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmTransports(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->transports:[Ljava/lang/String;

    .line 214
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 215
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmCredProps(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->credProps:Ljava/lang/Boolean;

    .line 216
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmPrfEnabled(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfEnabled:Ljava/lang/Boolean;

    .line 217
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmPrfFirst(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfFirst:[B

    .line 218
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmPrfSecond(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfSecond:[B

    .line 219
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmLargeBlobSupported(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->largeBlobSupported:Ljava/lang/Boolean;

    .line 220
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 226
    const-string v1, "clientDataJson="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->clientDataJson:[B

    .line 228
    const/16 v3, 0xb

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 227
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 230
    const-string v2, ", keyHandle="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->keyHandle:[B

    .line 232
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 231
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 234
    const-string v2, ", attestationObject="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->attestationObject:[B

    .line 236
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 235
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 238
    const-string v2, ", transports="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->transports:[Ljava/lang/String;

    .line 239
    const-string v4, ", "

    invoke-static {v4, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 241
    const-string v1, ", authenticatorAttachment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    :cond_0
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->credProps:Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    .line 244
    const-string v1, ", credProps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->credProps:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 246
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfEnabled:Ljava/lang/Boolean;

    if-eqz v1, :cond_2

    .line 247
    const-string v1, ", prfEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfEnabled:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 249
    :cond_2
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfFirst:[B

    if-eqz v1, :cond_3

    .line 250
    const-string v1, ", prfFirst="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfFirst:[B

    .line 252
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 251
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    :cond_3
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfSecond:[B

    if-eqz v1, :cond_4

    .line 256
    const-string v1, ", prfSecond="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->prfSecond:[B

    .line 258
    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 257
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    :cond_4
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->largeBlobSupported:Ljava/lang/Boolean;

    if-eqz v1, :cond_5

    .line 262
    const-string v1, ", largeBlobSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->largeBlobSupported:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 264
    :cond_5
    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
