.class final enum Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;
.super Ljava/lang/Enum;
.source "GeckoServiceChildProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/process/GeckoServiceChildProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "ProcessState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

.field public static final enum BOUND:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

.field public static final enum CREATED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

.field public static final enum DESTROYED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

.field public static final enum NEW:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

.field public static final enum STARTED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;
    .locals 5

    .line 33
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->NEW:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sget-object v1, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->CREATED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sget-object v2, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->BOUND:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sget-object v3, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->STARTED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    sget-object v4, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->DESTROYED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 34
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    const-string v1, "NEW"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->NEW:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 35
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    const-string v1, "CREATED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->CREATED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 36
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    const-string v1, "BOUND"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->BOUND:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 37
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    const-string v1, "STARTED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->STARTED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 38
    new-instance v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    const-string v1, "DESTROYED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->DESTROYED:Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    .line 33
    invoke-static {}, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->$values()[Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->$VALUES:[Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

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

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 33
    const-class v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;
    .locals 1

    .line 33
    sget-object v0, Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->$VALUES:[Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/process/GeckoServiceChildProcess$ProcessState;

    return-object v0
.end method
