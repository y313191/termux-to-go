.class Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "PictureInPictureController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Handler"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;",
        ">;"
    }
.end annotation


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 152
    const-string v0, "GeckoView:PictureInPicture:Launch"

    const-string v1, "GeckoView:PictureInPicture:Close"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoViewPictureInPicture"

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    .line 153
    iput-object p1, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 154
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 147
    check-cast p1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;->handleMessage(Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 162
    const-string p4, "GeckoView:PictureInPicture:Launch"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 163
    iget-object p2, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const-string p4, "placementToken"

    const-string v0, ""

    invoke-virtual {p3, p4, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;->onEnterPictureInPicture(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    goto :goto_0

    .line 164
    :cond_0
    const-string p3, "GeckoView:PictureInPicture:Close"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 165
    iget-object p2, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;->onExitPictureInPicture(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 167
    :cond_1
    :goto_0
    return-void
.end method
