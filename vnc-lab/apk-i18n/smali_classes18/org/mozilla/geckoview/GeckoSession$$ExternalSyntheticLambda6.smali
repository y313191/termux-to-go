.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

.field public final synthetic f$2:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

.field public final synthetic f$3:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$1:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$2:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$3:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$1:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$2:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;->f$3:Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->$r8$lambda$p5yHWgQoe54H_Ttu4aMJOR0g9b4(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method
