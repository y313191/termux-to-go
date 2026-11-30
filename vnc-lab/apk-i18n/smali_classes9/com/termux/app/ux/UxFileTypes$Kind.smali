.class public final enum Lcom/termux/app/ux/UxFileTypes$Kind;
.super Ljava/lang/Enum;
.source "UxFileTypes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxFileTypes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/termux/app/ux/UxFileTypes$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum ARCHIVE:Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum CODE:Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum FOLDER:Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum IMAGE:Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum MUSIC:Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum OTHER:Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum TEXT:Lcom/termux/app/ux/UxFileTypes$Kind;

.field public static final enum VIDEO:Lcom/termux/app/ux/UxFileTypes$Kind;


# direct methods
.method private static synthetic $values()[Lcom/termux/app/ux/UxFileTypes$Kind;
    .locals 3

    .line 8
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/termux/app/ux/UxFileTypes$Kind;

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->FOLDER:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->ARCHIVE:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->IMAGE:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->CODE:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->MUSIC:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->VIDEO:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->TEXT:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxFileTypes$Kind;->OTHER:Lcom/termux/app/ux/UxFileTypes$Kind;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 8
    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "FOLDER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->FOLDER:Lcom/termux/app/ux/UxFileTypes$Kind;

    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "ARCHIVE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->ARCHIVE:Lcom/termux/app/ux/UxFileTypes$Kind;

    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "IMAGE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->IMAGE:Lcom/termux/app/ux/UxFileTypes$Kind;

    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "CODE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->CODE:Lcom/termux/app/ux/UxFileTypes$Kind;

    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "MUSIC"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->MUSIC:Lcom/termux/app/ux/UxFileTypes$Kind;

    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "VIDEO"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->VIDEO:Lcom/termux/app/ux/UxFileTypes$Kind;

    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "TEXT"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->TEXT:Lcom/termux/app/ux/UxFileTypes$Kind;

    new-instance v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    const-string v1, "OTHER"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxFileTypes$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->OTHER:Lcom/termux/app/ux/UxFileTypes$Kind;

    invoke-static {}, Lcom/termux/app/ux/UxFileTypes$Kind;->$values()[Lcom/termux/app/ux/UxFileTypes$Kind;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->$VALUES:[Lcom/termux/app/ux/UxFileTypes$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/termux/app/ux/UxFileTypes$Kind;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 8
    const-class v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v0
.end method

.method public static values()[Lcom/termux/app/ux/UxFileTypes$Kind;
    .locals 1

    .line 8
    sget-object v0, Lcom/termux/app/ux/UxFileTypes$Kind;->$VALUES:[Lcom/termux/app/ux/UxFileTypes$Kind;

    invoke-virtual {v0}, [Lcom/termux/app/ux/UxFileTypes$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/termux/app/ux/UxFileTypes$Kind;

    return-object v0
.end method
