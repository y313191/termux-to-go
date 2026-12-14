.class Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "ClientAuthCertificateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/ClientAuthCertificateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ClientAuthCertificate"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ClientAuthCertificate"

.field private static sECKey:I

.field private static sRSAKey:I


# instance fields
.field private mAlias:Ljava/lang/String;

.field private mCertificateBytes:[B

.field private mIssuersBytes:[[B

.field private mKeyParameters:[B

.field private mType:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmAlias(Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mAlias:Ljava/lang/String;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 238
    const/4 v0, 0x2

    sput v0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->sRSAKey:I

    .line 240
    const/4 v0, 0x3

    sput v0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->sECKey:I

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[Ljava/security/cert/X509Certificate;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/gecko/ClientAuthCertificateManager$UnsuitableCertificateException;
        }
    .end annotation

    .line 249
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 250
    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mAlias:Ljava/lang/String;

    .line 251
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 252
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p2, v2

    .line 253
    iget-object v4, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mCertificateBytes:[B

    const-string v5, "getEncoded() failed"

    const-string v6, "ClientAuthCertificate"

    if-nez v4, :cond_0

    .line 255
    :try_start_0
    invoke-virtual {v3}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v3

    iput-object v3, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mCertificateBytes:[B
    :try_end_0
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 259
    goto :goto_1

    .line 256
    :catch_0
    move-exception p1

    .line 257
    invoke-static {v6, v5, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 258
    new-instance p1, Lorg/mozilla/gecko/ClientAuthCertificateManager$UnsuitableCertificateException;

    const-string p2, "couldn\'t get certificate bytes"

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/ClientAuthCertificateManager$UnsuitableCertificateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 262
    :cond_0
    :try_start_1
    invoke-virtual {v3}, Ljava/security/cert/X509Certificate;->getEncoded()[B

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    .line 267
    nop

    .line 252
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 263
    :catch_1
    move-exception v0

    .line 264
    invoke-static {v6, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 266
    nop

    .line 270
    :cond_1
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v2, 0x1

    aput v1, v0, v2

    aput v1, v0, v1

    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[B

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mIssuersBytes:[[B

    .line 271
    aget-object p1, p2, v1

    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p1

    .line 272
    instance-of p2, p1, Ljava/security/interfaces/RSAPublicKey;

    if-eqz p2, :cond_2

    .line 273
    check-cast p1, Ljava/security/interfaces/RSAPublicKey;

    invoke-interface {p1}, Ljava/security/interfaces/RSAPublicKey;->getModulus()Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mKeyParameters:[B

    .line 274
    sget p1, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->sRSAKey:I

    iput p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mType:I

    goto :goto_2

    .line 275
    :cond_2
    instance-of p2, p1, Ljava/security/interfaces/ECPublicKey;

    if-eqz p2, :cond_3

    .line 278
    invoke-interface {p1}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mKeyParameters:[B

    .line 279
    sget p1, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->sECKey:I

    iput p1, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mType:I

    .line 283
    :goto_2
    return-void

    .line 281
    :cond_3
    new-instance p1, Lorg/mozilla/gecko/ClientAuthCertificateManager$UnsuitableCertificateException;

    const-string p2, "unsupported key type"

    invoke-direct {p1, p2}, Lorg/mozilla/gecko/ClientAuthCertificateManager$UnsuitableCertificateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getKeyParameters()[B
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 301
    iget-object v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mKeyParameters:[B

    return-object v0
.end method

.method private getType()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 306
    iget v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mType:I

    return v0
.end method


# virtual methods
.method protected native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public getCertificateBytes()[B
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 291
    iget-object v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mCertificateBytes:[B

    return-object v0
.end method

.method public getIssuersBytes()[[B
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 296
    iget-object v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->mIssuersBytes:[[B

    return-object v0
.end method
