.class public final synthetic Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 0
    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {p1}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;->lambda$getPageMetadata$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
