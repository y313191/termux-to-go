.class public Lorg/mozilla/gecko/ClientAuthCertificateManager;
.super Ljava/lang/Object;
.source "ClientAuthCertificateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;,
        Lorg/mozilla/gecko/ClientAuthCertificateManager$UnsuitableCertificateException;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ClientAuthCertManager"

.field private static sClientAuthCertificateManager:Lorg/mozilla/gecko/ClientAuthCertificateManager;


# instance fields
.field private final mCertificates:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const/4 v0, 0x0

    sput-object v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->sClientAuthCertificateManager:Lorg/mozilla/gecko/ClientAuthCertificateManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->mCertificates:Ljava/util/ArrayList;

    .line 47
    return-void
.end method

.method private findCertificateByAlias(Ljava/lang/String;)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
    .locals 3

    .line 60
    iget-object v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->mCertificates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 61
    invoke-static {v1}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->-$$Nest$fgetmAlias(Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 62
    return-object v1

    .line 64
    :cond_0
    goto :goto_0

    .line 65
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private findCertificateByBytes([B)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
    .locals 3

    .line 113
    iget-object v0, p0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->mCertificates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    .line 114
    invoke-virtual {v1}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getCertificateBytes()[B

    move-result-object v2

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 115
    return-object v1

    .line 117
    :cond_0
    goto :goto_0

    .line 118
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private static getCertificateFromAlias(Ljava/lang/String;)[B
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 73
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->getSingleton()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    move-result-object v0

    .line 74
    monitor-enter v0

    .line 75
    :try_start_0
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->findCertificateByAlias(Ljava/lang/String;)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    move-result-object v1

    .line 76
    if-eqz v1, :cond_0

    .line 77
    invoke-virtual {v1}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getCertificateBytes()[B

    move-result-object p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 83
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p0}, Landroid/security/KeyChain;->getCertificateChain(Landroid/content/Context;Ljava/lang/String;)[Ljava/security/cert/X509Certificate;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/security/KeyChainException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    nop

    .line 88
    if-eqz v2, :cond_2

    :try_start_2
    array-length v3, v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v4, 0x1

    if-ge v3, v4, :cond_1

    goto :goto_0

    .line 92
    :cond_1
    :try_start_3
    new-instance v3, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    invoke-direct {v3, p0, v2}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;-><init>(Ljava/lang/String;[Ljava/security/cert/X509Certificate;)V

    .line 93
    iget-object p0, v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->mCertificates:Ljava/util/ArrayList;

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-virtual {v3}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getCertificateBytes()[B

    move-result-object p0
    :try_end_3
    .catch Lorg/mozilla/gecko/ClientAuthCertificateManager$UnsuitableCertificateException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v0

    return-object p0

    .line 95
    :catch_0
    move-exception p0

    .line 96
    const-string v2, "ClientAuthCertManager"

    const-string v3, "unsuitable certificate"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    monitor-exit v0

    .line 99
    return-object v1

    .line 89
    :cond_2
    :goto_0
    monitor-exit v0

    return-object v1

    .line 84
    :catch_1
    move-exception p0

    goto :goto_1

    :catch_2
    move-exception p0

    .line 85
    :goto_1
    const-string v2, "ClientAuthCertManager"

    const-string v3, "getCertificateChain failed"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    monitor-exit v0

    return-object v1

    .line 98
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private static getCertificateIssuersBytes([B)[[B
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 125
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->getSingleton()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    move-result-object v0

    .line 126
    monitor-enter v0

    .line 127
    :try_start_0
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->findCertificateByBytes([B)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    move-result-object p0

    .line 128
    if-nez p0, :cond_0

    .line 129
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 131
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->getIssuersBytes()[[B

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 132
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static getClientAuthCertificates()[Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 105
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->getSingleton()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    move-result-object v0

    .line 106
    monitor-enter v0

    .line 107
    :try_start_0
    iget-object v1, v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;->mCertificates:Ljava/util/ArrayList;

    const/4 v2, 0x0

    new-array v2, v2, [Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    monitor-exit v0

    return-object v1

    .line 108
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static getSingleton()Lorg/mozilla/gecko/ClientAuthCertificateManager;
    .locals 2

    .line 50
    const-class v0, Lorg/mozilla/gecko/ClientAuthCertificateManager;

    monitor-enter v0

    .line 51
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;->sClientAuthCertificateManager:Lorg/mozilla/gecko/ClientAuthCertificateManager;

    if-nez v1, :cond_0

    .line 52
    new-instance v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;

    invoke-direct {v1}, Lorg/mozilla/gecko/ClientAuthCertificateManager;-><init>()V

    sput-object v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;->sClientAuthCertificateManager:Lorg/mozilla/gecko/ClientAuthCertificateManager;

    .line 54
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/ClientAuthCertificateManager;->sClientAuthCertificateManager:Lorg/mozilla/gecko/ClientAuthCertificateManager;

    monitor-exit v0

    return-object v1

    .line 55
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static sign([B[BLjava/lang/String;)[B
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 143
    invoke-static {}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->getSingleton()Lorg/mozilla/gecko/ClientAuthCertificateManager;

    move-result-object v0

    .line 144
    monitor-enter v0

    .line 145
    :try_start_0
    invoke-direct {v0, p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager;->findCertificateByBytes([B)Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;

    move-result-object p0

    .line 146
    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 147
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 151
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {p0}, Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;->-$$Nest$fgetmAlias(Lorg/mozilla/gecko/ClientAuthCertificateManager$ClientAuthCertificate;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/security/KeyChain;->getPrivateKey(Landroid/content/Context;Ljava/lang/String;)Ljava/security/PrivateKey;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_a
    .catch Landroid/security/KeyChainException; {:try_start_1 .. :try_end_1} :catch_9
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    nop

    .line 156
    if-nez p0, :cond_1

    .line 157
    :try_start_2
    const-string p0, "ClientAuthCertManager"

    const-string p1, "couldn\'t get private key"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    monitor-exit v0

    return-object v1

    .line 161
    :cond_1
    const-string v2, "raw"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_2

    .line 164
    :try_start_3
    const-string p2, "RSA/None/NoPadding"

    invoke-static {p2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p2
    :try_end_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljavax/crypto/NoSuchPaddingException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 168
    nop

    .line 170
    const/4 v2, 0x1

    :try_start_4
    invoke-virtual {p2, v2, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
    :try_end_4
    .catch Ljava/security/InvalidKeyException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 174
    nop

    .line 176
    :try_start_5
    invoke-virtual {p2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_5
    .catch Ljavax/crypto/BadPaddingException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljavax/crypto/IllegalBlockSizeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    monitor-exit v0

    return-object p0

    .line 177
    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 178
    :goto_0
    const-string p1, "ClientAuthCertManager"

    const-string p2, "doFinal failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 179
    monitor-exit v0

    return-object v1

    .line 171
    :catch_2
    move-exception p0

    .line 172
    const-string p1, "ClientAuthCertManager"

    const-string p2, "init failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 173
    monitor-exit v0

    return-object v1

    .line 165
    :catch_3
    move-exception p0

    goto :goto_1

    :catch_4
    move-exception p0

    .line 166
    :goto_1
    const-string p1, "ClientAuthCertManager"

    const-string p2, "getInstance failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 167
    monitor-exit v0

    return-object v1

    .line 183
    :cond_2
    const-string v2, "NoneWithRSA"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "NoneWithECDSA"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 184
    const-string p0, "ClientAuthCertManager"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "given unexpected algorithm "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    return-object v1

    .line 190
    :cond_3
    :try_start_7
    invoke-static {p2}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object p2
    :try_end_7
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_7 .. :try_end_7} :catch_8
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 194
    nop

    .line 196
    :try_start_8
    invoke-virtual {p2, p0}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V
    :try_end_8
    .catch Ljava/security/InvalidKeyException; {:try_start_8 .. :try_end_8} :catch_7
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 200
    nop

    .line 202
    :try_start_9
    invoke-virtual {p2, p1}, Ljava/security/Signature;->update([B)V
    :try_end_9
    .catch Ljava/security/SignatureException; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 206
    nop

    .line 208
    :try_start_a
    invoke-virtual {p2}, Ljava/security/Signature;->sign()[B

    move-result-object p0
    :try_end_a
    .catch Ljava/security/SignatureException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    :try_start_b
    monitor-exit v0

    return-object p0

    .line 209
    :catch_5
    move-exception p0

    .line 210
    const-string p1, "ClientAuthCertManager"

    const-string p2, "sign failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    monitor-exit v0

    return-object v1

    .line 203
    :catch_6
    move-exception p0

    .line 204
    const-string p1, "ClientAuthCertManager"

    const-string p2, "update failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 205
    monitor-exit v0

    return-object v1

    .line 197
    :catch_7
    move-exception p0

    .line 198
    const-string p1, "ClientAuthCertManager"

    const-string p2, "initSign failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 199
    monitor-exit v0

    return-object v1

    .line 191
    :catch_8
    move-exception p0

    .line 192
    const-string p1, "ClientAuthCertManager"

    const-string p2, "getInstance failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 193
    monitor-exit v0

    return-object v1

    .line 152
    :catch_9
    move-exception p0

    goto :goto_2

    :catch_a
    move-exception p0

    .line 153
    :goto_2
    const-string p1, "ClientAuthCertManager"

    const-string p2, "getPrivateKey failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 154
    monitor-exit v0

    return-object v1

    .line 213
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    throw p0
.end method
