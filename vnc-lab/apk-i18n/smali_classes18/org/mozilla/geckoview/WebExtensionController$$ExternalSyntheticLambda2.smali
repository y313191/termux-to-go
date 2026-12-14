.class public final synthetic Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/WebExtensionController;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lorg/mozilla/geckoview/WebExtensionController$Message;

.field public final synthetic f$3:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$4:Lorg/mozilla/gecko/util/EventCallback;

.field public final synthetic f$5:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/WebExtensionController;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/WebExtensionController$Message;

    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$3:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p5, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$4:Lorg/mozilla/gecko/util/EventCallback;

    iput-object p6, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$5:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/WebExtensionController$Message;

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$3:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$4:Lorg/mozilla/gecko/util/EventCallback;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;->f$5:Lorg/mozilla/geckoview/GeckoSession;

    move-object v6, p1

    check-cast v6, Lorg/mozilla/geckoview/WebExtension;

    invoke-static/range {v0 .. v6}, Lorg/mozilla/geckoview/WebExtensionController;->$r8$lambda$fm8EIN3-EqGchhsa7KOyfT_XH7Y(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method
