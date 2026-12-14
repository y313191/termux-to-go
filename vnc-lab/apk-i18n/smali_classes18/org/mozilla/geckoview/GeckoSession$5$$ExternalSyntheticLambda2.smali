.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$5;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

.field public final synthetic f$2:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$5;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$5;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$5$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/gecko/util/GeckoBundle;

    check-cast p1, Ljava/io/InputStream;

    invoke-static {v0, v1, v2, p1}, Lorg/mozilla/geckoview/GeckoSession$5;->$r8$lambda$e-QZ4DLfu-3tbpcFKVQKIxugkBg(Lorg/mozilla/geckoview/GeckoSession$5;Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/io/InputStream;)V

    return-void
.end method
