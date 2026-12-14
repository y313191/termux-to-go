.class Lorg/mozilla/gecko/GeckoJavaSampler$Marker;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Marker"
.end annotation


# instance fields
.field private final mEndJavaTime:J

.field private final mEndTime:D

.field private final mJavaTime:J

.field private final mMarkerName:Ljava/lang/String;

.field private final mText:Ljava/lang/String;

.field private final mThreadId:J

.field private final mTime:D


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 2

    .line 245
    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    .line 246
    invoke-static {p1, p2}, Lorg/mozilla/gecko/GeckoJavaSampler;->-$$Nest$smgetAdjustedThreadId(J)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mThreadId:J

    .line 247
    iput-object p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mMarkerName:Ljava/lang/String;

    .line 248
    iput-object p6, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mText:Ljava/lang/String;

    .line 250
    const-wide/16 p1, 0x0

    const-wide/16 v0, 0x0

    if-eqz p4, :cond_3

    .line 252
    invoke-virtual {p4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p3

    iput-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    .line 253
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    .line 254
    if-eqz p5, :cond_0

    .line 256
    invoke-virtual {p5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    .line 257
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    goto :goto_2

    .line 260
    :cond_0
    nop

    .line 261
    sget-object p3, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p3}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->-$$Nest$smgetProfilerTime()D

    move-result-wide p3

    goto :goto_0

    :cond_1
    move-wide p3, p1

    :goto_0
    iput-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    .line 265
    iget-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    cmpl-double p1, p3, p1

    if-nez p1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    :cond_2
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    goto :goto_2

    .line 270
    :cond_3
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    .line 271
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    .line 273
    if-eqz p5, :cond_4

    .line 275
    invoke-virtual {p5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    .line 276
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    goto :goto_2

    .line 278
    :cond_4
    sget-object p3, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p3}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->-$$Nest$smgetProfilerTime()D

    move-result-wide p3

    goto :goto_1

    :cond_5
    move-wide p3, p1

    :goto_1
    iput-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    .line 282
    iget-wide p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    cmpl-double p1, p3, p1

    if-nez p1, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    :cond_6
    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    .line 285
    :goto_2
    return-void
.end method


# virtual methods
.method protected native disposeNative()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public getEndTime()D
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 301
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 302
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndJavaTime:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->-$$Nest$smgetProfilerTime()D

    move-result-wide v2

    add-double/2addr v0, v2

    return-wide v0

    .line 304
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mEndTime:D

    return-wide v0
.end method

.method public getMarkerName()Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 314
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mMarkerName:Ljava/lang/String;

    return-object v0
.end method

.method public getMarkerText()Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 319
    iget-object v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mText:Ljava/lang/String;

    return-object v0
.end method

.method public getStartTime()D
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 293
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 294
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mJavaTime:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->-$$Nest$smgetProfilerTime()D

    move-result-wide v2

    add-double/2addr v0, v2

    return-wide v0

    .line 296
    :cond_0
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mTime:D

    return-wide v0
.end method

.method public getThreadId()J
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 309
    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Marker;->mThreadId:J

    return-wide v0
.end method
