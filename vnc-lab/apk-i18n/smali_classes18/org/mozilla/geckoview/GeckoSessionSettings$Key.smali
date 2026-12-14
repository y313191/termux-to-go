.class public Lorg/mozilla/geckoview/GeckoSessionSettings$Key;
.super Ljava/lang/Object;
.source "GeckoSessionSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSessionSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Key"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final initOnly:Z

.field final name:Ljava/lang/String;

.field final values:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 284
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;-><init>(Ljava/lang/String;ZLjava/util/Collection;)V

    .line 285
    return-void
.end method

.method constructor <init>(Ljava/lang/String;ZLjava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Collection<",
            "TT;>;)V"
        }
    .end annotation

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 288
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->name:Ljava/lang/String;

    .line 289
    iput-boolean p2, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->initOnly:Z

    .line 290
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSessionSettings$Key;->values:Ljava/util/Collection;

    .line 291
    return-void
.end method
