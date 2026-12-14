.class public final synthetic Lorg/mozilla/geckoview/GeckoSession$7$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$Consumer;


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoSession$7;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession$7;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$7$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoSession$7;

    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession$7$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$7$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/GeckoSession$7;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession$7$$ExternalSyntheticLambda0;->f$1:I

    check-cast p1, Lorg/mozilla/geckoview/SlowScriptResponse;

    invoke-static {v0, v1, p1}, Lorg/mozilla/geckoview/GeckoSession$7;->$r8$lambda$Mknj-wmxrrP7IqVKYsPu13DAmPY(Lorg/mozilla/geckoview/GeckoSession$7;ILorg/mozilla/geckoview/SlowScriptResponse;)V

    return-void
.end method
