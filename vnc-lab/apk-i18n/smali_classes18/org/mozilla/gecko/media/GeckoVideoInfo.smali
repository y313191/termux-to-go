.class public final Lorg/mozilla/gecko/media/GeckoVideoInfo;
.super Ljava/lang/Object;
.source "GeckoVideoInfo.java"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final codecSpecificData:[B

.field public final displayHeight:I

.field public final displayWidth:I

.field public final duration:J

.field public final extraData:[B

.field public final mimeType:Ljava/lang/String;

.field public final pictureHeight:I

.field public final pictureWidth:I

.field public final rotation:I

.field public final stereoMode:I


# direct methods
.method public constructor <init>(IIIIIIJLjava/lang/String;[B[B)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->displayWidth:I

    .line 35
    iput p2, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->displayHeight:I

    .line 36
    iput p3, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->pictureWidth:I

    .line 37
    iput p4, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->pictureHeight:I

    .line 38
    iput p5, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->rotation:I

    .line 39
    iput p6, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->stereoMode:I

    .line 40
    iput-wide p7, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->duration:J

    .line 41
    iput-object p9, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->mimeType:Ljava/lang/String;

    .line 42
    iput-object p10, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->extraData:[B

    .line 43
    iput-object p11, p0, Lorg/mozilla/gecko/media/GeckoVideoInfo;->codecSpecificData:[B

    .line 44
    return-void
.end method
