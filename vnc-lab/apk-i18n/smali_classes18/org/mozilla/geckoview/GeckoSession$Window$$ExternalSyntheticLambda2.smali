.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Double;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Double;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Double;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$Window$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Double;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->lambda$onLoadRequest$0(Ljava/lang/Double;)V

    return-void
.end method
