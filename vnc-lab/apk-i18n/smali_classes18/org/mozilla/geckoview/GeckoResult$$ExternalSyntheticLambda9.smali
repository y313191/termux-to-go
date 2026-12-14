.class public final synthetic Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda9;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoResult$$ExternalSyntheticLambda9;->f$0:Lorg/mozilla/geckoview/GeckoResult;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->$r8$lambda$mhoHpXuKv-UQ3VyvIJK7DRsN8_k(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
