.class public final synthetic Lorg/mozilla/geckoview/IPProtectionController$EventListener$$ExternalSyntheticLambda5;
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
    check-cast p1, Ljava/lang/Void;

    invoke-static {p1}, Lorg/mozilla/geckoview/IPProtectionController$EventListener;->lambda$handleMessage$5(Ljava/lang/Void;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
