.class public interface abstract Lorg/mozilla/geckoview/ExperimentDelegate;
.super Ljava/lang/Object;
.source "ExperimentDelegate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;
    }
.end annotation


# virtual methods
.method public onGetExperimentFeature(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 45
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 46
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 47
    new-instance v0, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    const/4 v1, -0x4

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 49
    return-object p1
.end method

.method public onRecordExperimentExposureEvent(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 97
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 98
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 99
    new-instance p2, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    const/4 v0, -0x4

    invoke-direct {p2, v0}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 101
    return-object p1
.end method

.method public onRecordExposureEvent(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 72
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 73
    new-instance v0, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    const/4 v1, -0x4

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 75
    return-object p1
.end method

.method public onRecordMalformedConfigurationEvent(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 117
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 118
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 119
    new-instance p2, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;

    const/4 v0, -0x4

    invoke-direct {p2, v0}, Lorg/mozilla/geckoview/ExperimentDelegate$ExperimentException;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 121
    return-object p1
.end method
