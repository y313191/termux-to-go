.class public final enum Lcom/termux/terminal/ITermImage$ImageState;
.super Ljava/lang/Enum;
.source "ITermImage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/terminal/ITermImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImageState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/termux/terminal/ITermImage$ImageState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/termux/terminal/ITermImage$ImageState;

.field public static final enum ARGUMENTS_READ:Lcom/termux/terminal/ITermImage$ImageState;

.field public static final enum FAILED:Lcom/termux/terminal/ITermImage$ImageState;

.field public static final enum IMAGE_DECODED:Lcom/termux/terminal/ITermImage$ImageState;

.field public static final enum IMAGE_READ:Lcom/termux/terminal/ITermImage$ImageState;

.field public static final enum IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;

.field public static final enum INIT:Lcom/termux/terminal/ITermImage$ImageState;


# instance fields
.field private final name:Ljava/lang/String;

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/termux/terminal/ITermImage$ImageState;
    .locals 3

    .line 19
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/termux/terminal/ITermImage$ImageState;

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->INIT:Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->ARGUMENTS_READ:Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READ:Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_DECODED:Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/terminal/ITermImage$ImageState;->FAILED:Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 21
    new-instance v0, Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v1, 0x0

    const-string v2, "init"

    const-string v3, "INIT"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/termux/terminal/ITermImage$ImageState;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/termux/terminal/ITermImage$ImageState;->INIT:Lcom/termux/terminal/ITermImage$ImageState;

    .line 22
    new-instance v0, Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v1, 0x1

    const-string v2, "arguments_read"

    const-string v3, "ARGUMENTS_READ"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/termux/terminal/ITermImage$ImageState;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/termux/terminal/ITermImage$ImageState;->ARGUMENTS_READ:Lcom/termux/terminal/ITermImage$ImageState;

    .line 23
    new-instance v0, Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v1, 0x2

    const-string v2, "image_reading"

    const-string v3, "IMAGE_READING"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/termux/terminal/ITermImage$ImageState;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READING:Lcom/termux/terminal/ITermImage$ImageState;

    .line 24
    new-instance v0, Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v1, 0x3

    const-string v2, "image_read"

    const-string v3, "IMAGE_READ"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/termux/terminal/ITermImage$ImageState;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_READ:Lcom/termux/terminal/ITermImage$ImageState;

    .line 25
    new-instance v0, Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v1, 0x4

    const-string v2, "image_decoded"

    const-string v3, "IMAGE_DECODED"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/termux/terminal/ITermImage$ImageState;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/termux/terminal/ITermImage$ImageState;->IMAGE_DECODED:Lcom/termux/terminal/ITermImage$ImageState;

    .line 26
    new-instance v0, Lcom/termux/terminal/ITermImage$ImageState;

    const/4 v1, 0x5

    const-string v2, "Failed"

    const-string v3, "FAILED"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/termux/terminal/ITermImage$ImageState;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/termux/terminal/ITermImage$ImageState;->FAILED:Lcom/termux/terminal/ITermImage$ImageState;

    .line 19
    invoke-static {}, Lcom/termux/terminal/ITermImage$ImageState;->$values()[Lcom/termux/terminal/ITermImage$ImageState;

    move-result-object v0

    sput-object v0, Lcom/termux/terminal/ITermImage$ImageState;->$VALUES:[Lcom/termux/terminal/ITermImage$ImageState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "value"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 32
    iput-object p3, p0, Lcom/termux/terminal/ITermImage$ImageState;->name:Ljava/lang/String;

    .line 33
    iput p4, p0, Lcom/termux/terminal/ITermImage$ImageState;->value:I

    .line 34
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/termux/terminal/ITermImage$ImageState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 19
    const-class v0, Lcom/termux/terminal/ITermImage$ImageState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/termux/terminal/ITermImage$ImageState;

    return-object v0
.end method

.method public static values()[Lcom/termux/terminal/ITermImage$ImageState;
    .locals 1

    .line 19
    sget-object v0, Lcom/termux/terminal/ITermImage$ImageState;->$VALUES:[Lcom/termux/terminal/ITermImage$ImageState;

    invoke-virtual {v0}, [Lcom/termux/terminal/ITermImage$ImageState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/termux/terminal/ITermImage$ImageState;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/termux/terminal/ITermImage$ImageState;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/termux/terminal/ITermImage$ImageState;->value:I

    return v0
.end method
