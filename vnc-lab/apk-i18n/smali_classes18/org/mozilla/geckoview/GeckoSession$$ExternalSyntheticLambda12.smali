.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda12;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method


# virtual methods
.method public final onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda12;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->$r8$lambda$VJmB7mv40dNnj8kWPpSVcox0diU(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
