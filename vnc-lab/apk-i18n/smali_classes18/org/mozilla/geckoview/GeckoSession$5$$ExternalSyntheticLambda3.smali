.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$5;

.field public final synthetic f$1:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoSession$5;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda3;->f$1:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public final onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoSession$5;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda3;->f$1:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoSession$5;->$r8$lambda$X1JPBZ05h5oG8-xfHYowqRnvaEY(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
