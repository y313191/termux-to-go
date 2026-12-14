.class public final synthetic Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult$Consumer;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult$Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/geckoview/GeckoResult$Consumer;

    return-void
.end method


# virtual methods
.method public final onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/geckoview/GeckoResult$Consumer;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$accept$1(Lorg/mozilla/geckoview/GeckoResult$Consumer;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
