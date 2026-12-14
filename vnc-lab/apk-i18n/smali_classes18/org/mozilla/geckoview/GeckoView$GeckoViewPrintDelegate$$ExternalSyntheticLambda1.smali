.class public final synthetic Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    .line 0
    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;->lambda$onPrint$1(Ljava/lang/Throwable;)V

    return-void
.end method
