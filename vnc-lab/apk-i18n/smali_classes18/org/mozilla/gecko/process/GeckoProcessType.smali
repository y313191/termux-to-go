.class public final enum Lorg/mozilla/gecko/process/GeckoProcessType;
.super Ljava/lang/Enum;
.source "GeckoProcessType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/process/GeckoProcessType;",
        ">;"
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum FORKSERVER:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum GMPLUGIN:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum IPDLUNITTEST:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum OBSOLETE1:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum OBSOLETE2:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum OBSOLETE3:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum RDD:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum UTILITY:Lorg/mozilla/gecko/process/GeckoProcessType;

.field public static final enum VR:Lorg/mozilla/gecko/process/GeckoProcessType;


# instance fields
.field private final mGeckoName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 14

    .line 10
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE1:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v2, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v3, Lorg/mozilla/gecko/process/GeckoProcessType;->IPDLUNITTEST:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v4, Lorg/mozilla/gecko/process/GeckoProcessType;->GMPLUGIN:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v5, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v6, Lorg/mozilla/gecko/process/GeckoProcessType;->VR:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v7, Lorg/mozilla/gecko/process/GeckoProcessType;->RDD:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v8, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE3:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v9, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE2:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v10, Lorg/mozilla/gecko/process/GeckoProcessType;->FORKSERVER:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v11, Lorg/mozilla/gecko/process/GeckoProcessType;->UTILITY:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v12, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    sget-object v13, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    filled-new-array/range {v0 .. v13}, [Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 13
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x0

    const-string v2, "default"

    const-string v3, "PARENT"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->PARENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 14
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x1

    const-string v2, "plugin"

    const-string v3, "OBSOLETE1"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE1:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 15
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x2

    const-string v2, "tab"

    const-string v3, "CONTENT"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 16
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x3

    const-string v2, "ipdlunittest"

    const-string v3, "IPDLUNITTEST"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->IPDLUNITTEST:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 17
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x4

    const-string v2, "gmplugin"

    const-string v3, "GMPLUGIN"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GMPLUGIN:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 18
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x5

    const-string v2, "gpu"

    const-string v3, "GPU"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->GPU:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 19
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x6

    const-string v2, "vr"

    const-string v3, "VR"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->VR:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 20
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/4 v1, 0x7

    const-string v2, "rdd"

    const-string v3, "RDD"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->RDD:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 21
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/16 v1, 0x8

    const-string v2, "socket"

    const-string v3, "OBSOLETE3"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE3:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 22
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/16 v1, 0x9

    const-string v2, "sandboxbroker"

    const-string v3, "OBSOLETE2"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->OBSOLETE2:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 23
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/16 v1, 0xa

    const-string v2, "forkserver"

    const-string v3, "FORKSERVER"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->FORKSERVER:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 24
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/16 v1, 0xb

    const-string v2, "utility"

    const-string v3, "UTILITY"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->UTILITY:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 25
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/16 v1, 0xc

    const-string v2, "isolatedTab"

    const-string v3, "CONTENT_ISOLATED"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 26
    new-instance v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    const/16 v1, 0xd

    const-string v2, "zygoteTab"

    const-string v3, "CONTENT_ISOLATED_WITH_ZYGOTE"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/process/GeckoProcessType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    .line 10
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessType;->$values()[Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->$VALUES:[Lorg/mozilla/gecko/process/GeckoProcessType;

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

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 31
    iput-object p3, p0, Lorg/mozilla/gecko/process/GeckoProcessType;->mGeckoName:Ljava/lang/String;

    .line 32
    return-void
.end method

.method static determineContentProcessType()Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 3

    .line 53
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessManager;->getInstance()Lorg/mozilla/gecko/process/GeckoProcessManager;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isAppZygoteEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_0

    .line 55
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED_WITH_ZYGOTE:Lorg/mozilla/gecko/process/GeckoProcessType;

    return-object v0

    .line 56
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/gecko/process/GeckoProcessManager;->isIsolatedProcessEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 57
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT_ISOLATED:Lorg/mozilla/gecko/process/GeckoProcessType;

    return-object v0

    .line 59
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    return-object v0
.end method

.method private static fromInt(I)Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 41
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoProcessType;->values()[Lorg/mozilla/gecko/process/GeckoProcessType;

    move-result-object v0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 10
    const-class v0, Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/process/GeckoProcessType;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/process/GeckoProcessType;
    .locals 1

    .line 10
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->$VALUES:[Lorg/mozilla/gecko/process/GeckoProcessType;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/process/GeckoProcessType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/process/GeckoProcessType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lorg/mozilla/gecko/process/GeckoProcessType;->mGeckoName:Ljava/lang/String;

    return-object v0
.end method
