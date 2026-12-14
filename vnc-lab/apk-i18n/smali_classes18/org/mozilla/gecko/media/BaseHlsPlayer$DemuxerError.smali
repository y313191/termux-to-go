.class public final enum Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;
.super Ljava/lang/Enum;
.source "BaseHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/BaseHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DemuxerError"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

.field public static final enum BASE:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

.field public static final enum PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

.field public static final enum UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

.field public static final enum UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;


# instance fields
.field private mNumVal:I


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;
    .locals 4

    .line 38
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->BASE:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    sget-object v1, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    sget-object v2, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    sget-object v3, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    filled-new-array {v0, v1, v2, v3}, [Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 39
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    const/4 v1, 0x0

    const/16 v2, -0xc8

    const-string v3, "BASE"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->BASE:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    .line 40
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    const/4 v1, 0x1

    const/16 v2, -0xc9

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    .line 41
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    const/4 v1, 0x2

    const/16 v2, -0xca

    const-string v3, "PLAYER"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    .line 42
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    const/4 v1, 0x3

    const/16 v2, -0xcb

    const-string v3, "UNSUPPORTED"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    .line 38
    invoke-static {}, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->$values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->$VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput p3, p0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->mNumVal:I

    .line 48
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 38
    const-class v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;
    .locals 1

    .line 38
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->$VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;

    return-object v0
.end method


# virtual methods
.method public code()I
    .locals 1

    .line 51
    iget v0, p0, Lorg/mozilla/gecko/media/BaseHlsPlayer$DemuxerError;->mNumVal:I

    return v0
.end method
