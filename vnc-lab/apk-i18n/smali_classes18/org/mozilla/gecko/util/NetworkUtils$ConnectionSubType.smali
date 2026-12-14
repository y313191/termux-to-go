.class public final enum Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
.super Ljava/lang/Enum;
.source "NetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/NetworkUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConnectionSubType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field public static final enum CELL_2G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field public static final enum CELL_3G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field public static final enum CELL_4G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field public static final enum ETHERNET:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field public static final enum UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field public static final enum WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

.field public static final enum WIMAX:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;


# instance fields
.field public final value:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
    .locals 7

    .line 16
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_2G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    sget-object v1, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_3G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    sget-object v2, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_4G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    sget-object v3, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->ETHERNET:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    sget-object v4, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    sget-object v5, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIMAX:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    sget-object v6, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    filled-new-array/range {v0 .. v6}, [Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 17
    new-instance v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    const/4 v1, 0x0

    const-string v2, "2g"

    const-string v3, "CELL_2G"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_2G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 18
    new-instance v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    const/4 v1, 0x1

    const-string v2, "3g"

    const-string v3, "CELL_3G"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_3G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 19
    new-instance v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    const/4 v1, 0x2

    const-string v2, "4g"

    const-string v3, "CELL_4G"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->CELL_4G:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 20
    new-instance v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    const/4 v1, 0x3

    const-string v2, "ethernet"

    const-string v3, "ETHERNET"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->ETHERNET:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 21
    new-instance v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    const/4 v1, 0x4

    const-string v2, "wifi"

    const-string v3, "WIFI"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIFI:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 22
    new-instance v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    const/4 v1, 0x5

    const-string v2, "wimax"

    const-string v3, "WIMAX"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->WIMAX:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 23
    new-instance v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    const/4 v1, 0x6

    const-string v2, "unknown"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->UNKNOWN:Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    .line 16
    invoke-static {}, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->$values()[Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->$VALUES:[Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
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
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 28
    iput-object p3, p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->value:Ljava/lang/String;

    .line 29
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 16
    const-class v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;
    .locals 1

    .line 16
    sget-object v0, Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->$VALUES:[Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/util/NetworkUtils$ConnectionSubType;

    return-object v0
.end method
