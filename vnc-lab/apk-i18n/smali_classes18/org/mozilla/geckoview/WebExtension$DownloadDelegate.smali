.class public interface abstract Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DownloadDelegate"
.end annotation


# virtual methods
.method public onDownload(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadRequest;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Lorg/mozilla/geckoview/WebExtension$DownloadRequest;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension$DownloadInitData;",
            ">;"
        }
    .end annotation

    .line 2553
    const/4 p1, 0x0

    return-object p1
.end method
