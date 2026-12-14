.class public final enum Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;
.super Ljava/lang/Enum;
.source "BaseHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/BaseHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ResourceError"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

.field public static final enum BASE:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

.field public static final enum PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

.field public static final enum UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

.field public static final enum UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;


# instance fields
.field private mNumVal:I


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;
    .locals 4

    .line 21
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->BASE:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    sget-object v1, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    sget-object v2, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    sget-object v3, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    filled-new-array {v0, v1, v2, v3}, [Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 22
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    const/4 v1, 0x0

    const/16 v2, -0x64

    const-string v3, "BASE"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->BASE:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    .line 23
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    const/4 v1, 0x1

    const/16 v2, -0x65

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    .line 24
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    const/4 v1, 0x2

    const/16 v2, -0x66

    const-string v3, "PLAYER"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->PLAYER:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    .line 25
    new-instance v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    const/4 v1, 0x3

    const/16 v2, -0x67

    const-string v3, "UNSUPPORTED"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->UNSUPPORTED:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    .line 21
    invoke-static {}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->$values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->$VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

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

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 30
    iput p3, p0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->mNumVal:I

    .line 31
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 21
    const-class v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;
    .locals 1

    .line 21
    sget-object v0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->$VALUES:[Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    return-object v0
.end method


# virtual methods
.method public code()I
    .locals 1

    .line 34
    iget v0, p0, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->mNumVal:I

    return v0
.end method
