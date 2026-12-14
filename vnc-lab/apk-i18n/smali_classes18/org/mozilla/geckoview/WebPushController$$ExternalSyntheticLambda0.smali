.class public final synthetic Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda0;->f$1:[B

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebPushController$$ExternalSyntheticLambda0;->f$1:[B

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/WebPushController;->lambda$onPushEvent$0(Ljava/lang/String;[BLjava/lang/Void;)V

    return-void
.end method
