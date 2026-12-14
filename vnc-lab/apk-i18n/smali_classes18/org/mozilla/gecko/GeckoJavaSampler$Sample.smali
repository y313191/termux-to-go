.class Lorg/mozilla/gecko/GeckoJavaSampler$Sample;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Sample"
.end annotation


# instance fields
.field public final mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

.field public final mJavaTime:J

.field public final mThreadId:J

.field public final mTime:D


# direct methods
.method public constructor <init>(J[Ljava/lang/StackTraceElement;)V
    .locals 6

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mThreadId:J

    .line 134
    array-length p1, p3

    new-array p1, p1, [Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    .line 135
    sget-object p1, Lorg/mozilla/gecko/GeckoThread$State;->JNI_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result p1

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_0

    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->-$$Nest$smgetProfilerTime()D

    move-result-wide p1

    goto :goto_0

    :cond_0
    move-wide p1, v0

    :goto_0
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mTime:D

    .line 139
    iget-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mTime:D

    cmpl-double p1, p1, v0

    if-nez p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    goto :goto_1

    :cond_1
    const-wide/16 p1, 0x0

    :goto_1
    iput-wide p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mJavaTime:J

    .line 141
    const/4 p1, 0x0

    :goto_2
    array-length p2, p3

    if-ge p1, p2, :cond_2

    .line 142
    iget-object p2, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;->mFrames:[Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    array-length v0, p3

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p1

    new-instance v1, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;

    aget-object v2, p3, p1

    .line 144
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    aget-object v3, p3, p1

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    aget-object v4, p3, p1

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;-><init>(Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/gecko/GeckoJavaSampler$Frame-IA;)V

    aput-object v1, p2, v0

    .line 141
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 146
    :cond_2
    return-void
.end method
