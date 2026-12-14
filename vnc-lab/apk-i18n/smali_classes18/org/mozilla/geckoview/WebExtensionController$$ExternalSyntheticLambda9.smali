.class public final synthetic Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/WebExtensionController;

.field public final synthetic f$1:Lorg/mozilla/geckoview/WebExtension;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;->f$0:Lorg/mozilla/geckoview/WebExtensionController;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;->f$1:Lorg/mozilla/geckoview/WebExtension;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;->f$0:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;->f$1:Lorg/mozilla/geckoview/WebExtension;

    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController;->$r8$lambda$oFY9b_DVRdxazIMZ9Gw33cIGu1o(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
