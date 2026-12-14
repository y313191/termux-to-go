.class public final synthetic Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/util/EventCallback;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/gecko/util/EventCallback;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushController$EventListener$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/gecko/util/EventCallback;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebPushController$EventListener;->lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V

    return-void
.end method
