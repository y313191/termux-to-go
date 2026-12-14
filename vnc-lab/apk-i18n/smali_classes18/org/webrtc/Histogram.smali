.class Lorg/webrtc/Histogram;
.super Ljava/lang/Object;
.source "Histogram.java"


# instance fields
.field private final handle:J


# direct methods
.method private constructor <init>(J)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-wide p1, p0, Lorg/webrtc/Histogram;->handle:J

    .line 27
    return-void
.end method

.method public static createCounts(Ljava/lang/String;III)Lorg/webrtc/Histogram;
    .locals 0

    .line 30
    new-instance p0, Lorg/webrtc/Histogram;

    const-wide/16 p1, 0x0

    invoke-direct {p0, p1, p2}, Lorg/webrtc/Histogram;-><init>(J)V

    return-object p0
.end method

.method public static createEnumeration(Ljava/lang/String;I)Lorg/webrtc/Histogram;
    .locals 2

    .line 34
    new-instance p0, Lorg/webrtc/Histogram;

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lorg/webrtc/Histogram;-><init>(J)V

    return-object p0
.end method


# virtual methods
.method public addSample(I)V
    .locals 0

    .line 38
    return-void
.end method
