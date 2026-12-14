.class public final synthetic Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/WebExtensionController;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/WebExtensionController;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/WebExtensionController;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController;->$r8$lambda$PZYPWhZppMM_q89u9MFk7AiZQGw(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
