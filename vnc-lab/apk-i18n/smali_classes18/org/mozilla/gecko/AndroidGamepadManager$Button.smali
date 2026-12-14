.class final enum Lorg/mozilla/gecko/AndroidGamepadManager$Button;
.super Ljava/lang/Enum;
.source "AndroidGamepadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/AndroidGamepadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Button"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/AndroidGamepadManager$Button;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum A:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum B:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum DPAD_DOWN:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum DPAD_LEFT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum DPAD_RIGHT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum DPAD_UP:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum L1:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum L2:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum R1:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum R2:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum SELECT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum START:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum THUMBL:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum THUMBR:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum X:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

.field public static final enum Y:Lorg/mozilla/gecko/AndroidGamepadManager$Button;


# instance fields
.field public final button:I


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/AndroidGamepadManager$Button;
    .locals 16

    .line 70
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->A:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v1, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->B:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v2, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->X:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v3, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->Y:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v4, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->L1:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v5, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->R1:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v6, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->L2:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v7, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->R2:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v8, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->SELECT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v9, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->START:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v10, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->THUMBL:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v11, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->THUMBR:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v12, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_UP:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v13, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_DOWN:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v14, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_LEFT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    sget-object v15, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_RIGHT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    filled-new-array/range {v0 .. v15}, [Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 71
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x0

    const/16 v2, 0x60

    const-string v3, "A"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->A:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 72
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x1

    const/16 v2, 0x61

    const-string v3, "B"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->B:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 73
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x2

    const/16 v2, 0x63

    const-string v3, "X"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->X:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 74
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x3

    const/16 v2, 0x64

    const-string v3, "Y"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->Y:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 75
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x4

    const/16 v2, 0x66

    const-string v3, "L1"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->L1:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 76
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x5

    const/16 v2, 0x67

    const-string v3, "R1"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->R1:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 77
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x6

    const/16 v2, 0x68

    const-string v3, "L2"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->L2:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 78
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/4 v1, 0x7

    const/16 v2, 0x69

    const-string v3, "R2"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->R2:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 79
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0x8

    const/16 v2, 0x6d

    const-string v3, "SELECT"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->SELECT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 80
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0x9

    const/16 v2, 0x6c

    const-string v3, "START"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->START:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 81
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0xa

    const/16 v2, 0x6a

    const-string v3, "THUMBL"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->THUMBL:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 82
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0xb

    const/16 v2, 0x6b

    const-string v3, "THUMBR"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->THUMBR:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 83
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0xc

    const/16 v2, 0x13

    const-string v3, "DPAD_UP"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_UP:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 84
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0xd

    const/16 v2, 0x14

    const-string v3, "DPAD_DOWN"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_DOWN:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 85
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0xe

    const/16 v2, 0x15

    const-string v3, "DPAD_LEFT"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_LEFT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 86
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    const/16 v1, 0xf

    const/16 v2, 0x16

    const-string v3, "DPAD_RIGHT"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->DPAD_RIGHT:Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    .line 70
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->$values()[Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->$VALUES:[Lorg/mozilla/gecko/AndroidGamepadManager$Button;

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

    .line 90
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 91
    iput p3, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->button:I

    .line 92
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/AndroidGamepadManager$Button;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 70
    const-class v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/AndroidGamepadManager$Button;
    .locals 1

    .line 70
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Button;->$VALUES:[Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/AndroidGamepadManager$Button;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/AndroidGamepadManager$Button;

    return-object v0
.end method
