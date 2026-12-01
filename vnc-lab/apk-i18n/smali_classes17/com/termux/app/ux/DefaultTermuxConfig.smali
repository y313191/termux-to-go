.class public final Lcom/termux/app/ux/DefaultTermuxConfig;
.super Ljava/lang/Object;
.source "DefaultTermuxConfig.java"


# static fields
.field private static final ASSET_DIR:Ljava/lang/String; = "termux_defaults"

.field private static final FILES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "TgDefaults"

.field private static volatile sDone:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 22
    const-string v0, "colors.properties"

    const-string v1, "font.ttf"

    const-string v2, "termux.properties"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    .line 27
    const/4 v0, 0x0

    sput-boolean v0, Lcom/termux/app/ux/DefaultTermuxConfig;->sDone:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method private static copy(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Z
    .locals 5

    .line 148
    nop

    .line 149
    nop

    .line 150
    nop

    .line 152
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 153
    :try_start_1
    new-instance p1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 154
    :try_start_2
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 155
    const/16 v3, 0x4000

    :try_start_3
    new-array v3, v3, [B

    .line 157
    :goto_0
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 158
    invoke-virtual {v2, v3, v0, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 160
    :cond_0
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 161
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 162
    nop

    .line 163
    :try_start_4
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-nez v2, :cond_3

    .line 164
    nop

    .line 171
    if-eqz p0, :cond_1

    .line 172
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    .line 174
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 175
    :cond_1
    :goto_1
    nop

    .line 177
    :goto_2
    nop

    .line 181
    nop

    .line 182
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_2

    .line 183
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 164
    :cond_2
    return v0

    .line 166
    :cond_3
    :try_start_6
    invoke-virtual {p1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 171
    if-eqz p0, :cond_4

    .line 172
    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_3

    .line 174
    :catchall_1
    move-exception p0

    goto :goto_4

    .line 175
    :cond_4
    :goto_3
    nop

    .line 177
    :goto_4
    nop

    .line 181
    nop

    .line 182
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_5

    .line 183
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 166
    :cond_5
    return v0

    .line 167
    :catchall_2
    move-exception v1

    goto :goto_5

    :catchall_3
    move-exception v2

    move-object v2, v1

    goto :goto_5

    :catchall_4
    move-exception p1

    move-object p1, v1

    move-object v2, p1

    :goto_5
    move-object v1, p0

    goto :goto_6

    :catchall_5
    move-exception p0

    move-object p1, v1

    move-object v2, p1

    .line 168
    :goto_6
    nop

    .line 171
    if-eqz v1, :cond_6

    .line 172
    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_7

    .line 174
    :catchall_6
    move-exception p0

    goto :goto_8

    .line 175
    :cond_6
    :goto_7
    nop

    .line 177
    :goto_8
    if-eqz v2, :cond_7

    .line 178
    :try_start_9
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_9

    .line 180
    :catchall_7
    move-exception p0

    goto :goto_a

    .line 181
    :cond_7
    :goto_9
    nop

    .line 182
    :goto_a
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_8

    .line 183
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 168
    :cond_8
    return v0
.end method

.method private static homeDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    .line 135
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 136
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    .line 137
    if-nez p0, :cond_1

    .line 138
    return-object v0

    .line 141
    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v2, "home"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 142
    :catchall_0
    move-exception p0

    .line 143
    return-object v0
.end method

.method public static installIfNeeded(Landroid/content/Context;)V
    .locals 10

    .line 34
    if-nez p0, :cond_0

    .line 35
    return-void

    .line 38
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxDepSetup;->ensure(Landroid/content/Context;)V

    .line 40
    invoke-static {p0}, Lcom/termux/app/ux/UxSigninBoot;->ensure(Landroid/content/Context;)V

    .line 41
    sget-boolean v0, Lcom/termux/app/ux/DefaultTermuxConfig;->sDone:Z

    if-eqz v0, :cond_1

    .line 42
    return-void

    .line 45
    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/DefaultTermuxConfig;->homeDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "home="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v0, :cond_2

    const-string v2, "null"

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/termux/app/ux/DefaultTermuxConfig;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 47
    if-nez v0, :cond_3

    .line 48
    return-void

    .line 50
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_4

    .line 51
    const-string v0, "mkdir home failed"

    invoke-static {p0, v0}, Lcom/termux/app/ux/DefaultTermuxConfig;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 52
    return-void

    .line 54
    :cond_4
    new-instance v1, Ljava/io/File;

    const-string v2, ".termux"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 55
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_5

    .line 56
    const-string v0, "mkdir .termux failed"

    invoke-static {p0, v0}, Lcom/termux/app/ux/DefaultTermuxConfig;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 57
    return-void

    .line 59
    :cond_5
    nop

    .line 60
    const/4 v0, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_1
    sget-object v4, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_7

    .line 61
    new-instance v4, Ljava/io/File;

    sget-object v5, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_6

    .line 63
    goto :goto_2

    .line 65
    :cond_6
    nop

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "termux_defaults/"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v5, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v4}, Lcom/termux/app/ux/DefaultTermuxConfig;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Z

    move-result v2

    .line 67
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "copy "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " -> "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " len="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/termux/app/ux/DefaultTermuxConfig;->log(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 60
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 69
    :cond_7
    sput-boolean v2, Lcom/termux/app/ux/DefaultTermuxConfig;->sDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    goto :goto_3

    .line 70
    :catchall_0
    move-exception v0

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "install failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/termux/app/ux/DefaultTermuxConfig;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 73
    :goto_3
    return-void
.end method

.method public static installed(Landroid/content/Context;)Z
    .locals 7

    .line 116
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/DefaultTermuxConfig;->homeDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 117
    if-nez p0, :cond_0

    .line 118
    return v0

    .line 120
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, ".termux"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 121
    const/4 p0, 0x0

    :goto_0
    sget-object v2, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    array-length v2, v2

    if-ge p0, v2, :cond_3

    .line 122
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    aget-object v3, v3, p0

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 123
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1

    goto :goto_1

    .line 121
    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 124
    :cond_2
    :goto_1
    return v0

    .line 127
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 128
    :catchall_0
    move-exception p0

    .line 129
    return v0
.end method

.method private static log(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 77
    :try_start_0
    const-string v0, "TgDefaults"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 79
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "termux-defaults.log"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 82
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    goto :goto_0

    .line 83
    :catchall_0
    move-exception p0

    .line 85
    :goto_0
    return-void
.end method

.method public static restore(Landroid/content/Context;)Z
    .locals 7

    .line 89
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 90
    return v0

    .line 92
    :cond_0
    nop

    .line 94
    :try_start_0
    invoke-static {p0}, Lcom/termux/app/ux/DefaultTermuxConfig;->homeDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 95
    if-nez v1, :cond_1

    .line 96
    return v0

    .line 98
    :cond_1
    new-instance v2, Ljava/io/File;

    const-string v3, ".termux"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 99
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_2

    .line 100
    return v0

    .line 102
    :cond_2
    const/4 v1, 0x1

    const/4 v3, 0x0

    :goto_0
    sget-object v4, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_4

    .line 103
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "termux_defaults/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    sget-object v6, Lcom/termux/app/ux/DefaultTermuxConfig;->FILES:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v4, v5}, Lcom/termux/app/ux/DefaultTermuxConfig;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_3

    .line 104
    const/4 v1, 0x0

    .line 102
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 109
    :cond_4
    move v0, v1

    goto :goto_1

    .line 107
    :catchall_0
    move-exception p0

    .line 108
    nop

    .line 110
    :goto_1
    return v0
.end method
