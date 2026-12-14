.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

.field public final synthetic f$2:Lorg/mozilla/geckoview/GeckoSession$Loader;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$1:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$2:Lorg/mozilla/geckoview/GeckoSession$Loader;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$1:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;->f$2:Lorg/mozilla/geckoview/GeckoSession$Loader;

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->$r8$lambda$ovDrOFuH1HDVZEqb0sWa7zKTkM4(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    return-void
.end method
