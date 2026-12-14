.class public interface abstract Lorg/mozilla/geckoview/WebPushDelegate;
.super Ljava/lang/Object;
.source "WebPushDelegate.java"


# virtual methods
.method public onGetSubscription(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebPushSubscription;",
            ">;"
        }
    .end annotation

    .line 45
    const/4 p1, 0x0

    return-object p1
.end method

.method public onSubscribe(Ljava/lang/String;[B)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebPushSubscription;",
            ">;"
        }
    .end annotation

    .line 31
    const/4 p1, 0x0

    return-object p1
.end method

.method public onUnsubscribe(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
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

    .line 59
    const/4 p1, 0x0

    return-object p1
.end method
