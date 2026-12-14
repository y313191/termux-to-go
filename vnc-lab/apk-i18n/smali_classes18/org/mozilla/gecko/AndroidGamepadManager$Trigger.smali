.class final enum Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;
.super Ljava/lang/Enum;
.source "AndroidGamepadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/AndroidGamepadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Trigger"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

.field public static final enum Left:Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

.field public static final enum Right:Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;


# instance fields
.field public final button:I


# direct methods
.method private static synthetic $values()[Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;
    .locals 2

    .line 40
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->Left:Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    sget-object v1, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->Right:Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    filled-new-array {v0, v1}, [Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 41
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    const/4 v1, 0x0

    const/4 v2, 0x6

    const-string v3, "Left"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->Left:Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    .line 42
    new-instance v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    const/4 v1, 0x1

    const/4 v2, 0x7

    const-string v3, "Right"

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->Right:Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    .line 40
    invoke-static {}, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->$values()[Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->$VALUES:[Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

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
    iput p3, p0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->button:I

    .line 48
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 40
    const-class v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    return-object p0
.end method

.method public static values()[Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;
    .locals 1

    .line 40
    sget-object v0, Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->$VALUES:[Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    invoke-virtual {v0}, [Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/mozilla/gecko/AndroidGamepadManager$Trigger;

    return-object v0
.end method
