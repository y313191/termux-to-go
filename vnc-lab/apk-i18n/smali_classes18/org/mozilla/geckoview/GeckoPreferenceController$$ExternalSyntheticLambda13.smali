.class public final synthetic Lorg/mozilla/geckoview/GeckoPreferenceController$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->lambda$getGeckoPref$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoPreferenceController$GeckoPreference;

    move-result-object p1

    return-object p1
.end method
