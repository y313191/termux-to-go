.class public final synthetic Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->$r8$lambda$STCiGn6ZeYEja2T9fBBBOXuTIUU(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method
