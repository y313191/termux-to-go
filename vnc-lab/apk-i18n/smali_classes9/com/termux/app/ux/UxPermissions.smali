.class public final Lcom/termux/app/ux/UxPermissions;
.super Ljava/lang/Object;
.source "UxPermissions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxPermissions$Bit;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method public static apply(Ljava/io/File;I)Z
    .locals 3
    .param p0, "file"    # Ljava/io/File;
    .param p1, "mode"    # I

    .line 59
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    and-int/lit16 v2, p1, 0xfff

    invoke-static {v1, v2}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    .line 62
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissions;->modeOf(Ljava/io/File;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 v2, p1, 0xfff

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 63
    :catch_0
    move-exception v1

    .line 64
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method public static modeOf(Ljava/io/File;)I
    .locals 2
    .param p0, "file"    # Ljava/io/File;

    .line 49
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/system/Os;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v0

    .line 50
    .local v0, "stat":Landroid/system/StructStat;
    iget v1, v0, Landroid/system/StructStat;->st_mode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 v1, v1, 0xfff

    return v1

    .line 51
    .end local v0    # "stat":Landroid/system/StructStat;
    :catch_0
    move-exception v0

    .line 52
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, -0x1

    return v1
.end method

.method public static octal(I)Ljava/lang/String;
    .locals 1
    .param p0, "mode"    # I

    .line 86
    if-gez p0, :cond_0

    const-string v0, "???"

    goto :goto_0

    :cond_0
    and-int/lit16 v0, p0, 0xfff

    invoke-static {v0}, Ljava/lang/Integer;->toOctalString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static symbolic(I)Ljava/lang/String;
    .locals 11
    .param p0, "mode"    # I

    .line 70
    if-gez p0, :cond_0

    const-string v0, "---------"

    return-object v0

    .line 71
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 72
    .local v0, "sb":Ljava/lang/StringBuilder;
    sget v2, Landroid/system/OsConstants;->S_IRUSR:I

    sget v3, Landroid/system/OsConstants;->S_IWUSR:I

    sget v4, Landroid/system/OsConstants;->S_IXUSR:I

    sget v5, Landroid/system/OsConstants;->S_IRGRP:I

    sget v6, Landroid/system/OsConstants;->S_IWGRP:I

    sget v7, Landroid/system/OsConstants;->S_IXGRP:I

    sget v8, Landroid/system/OsConstants;->S_IROTH:I

    sget v9, Landroid/system/OsConstants;->S_IWOTH:I

    sget v10, Landroid/system/OsConstants;->S_IXOTH:I

    filled-new-array/range {v2 .. v10}, [I

    move-result-object v2

    .line 77
    .local v2, "masks":[I
    new-array v1, v1, [C

    fill-array-data v1, :array_0

    .line 78
    .local v1, "chars":[C
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_2

    .line 79
    aget v4, v2, v3

    and-int/2addr v4, p0

    if-eqz v4, :cond_1

    aget-char v4, v1, v3

    goto :goto_1

    :cond_1
    const/16 v4, 0x2d

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 78
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 81
    .end local v3    # "i":I
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    :array_0
    .array-data 2
        0x72s
        0x77s
        0x78s
        0x72s
        0x77s
        0x78s
        0x72s
        0x77s
        0x78s
    .end array-data
.end method
