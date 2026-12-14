.class public interface abstract Lorg/mozilla/gecko/util/EventCallback;
.super Ljava/lang/Object;
.source "EventCallback.java"


# annotations
.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    calledFrom = "gecko"
.end annotation


# direct methods
.method public static synthetic $r8$lambda$Na5hjq49g5cfvr-xkUuKZOffxOE(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->lambda$resolveTo$0(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$resolveTo$0(Ljava/lang/Throwable;)V
    .locals 1

    .line 51
    instance-of v0, p1, Ljava/lang/Exception;

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 55
    return-void

    .line 52
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/GeckoResult$UncaughtException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "TT;>;)V"
        }
    .end annotation

    .line 43
    if-nez p1, :cond_0

    .line 44
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 45
    return-void

    .line 47
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/util/EventCallback$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/EventCallback$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance v1, Lorg/mozilla/gecko/util/EventCallback$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/util/EventCallback$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 56
    return-void
.end method

.method public abstract sendError(Ljava/lang/Object;)V
.end method

.method public abstract sendSuccess(Ljava/lang/Object;)V
.end method
