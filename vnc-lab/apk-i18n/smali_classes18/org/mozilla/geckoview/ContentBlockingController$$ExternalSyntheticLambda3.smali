.class public final synthetic Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/ContentBlockingController;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/ContentBlockingController;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/ContentBlockingController;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/ContentBlockingController;

    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/ContentBlockingController;->$r8$lambda$k8U_nqMjnNSdipGYvARFO5SG0fA(Lorg/mozilla/geckoview/ContentBlockingController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
