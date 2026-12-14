.class final enum Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;
.super Ljava/lang/Enum;
.source "PictureInPictureController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "KeepActiveState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

.field public static final enum KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

.field public static final enum KEEPING_ACTIVE_WITH_DEACTIVATION_DEFERRED:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

.field public static final enum NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;
    .locals 3

    .line 35
    sget-object v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    sget-object v1, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    sget-object v2, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE_WITH_DEACTIVATION_DEFERRED:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    filled-new-array {v0, v1, v2}, [Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 36
    new-instance v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    const-string v1, "NOT_KEEPING_ACTIVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->NOT_KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    .line 37
    new-instance v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    const-string v1, "KEEPING_ACTIVE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    .line 38
    new-instance v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    const-string v1, "KEEPING_ACTIVE_WITH_DEACTIVATION_DEFERRED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->KEEPING_ACTIVE_WITH_DEACTIVATION_DEFERRED:Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    .line 35
    invoke-static {}, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->$values()[Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->$VALUES:[Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 35
    const-class v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;
    .locals 1

    .line 35
    sget-object v0, Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->$VALUES:[Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    invoke-virtual {v0}, [Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/geckoview/PictureInPictureController$SessionPictureInPicture$KeepActiveState;

    return-object v0
.end method
