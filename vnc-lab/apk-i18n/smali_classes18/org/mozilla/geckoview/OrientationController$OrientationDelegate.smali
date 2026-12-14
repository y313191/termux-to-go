.class public interface abstract Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;
.super Ljava/lang/Object;
.source "OrientationController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/OrientationController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OrientationDelegate"
.end annotation


# virtual methods
.method public onOrientationLock(I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 52
    const/4 p1, 0x0

    return-object p1
.end method

.method public onOrientationUnlock()V
    .locals 0

    .line 57
    return-void
.end method
