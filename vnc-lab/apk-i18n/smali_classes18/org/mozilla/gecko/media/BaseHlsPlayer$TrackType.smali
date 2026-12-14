.class public final enum Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;
.super Ljava/lang/Enum;
.source "BaseHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/BaseHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TrackType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

.field public static final enum AUDIO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

.field public static final enum TEXT:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

.field public static final enum UNDEFINED:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

.field public static final enum VIDEO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;
    .locals 4

    .line 14
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->UNDEFINED:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    sget-object v1, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->AUDIO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    sget-object v2, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->VIDEO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    sget-object v3, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->TEXT:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    filled-new-array {v0, v1, v2, v3}, [Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 15
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    const-string v1, "UNDEFINED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->UNDEFINED:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    .line 16
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    const-string v1, "AUDIO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->AUDIO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    .line 17
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    const-string v1, "VIDEO"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->VIDEO:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    .line 18
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    const-string v1, "TEXT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->TEXT:Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    .line 14
    invoke-static {}, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->$values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->$VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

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

    .line 14
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 14
    const-class v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;
    .locals 1

    .line 14
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->$VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/media/BaseHlsPlayer$TrackType;

    return-object v0
.end method
