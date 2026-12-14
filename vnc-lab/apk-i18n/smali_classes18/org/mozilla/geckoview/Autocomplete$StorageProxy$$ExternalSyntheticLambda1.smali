.class public final synthetic Lorg/mozilla/geckoview/Autocomplete$StorageProxy$$ExternalSyntheticLambda1;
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
    check-cast p1, [Lorg/mozilla/geckoview/Autocomplete$CreditCard;

    invoke-static {p1}, Lorg/mozilla/geckoview/Autocomplete$StorageProxy;->lambda$handleMessage$1([Lorg/mozilla/geckoview/Autocomplete$CreditCard;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    return-object p1
.end method
