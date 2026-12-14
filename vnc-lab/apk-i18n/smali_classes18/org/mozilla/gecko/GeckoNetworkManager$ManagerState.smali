.class public final enum Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
.super Ljava/lang/Enum;
.source "GeckoNetworkManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoNetworkManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ManagerState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

.field public static final enum OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

.field public static final enum OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

.field public static final enum OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

.field public static final enum OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    .locals 4

    .line 67
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    sget-object v1, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    sget-object v2, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    sget-object v3, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    filled-new-array {v0, v1, v2, v3}, [Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 68
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    const-string v1, "OffNoListeners"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    .line 69
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    const-string v1, "OffWithListeners"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OffWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    .line 70
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    const-string v1, "OnNoListeners"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnNoListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    .line 71
    new-instance v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    const-string v1, "OnWithListeners"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->OnWithListeners:Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    .line 67
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->$values()[Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->$VALUES:[Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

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

    .line 67
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 67
    const-class v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;
    .locals 1

    .line 67
    sget-object v0, Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->$VALUES:[Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/GeckoNetworkManager$ManagerState;

    return-object v0
.end method
