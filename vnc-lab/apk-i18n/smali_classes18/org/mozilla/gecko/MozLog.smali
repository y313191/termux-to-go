.class public Lorg/mozilla/gecko/MozLog;
.super Ljava/lang/Object;
.source "MozLog.java"


# static fields
.field public static final LOG_LEVEL_DEBUG:I = 0x4

.field public static final LOG_LEVEL_DISABLE:I = 0x0

.field public static final LOG_LEVEL_ERROR:I = 0x1

.field public static final LOG_LEVEL_INFO:I = 0x3

.field public static final LOG_LEVEL_VERBOSE:I = 0x5

.field public static final LOG_LEVEL_WARNING:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String; = "MozLog"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 33
    const/4 v0, 0x4

    invoke-static {p0, v0, p1}, Lorg/mozilla/gecko/MozLog;->print(Ljava/lang/String;ILjava/lang/String;)V

    .line 34
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 37
    const/4 v0, 0x1

    invoke-static {p0, v0, p1}, Lorg/mozilla/gecko/MozLog;->print(Ljava/lang/String;ILjava/lang/String;)V

    .line 38
    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 41
    const/4 v0, 0x3

    invoke-static {p0, v0, p1}, Lorg/mozilla/gecko/MozLog;->print(Ljava/lang/String;ILjava/lang/String;)V

    .line 42
    return-void
.end method

.method public static print(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    .line 23
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    invoke-static {p0, p1, p2}, Lorg/mozilla/gecko/MozLog;->printNative(Ljava/lang/String;ILjava/lang/String;)V

    .line 25
    return-void

    .line 28
    :cond_0
    const-class v0, Ljava/lang/String;

    .line 29
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-class v1, Ljava/lang/String;

    filled-new-array {v0, p0, p1, v1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 28
    const-class p1, Lorg/mozilla/gecko/MozLog;

    const-string p2, "printNative"

    invoke-static {p1, p2, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    return-void
.end method

.method private static native printNative(Ljava/lang/String;ILjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        stubName = "Print"
    .end annotation
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 45
    const/4 v0, 0x5

    invoke-static {p0, v0, p1}, Lorg/mozilla/gecko/MozLog;->print(Ljava/lang/String;ILjava/lang/String;)V

    .line 46
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 49
    const/4 v0, 0x2

    invoke-static {p0, v0, p1}, Lorg/mozilla/gecko/MozLog;->print(Ljava/lang/String;ILjava/lang/String;)V

    .line 50
    return-void
.end method
