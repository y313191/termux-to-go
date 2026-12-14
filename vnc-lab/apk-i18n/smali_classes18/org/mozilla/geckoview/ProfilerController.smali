.class public Lorg/mozilla/geckoview/ProfilerController;
.super Ljava/lang/Object;
.source "ProfilerController.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "ProfilerController"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addMarker(Ljava/lang/String;)V
    .locals 1

    .line 157
    const/4 v0, 0x0

    invoke-static {p0, v0, v0, v0}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 158
    return-void
.end method

.method public static addMarker(Ljava/lang/String;Ljava/lang/Double;)V
    .locals 1

    .line 132
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 133
    return-void
.end method

.method public static addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 0

    .line 101
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/gecko/GeckoJavaSampler;->addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 102
    return-void
.end method

.method public static addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;)V
    .locals 1

    .line 118
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lorg/mozilla/gecko/GeckoJavaSampler;->addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 119
    return-void
.end method

.method public static addMarker(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 145
    const/4 v0, 0x0

    invoke-static {p0, v0, v0, p1}, Lorg/mozilla/geckoview/ProfilerController;->addMarker(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;)V

    .line 146
    return-void
.end method

.method public static getProfilerTime()Ljava/lang/Double;
    .locals 1

    .line 84
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->tryToGetProfilerTime()Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public static isProfilerActive()Z
    .locals 1

    .line 70
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->isProfilerActive()Z

    move-result v0

    return v0
.end method

.method public static startProfiler([Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 172
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoJavaSampler;->startProfiler([Ljava/lang/String;[Ljava/lang/String;)V

    .line 173
    return-void
.end method

.method public static stopProfiler()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "[B>;"
        }
    .end annotation

    .line 182
    invoke-static {}, Lorg/mozilla/gecko/GeckoJavaSampler;->stopProfiler()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method
