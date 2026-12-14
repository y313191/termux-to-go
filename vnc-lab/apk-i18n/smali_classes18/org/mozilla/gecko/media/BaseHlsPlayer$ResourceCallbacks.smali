.class public interface abstract Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;
.super Ljava/lang/Object;
.source "BaseHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/BaseHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ResourceCallbacks"
.end annotation


# virtual methods
.method public abstract onDataArrived()V
.end method

.method public abstract onError(I)V
.end method

.method public abstract onOpenChannel(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation
.end method
