.class public final synthetic Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/mozilla/geckoview/GeckoSession;

.field public final synthetic f$3:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

    iput p2, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$1:I

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/GeckoSession;

    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$3:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$1:I

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$2:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda2;->f$3:Ljava/util/function/Consumer;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, v2, v3, p1}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->$r8$lambda$w9KxMcGiKxT1Djkdz4XC1T48Eac(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;ILorg/mozilla/geckoview/GeckoSession;Ljava/util/function/Consumer;Ljava/lang/Throwable;)V

    return-void
.end method
