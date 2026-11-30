.class public final enum Lcom/termux/app/ux/UxPermissions$Bit;
.super Ljava/lang/Enum;
.source "UxPermissions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/termux/app/ux/UxPermissions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Bit"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/termux/app/ux/UxPermissions$Bit;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum GROUP_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum GROUP_READ:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum GROUP_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum OTHER_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum OTHER_READ:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum OTHER_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum OWNER_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum OWNER_READ:Lcom/termux/app/ux/UxPermissions$Bit;

.field public static final enum OWNER_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;


# instance fields
.field public final group:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final mask:I


# direct methods
.method private static synthetic $values()[Lcom/termux/app/ux/UxPermissions$Bit;
    .locals 3

    .line 21
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/termux/app/ux/UxPermissions$Bit;

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OWNER_READ:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OWNER_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OWNER_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->GROUP_READ:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->GROUP_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->GROUP_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OTHER_READ:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OTHER_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OTHER_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 12

    .line 22
    new-instance v0, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v3, Landroid/system/OsConstants;->S_IRUSR:I

    const-string v4, "\u6240\u6709\u8005"

    const-string v5, "\u8bfb"

    const-string v1, "OWNER_READ"

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/termux/app/ux/UxPermissions$Bit;->OWNER_READ:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 23
    new-instance v1, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v4, Landroid/system/OsConstants;->S_IWUSR:I

    const-string v5, "\u6240\u6709\u8005"

    const-string v6, "\u5199"

    const-string v2, "OWNER_WRITE"

    const/4 v3, 0x1

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OWNER_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 24
    new-instance v2, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v5, Landroid/system/OsConstants;->S_IXUSR:I

    const-string v6, "\u6240\u6709\u8005"

    const-string v7, "\u6267\u884c"

    const-string v3, "OWNER_EXEC"

    const/4 v4, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/termux/app/ux/UxPermissions$Bit;->OWNER_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 25
    new-instance v3, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v6, Landroid/system/OsConstants;->S_IRGRP:I

    const-string v7, "\u540c\u7ec4"

    const-string v8, "\u8bfb"

    const-string v4, "GROUP_READ"

    const/4 v5, 0x3

    invoke-direct/range {v3 .. v8}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcom/termux/app/ux/UxPermissions$Bit;->GROUP_READ:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 26
    new-instance v4, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v7, Landroid/system/OsConstants;->S_IWGRP:I

    const-string v8, "\u540c\u7ec4"

    const-string v9, "\u5199"

    const-string v5, "GROUP_WRITE"

    const/4 v6, 0x4

    invoke-direct/range {v4 .. v9}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lcom/termux/app/ux/UxPermissions$Bit;->GROUP_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 27
    new-instance v5, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v8, Landroid/system/OsConstants;->S_IXGRP:I

    const-string v9, "\u540c\u7ec4"

    const-string v10, "\u6267\u884c"

    const-string v6, "GROUP_EXEC"

    const/4 v7, 0x5

    invoke-direct/range {v5 .. v10}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lcom/termux/app/ux/UxPermissions$Bit;->GROUP_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 28
    new-instance v6, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v9, Landroid/system/OsConstants;->S_IROTH:I

    const-string v10, "\u5176\u4ed6"

    const-string v11, "\u8bfb"

    const-string v7, "OTHER_READ"

    const/4 v8, 0x6

    invoke-direct/range {v6 .. v11}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/termux/app/ux/UxPermissions$Bit;->OTHER_READ:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 29
    new-instance v0, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v3, Landroid/system/OsConstants;->S_IWOTH:I

    const-string v4, "\u5176\u4ed6"

    const-string v5, "\u5199"

    const-string v1, "OTHER_WRITE"

    const/4 v2, 0x7

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/termux/app/ux/UxPermissions$Bit;->OTHER_WRITE:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 30
    new-instance v1, Lcom/termux/app/ux/UxPermissions$Bit;

    sget v4, Landroid/system/OsConstants;->S_IXOTH:I

    const-string v5, "\u5176\u4ed6"

    const-string v6, "\u6267\u884c"

    const-string v2, "OTHER_EXEC"

    const/16 v3, 0x8

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxPermissions$Bit;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/termux/app/ux/UxPermissions$Bit;->OTHER_EXEC:Lcom/termux/app/ux/UxPermissions$Bit;

    .line 21
    invoke-static {}, Lcom/termux/app/ux/UxPermissions$Bit;->$values()[Lcom/termux/app/ux/UxPermissions$Bit;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxPermissions$Bit;->$VALUES:[Lcom/termux/app/ux/UxPermissions$Bit;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p3, "mask"    # I
    .param p4, "group"    # Ljava/lang/String;
    .param p5, "label"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 37
    iput p3, p0, Lcom/termux/app/ux/UxPermissions$Bit;->mask:I

    .line 38
    iput-object p4, p0, Lcom/termux/app/ux/UxPermissions$Bit;->group:Ljava/lang/String;

    .line 39
    iput-object p5, p0, Lcom/termux/app/ux/UxPermissions$Bit;->label:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/termux/app/ux/UxPermissions$Bit;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 21
    const-class v0, Lcom/termux/app/ux/UxPermissions$Bit;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/termux/app/ux/UxPermissions$Bit;

    return-object v0
.end method

.method public static values()[Lcom/termux/app/ux/UxPermissions$Bit;
    .locals 1

    .line 21
    sget-object v0, Lcom/termux/app/ux/UxPermissions$Bit;->$VALUES:[Lcom/termux/app/ux/UxPermissions$Bit;

    invoke-virtual {v0}, [Lcom/termux/app/ux/UxPermissions$Bit;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/termux/app/ux/UxPermissions$Bit;

    return-object v0
.end method
