.class public final Lorg/webrtc/CryptoOptions;
.super Ljava/lang/Object;
.source "CryptoOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/webrtc/CryptoOptions$Srtp;,
        Lorg/webrtc/CryptoOptions$SFrame;,
        Lorg/webrtc/CryptoOptions$Builder;
    }
.end annotation


# instance fields
.field private final sframe:Lorg/webrtc/CryptoOptions$SFrame;

.field private final srtp:Lorg/webrtc/CryptoOptions$Srtp;


# direct methods
.method private constructor <init>(ZZZZZZ)V
    .locals 9

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v8, Lorg/webrtc/CryptoOptions$Srtp;

    const/4 v7, 0x0

    move-object v0, v8

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v7}, Lorg/webrtc/CryptoOptions$Srtp;-><init>(Lorg/webrtc/CryptoOptions;ZZZZZLorg/webrtc/CryptoOptions$Srtp-IA;)V

    iput-object v8, p0, Lorg/webrtc/CryptoOptions;->srtp:Lorg/webrtc/CryptoOptions$Srtp;

    .line 122
    new-instance p1, Lorg/webrtc/CryptoOptions$SFrame;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p6, p2}, Lorg/webrtc/CryptoOptions$SFrame;-><init>(Lorg/webrtc/CryptoOptions;ZLorg/webrtc/CryptoOptions$SFrame-IA;)V

    iput-object p1, p0, Lorg/webrtc/CryptoOptions;->sframe:Lorg/webrtc/CryptoOptions$SFrame;

    .line 123
    return-void
.end method

.method synthetic constructor <init>(ZZZZZZLorg/webrtc/CryptoOptions-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/webrtc/CryptoOptions;-><init>(ZZZZZZ)V

    return-void
.end method

.method public static builder()Lorg/webrtc/CryptoOptions$Builder;
    .locals 2

    .line 126
    new-instance v0, Lorg/webrtc/CryptoOptions$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/webrtc/CryptoOptions$Builder;-><init>(Lorg/webrtc/CryptoOptions$Builder-IA;)V

    return-object v0
.end method


# virtual methods
.method public getSFrame()Lorg/webrtc/CryptoOptions$SFrame;
    .locals 1

    .line 136
    iget-object v0, p0, Lorg/webrtc/CryptoOptions;->sframe:Lorg/webrtc/CryptoOptions$SFrame;

    return-object v0
.end method

.method public getSrtp()Lorg/webrtc/CryptoOptions$Srtp;
    .locals 1

    .line 131
    iget-object v0, p0, Lorg/webrtc/CryptoOptions;->srtp:Lorg/webrtc/CryptoOptions$Srtp;

    return-object v0
.end method
