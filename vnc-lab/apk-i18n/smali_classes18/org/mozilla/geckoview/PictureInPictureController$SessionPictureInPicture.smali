.class public Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;
.super Ljava/lang/Object;
.source "PictureInPictureController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PictureInPictureController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionPictureInPicture"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;,
        Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;,
        Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Delegate;
    }
.end annotation


# static fields
.field private static final CLOSE_EVENT:Ljava/lang/String; = "GeckoView:PictureInPicture:Close"

.field private static final EXIT_EVENT:Ljava/lang/String; = "GeckoView:PictureInPicture:Exit"

.field private static final LAUNCH_EVENT:Ljava/lang/String; = "GeckoView:PictureInPicture:Launch"

.field private static final REQUEST_EVENT:Ljava/lang/String; = "GeckoView:PictureInPicture:Request"


# instance fields
.field private final mHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

.field private mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    sget-object v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    iput-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    .line 45
    iput-object p1, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 46
    new-instance v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    .line 47
    return-void
.end method


# virtual methods
.method public exit()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 76
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 77
    iget-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:PictureInPicture:Exit"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method getHandler()Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;
    .locals 1

    .line 51
    iget-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mHandler:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$Handler;

    return-object v0
.end method

.method keepsActive()Z
    .locals 2

    .line 107
    iget-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    sget-object v1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public request()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 63
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 64
    iget-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:PictureInPicture:Request"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method setDeactivationDeferred(Z)V
    .locals 2

    .line 111
    iget-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    sget-object v1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    if-eq v0, v1, :cond_1

    .line 112
    nop

    .line 113
    if-eqz p1, :cond_0

    .line 114
    sget-object p1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE_WITH_DEACTIVATION_DEFERRED:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    goto :goto_0

    .line 115
    :cond_0
    sget-object p1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    .line 117
    :cond_1
    return-void
.end method

.method public setKeepActive(Z)Z
    .locals 2

    .line 95
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 96
    iget-object v0, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    sget-object v1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE_WITH_DEACTIVATION_DEFERRED:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 98
    :goto_0
    if-nez p1, :cond_1

    .line 99
    sget-object p1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    iput-object p1, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    goto :goto_1

    .line 100
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    sget-object v1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    if-ne p1, v1, :cond_2

    .line 101
    sget-object p1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    iput-object p1, p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;->mKeepActiveState:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    .line 103
    :cond_2
    :goto_1
    return v0
.end method
