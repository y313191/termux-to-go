.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$3;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

.field public final synthetic f$2:Lorg/mozilla/geckoview/WebResponse;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$3;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/WebResponse;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoSession$3;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$1:Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/WebResponse;

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$3;->$r8$lambda$SEQ1l3ZO7duiZJRDZwYG0o8u0k0(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method
