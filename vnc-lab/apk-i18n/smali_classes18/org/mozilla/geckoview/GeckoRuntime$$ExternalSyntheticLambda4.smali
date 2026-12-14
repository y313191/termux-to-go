.class public final synthetic Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoRuntime;

.field public final synthetic f$1:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iput p3, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;->f$0:Lorg/mozilla/geckoview/GeckoRuntime;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;->f$1:Lorg/mozilla/geckoview/GeckoResult;

    iget v2, p0, Lorg/mozilla/geckoview/GeckoRuntime$$ExternalSyntheticLambda4;->f$2:I

    invoke-static {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoRuntime;->$r8$lambda$PbRbkMKD89Rx4t7M-dYuCrqrsb0(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoResult;I)V

    return-void
.end method
