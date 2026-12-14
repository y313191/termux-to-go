.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

.field public final synthetic f$3:Lorg/mozilla/geckoview/GeckoSession$Loader;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iput-boolean p2, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$1:Z

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$2:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$3:Lorg/mozilla/geckoview/GeckoSession$Loader;

    iput p5, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$4:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$1:Z

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$2:Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$3:Lorg/mozilla/geckoview/GeckoSession$Loader;

    iget v4, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;->f$4:I

    move-object v5, p1

    check-cast v5, Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession;->$r8$lambda$O0I1DBZT77Gsb_S0SjyCy4r6xHs(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V

    return-void
.end method
