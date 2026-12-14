.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$3;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoSession$3;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoSession$3;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    check-cast p1, Lorg/mozilla/geckoview/WebResponse;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoSession$3;->$r8$lambda$yzZXpJr6hPHZVAU5W3ngsqvF2JI(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method
