.class public final synthetic Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;->$r8$lambda$qpYZ9QZshy8NgPi21_vQ6y-Abkw(Lorg/mozilla/geckoview/GeckoDisplay$ScreenshotBuilder;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
