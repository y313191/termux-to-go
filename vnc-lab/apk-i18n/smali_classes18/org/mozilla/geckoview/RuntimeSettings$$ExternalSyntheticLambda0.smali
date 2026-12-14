.class public final synthetic Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda0;->f$0:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$$ExternalSyntheticLambda0;->f$0:Ljava/util/ArrayList;

    check-cast p1, Lorg/mozilla/geckoview/RuntimeSettings$Pref;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/RuntimeSettings;->lambda$commitResetPrefs$0(Ljava/util/ArrayList;Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    return-void
.end method
