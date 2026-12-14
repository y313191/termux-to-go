.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;->f$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->onCompositorReady()V

    return-void
.end method
