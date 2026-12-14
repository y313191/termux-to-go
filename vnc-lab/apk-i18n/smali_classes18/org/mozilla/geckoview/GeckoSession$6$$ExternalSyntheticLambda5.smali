.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnExceptionListener;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/util/EventCallback;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/gecko/util/EventCallback;

    return-void
.end method


# virtual methods
.method public final onException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$6$$ExternalSyntheticLambda5;->f$0:Lorg/mozilla/gecko/util/EventCallback;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$6;->lambda$handleMessage$5(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
