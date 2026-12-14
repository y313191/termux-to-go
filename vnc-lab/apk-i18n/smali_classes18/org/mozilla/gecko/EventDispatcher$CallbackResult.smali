.class Lorg/mozilla/gecko/EventDispatcher$CallbackResult;
.super Lorg/mozilla/geckoview/GeckoResult;
.source "EventDispatcher.java"

# interfaces
.implements Lorg/mozilla/gecko/util/EventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/EventDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CallbackResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/geckoview/GeckoResult<",
        "TT;>;",
        "Lorg/mozilla/gecko/util/EventCallback;"
    }
.end annotation


# instance fields
.field private final mType:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 222
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 223
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;->mType:Ljava/lang/String;

    .line 224
    return-void
.end method


# virtual methods
.method public sendError(Ljava/lang/Object;)V
    .locals 2

    .line 234
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;->mType:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher$QueryException;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 235
    return-void
.end method

.method public sendSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 229
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;->complete(Ljava/lang/Object;)V

    .line 230
    return-void
.end method
