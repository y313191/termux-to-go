.class public Lorg/webrtc/CryptoOptions$Builder;
.super Ljava/lang/Object;
.source "CryptoOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/CryptoOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private enableAes128Sha1_32CryptoCipher:Z

.field private enableAes128Sha1_80CryptoCipher:Z

.field private enableEncryptedRtpHeaderExtensions:Z

.field private enableGcmCryptoSuites:Z

.field private preferGcmCryptoSuites:Z

.field private requireFrameEncryption:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/webrtc/CryptoOptions$Builder;->enableGcmCryptoSuites:Z

    .line 145
    iput-boolean v0, p0, Lorg/webrtc/CryptoOptions$Builder;->enableAes128Sha1_80CryptoCipher:Z

    .line 146
    iput-boolean v0, p0, Lorg/webrtc/CryptoOptions$Builder;->enableEncryptedRtpHeaderExtensions:Z

    .line 149
    return-void
.end method

.method synthetic constructor <init>(Lorg/webrtc/CryptoOptions$Builder-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/webrtc/CryptoOptions$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public createCryptoOptions()Lorg/webrtc/CryptoOptions;
    .locals 9

    .line 183
    new-instance v8, Lorg/webrtc/CryptoOptions;

    iget-boolean v1, p0, Lorg/webrtc/CryptoOptions$Builder;->enableGcmCryptoSuites:Z

    iget-boolean v2, p0, Lorg/webrtc/CryptoOptions$Builder;->preferGcmCryptoSuites:Z

    iget-boolean v3, p0, Lorg/webrtc/CryptoOptions$Builder;->enableAes128Sha1_32CryptoCipher:Z

    iget-boolean v4, p0, Lorg/webrtc/CryptoOptions$Builder;->enableAes128Sha1_80CryptoCipher:Z

    iget-boolean v5, p0, Lorg/webrtc/CryptoOptions$Builder;->enableEncryptedRtpHeaderExtensions:Z

    iget-boolean v6, p0, Lorg/webrtc/CryptoOptions$Builder;->requireFrameEncryption:Z

    const/4 v7, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lorg/webrtc/CryptoOptions;-><init>(ZZZZZZLorg/webrtc/CryptoOptions-IA;)V

    return-object v8
.end method

.method public setEnableAes128Sha1_32CryptoCipher(Z)Lorg/webrtc/CryptoOptions$Builder;
    .locals 0

    .line 162
    iput-boolean p1, p0, Lorg/webrtc/CryptoOptions$Builder;->enableAes128Sha1_32CryptoCipher:Z

    .line 163
    return-object p0
.end method

.method public setEnableAes128Sha1_80CryptoCipher(Z)Lorg/webrtc/CryptoOptions$Builder;
    .locals 0

    .line 167
    iput-boolean p1, p0, Lorg/webrtc/CryptoOptions$Builder;->enableAes128Sha1_80CryptoCipher:Z

    .line 168
    return-object p0
.end method

.method public setEnableEncryptedRtpHeaderExtensions(Z)Lorg/webrtc/CryptoOptions$Builder;
    .locals 0

    .line 173
    iput-boolean p1, p0, Lorg/webrtc/CryptoOptions$Builder;->enableEncryptedRtpHeaderExtensions:Z

    .line 174
    return-object p0
.end method

.method public setEnableGcmCryptoSuites(Z)Lorg/webrtc/CryptoOptions$Builder;
    .locals 0

    .line 152
    iput-boolean p1, p0, Lorg/webrtc/CryptoOptions$Builder;->enableGcmCryptoSuites:Z

    .line 153
    return-object p0
.end method

.method public setPreferGcmCryptoSuites(Z)Lorg/webrtc/CryptoOptions$Builder;
    .locals 0

    .line 157
    iput-boolean p1, p0, Lorg/webrtc/CryptoOptions$Builder;->preferGcmCryptoSuites:Z

    .line 158
    return-object p0
.end method

.method public setRequireFrameEncryption(Z)Lorg/webrtc/CryptoOptions$Builder;
    .locals 0

    .line 178
    iput-boolean p1, p0, Lorg/webrtc/CryptoOptions$Builder;->requireFrameEncryption:Z

    .line 179
    return-object p0
.end method
