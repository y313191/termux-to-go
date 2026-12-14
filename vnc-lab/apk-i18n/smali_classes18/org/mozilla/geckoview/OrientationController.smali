.class public Lorg/mozilla/geckoview/OrientationController;
.super Ljava/lang/Object;
.source "OrientationController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;
    }
.end annotation


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDelegate()Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;
    .locals 1

    .line 37
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 38
    iget-object v0, p0, Lorg/mozilla/geckoview/OrientationController;->mDelegate:Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    return-object v0
.end method

.method public setDelegate(Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;)V
    .locals 0

    .line 25
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 26
    iput-object p1, p0, Lorg/mozilla/geckoview/OrientationController;->mDelegate:Lorg/mozilla/geckoview/OrientationController$OrientationDelegate;

    .line 27
    return-void
.end method
