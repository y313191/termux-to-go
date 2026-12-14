.class public final Lorg/mozilla/gecko/media/GeckoAudioInfo;
.super Ljava/lang/Object;
.source "GeckoAudioInfo.java"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final bitDepth:I

.field public final channels:I

.field public final codecSpecificData:[B

.field public final duration:J

.field public final mimeType:Ljava/lang/String;

.field public final profile:I

.field public final rate:I


# direct methods
.method public constructor <init>(IIIIJLjava/lang/String;[B)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->rate:I

    .line 29
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->channels:I

    .line 30
    iput p3, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->bitDepth:I

    .line 31
    iput p4, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->profile:I

    .line 32
    iput-wide p5, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->duration:J

    .line 33
    iput-object p7, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->mimeType:Ljava/lang/String;

    .line 34
    iput-object p8, p0, Lorg/mozilla/gecko/media/GeckoAudioInfo;->codecSpecificData:[B

    .line 35
    return-void
.end method
