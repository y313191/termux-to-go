.class public final synthetic Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->lambda$map$0(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
