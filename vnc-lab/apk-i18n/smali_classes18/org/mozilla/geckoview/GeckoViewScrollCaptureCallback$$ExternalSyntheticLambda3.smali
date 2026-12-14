.class public final synthetic Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda3;->f$0:Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Runnable;

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;->$r8$lambda$gdf8_nhvFTYJDdkwWdjSWPpxJzc(Lorg/mozilla/geckoview/GeckoViewScrollCaptureCallback;Ljava/lang/Runnable;Lorg/mozilla/geckoview/GeckoSession$Window$ContentMetrics;)V

    return-void
.end method
