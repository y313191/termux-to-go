.class public final Lcom/termux/app/ux/UxQinglong;
.super Ljava/lang/Object;
.source "UxQinglong.java"


# static fields
.field private static final ASSETS:[Ljava/lang/String;

.field private static final ASSET_DIR:Ljava/lang/String; = "ux-qinglong"

.field private static final HOME:Ljava/lang/String; = "/data/data/com.termux/files/home"

.field private static final MARK:Ljava/lang/String; = ".provisioned"

.field private static final PANEL_URL:Ljava/lang/String; = "http://127.0.0.1:5700"

.field private static final PORT:I = 0x1644

.field private static final TAG:Ljava/lang/String; = "UxQinglong"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 39
    const-string v0, "install.sh"

    const-string v1, "node_sqlite3.node"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxQinglong;->ASSETS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    return-void
.end method

.method public static dir()Ljava/io/File;
    .locals 3

    .line 45
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/home"

    const-string v2, ".ql"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static extract(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .locals 7

    .line 224
    nop

    .line 225
    nop

    .line 226
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 228
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 229
    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 230
    const v3, 0x8000

    :try_start_2
    new-array v3, v3, [B

    .line 232
    :goto_0
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 233
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 235
    :cond_0
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 236
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 237
    nop

    .line 238
    :try_start_3
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_3

    .line 239
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u8986\u76d6 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 250
    if-eqz p0, :cond_1

    .line 251
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 253
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 254
    :cond_1
    :goto_1
    nop

    .line 256
    :goto_2
    nop

    .line 260
    nop

    .line 261
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 263
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 239
    :cond_2
    return-object p1

    .line 241
    :cond_3
    :try_start_5
    invoke-virtual {v0, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 242
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e0\u6cd5\u5199\u5165 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 250
    if-eqz p0, :cond_4

    .line 251
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_3

    .line 253
    :catchall_1
    move-exception p0

    goto :goto_4

    .line 254
    :cond_4
    :goto_3
    nop

    .line 256
    :goto_4
    nop

    .line 260
    nop

    .line 261
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 263
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 242
    :cond_5
    return-object p1

    .line 244
    :cond_6
    nop

    .line 250
    if-eqz p0, :cond_7

    .line 251
    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_5

    .line 253
    :catchall_2
    move-exception p0

    goto :goto_6

    .line 254
    :cond_7
    :goto_5
    nop

    .line 256
    :goto_6
    nop

    .line 260
    nop

    .line 261
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 263
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 244
    :cond_8
    return-object v1

    .line 245
    :catchall_3
    move-exception v1

    goto :goto_7

    :catchall_4
    move-exception v2

    move-object v6, v2

    move-object v2, v1

    move-object v1, v6

    goto :goto_7

    :catchall_5
    move-exception p0

    move-object v2, v1

    move-object v1, p0

    move-object p0, v2

    .line 246
    :goto_7
    :try_start_8
    const-string v3, "UxQinglong"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "extract "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " failed"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 247
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u89e3\u5305 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 250
    if-eqz p0, :cond_9

    .line 251
    :try_start_9
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_8

    .line 253
    :catchall_6
    move-exception p0

    goto :goto_9

    .line 254
    :cond_9
    :goto_8
    nop

    .line 256
    :goto_9
    if-eqz v2, :cond_a

    .line 257
    :try_start_a
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    goto :goto_a

    .line 259
    :catchall_7
    move-exception p0

    goto :goto_b

    .line 260
    :cond_a
    :goto_a
    nop

    .line 261
    :goto_b
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_b

    .line 263
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 247
    :cond_b
    return-object p1

    .line 249
    :catchall_8
    move-exception p1

    .line 250
    if-eqz p0, :cond_c

    .line 251
    :try_start_b
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    goto :goto_c

    .line 253
    :catchall_9
    move-exception p0

    goto :goto_d

    .line 254
    :cond_c
    :goto_c
    nop

    .line 256
    :goto_d
    if-eqz v2, :cond_d

    .line 257
    :try_start_c
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    goto :goto_e

    .line 259
    :catchall_a
    move-exception p0

    goto :goto_f

    .line 260
    :cond_d
    :goto_e
    nop

    .line 261
    :goto_f
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_e

    .line 263
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 265
    :cond_e
    throw p1
.end method

.method public static extractInstaller(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 202
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 203
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->dir()Ljava/io/File;

    move-result-object v0

    .line 204
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_1

    .line 205
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u65e0\u6cd5\u521b\u5efa "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 207
    :cond_1
    sget-object v1, Lcom/termux/app/ux/UxQinglong;->ASSETS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 208
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ux-qinglong/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v5, v6}, Lcom/termux/app/ux/UxQinglong;->extract(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 209
    if-eqz v4, :cond_2

    .line 210
    return-object v4

    .line 207
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 213
    :cond_3
    new-instance p0, Ljava/io/File;

    const-string v1, "install.sh"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 214
    const/4 v0, 0x1

    invoke-virtual {p0, v0, v0}, Ljava/io/File;->setReadable(ZZ)Z

    .line 215
    invoke-virtual {p0, v0, v0}, Ljava/io/File;->setExecutable(ZZ)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    const/4 p0, 0x0

    return-object p0

    .line 217
    :catchall_0
    move-exception p0

    .line 218
    const-string v0, "UxQinglong"

    const-string v1, "extract installer failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u89e3\u5305\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static findPanelPid()I
    .locals 2

    .line 90
    const-string v0, "/proc/net/tcp"

    invoke-static {v0}, Lcom/termux/app/ux/UxQinglong;->listensIn(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    const-string v0, "/proc/net/tcp6"

    invoke-static {v0}, Lcom/termux/app/ux/UxQinglong;->listensIn(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 93
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->pidFileAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 94
    return v1

    .line 96
    :cond_1
    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->panelProcessAlive()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    :goto_0
    return v1

    .line 91
    :cond_3
    :goto_1
    return v1
.end method

.method public static httpAlive()Z
    .locals 4

    .line 63
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 65
    :try_start_0
    new-instance v1, Ljava/net/InetSocketAddress;

    const-string v2, "127.0.0.1"

    const/16 v3, 0x1644

    invoke-direct {v1, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x15e

    invoke-virtual {v0, v1, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 66
    nop

    .line 71
    :try_start_1
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    goto :goto_0

    .line 72
    :catchall_0
    move-exception v0

    .line 66
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 67
    :catchall_1
    move-exception v1

    .line 68
    nop

    .line 71
    :try_start_2
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 73
    goto :goto_1

    .line 72
    :catchall_2
    move-exception v0

    .line 68
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method public static installCommand()Ljava/lang/String;
    .locals 1

    .line 270
    const-string v0, "cd ~ && bash ~/.ql/install.sh; echo; echo \'\u6309\u56de\u8f66\u5173\u95ed\u6b64\u6807\u7b7e \u2026\'; read -r _"

    return-object v0
.end method

.method public static installed()Z
    .locals 3

    .line 49
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->dir()Ljava/io/File;

    move-result-object v1

    const-string v2, ".provisioned"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->dir()Ljava/io/File;

    move-result-object v1

    const-string v2, "run.sh"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static listensIn(Ljava/lang/String;)Z
    .locals 6

    .line 122
    nop

    .line 125
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 127
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 128
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\s+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 129
    array-length v2, v0

    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    .line 130
    goto :goto_0

    .line 132
    :cond_0
    const/4 v2, 0x1

    aget-object v3, v0, v2

    .line 133
    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    .line 134
    if-gez v4, :cond_1

    .line 135
    goto :goto_0

    .line 137
    :cond_1
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1644

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 138
    goto :goto_0

    .line 140
    :cond_2
    const-string v3, "0A"

    const/4 v4, 0x3

    aget-object v0, v0, v4

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v0, :cond_3

    .line 141
    nop

    .line 147
    nop

    .line 149
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 151
    goto :goto_1

    .line 150
    :catchall_0
    move-exception p0

    .line 141
    :goto_1
    return v2

    .line 143
    :cond_3
    goto :goto_0

    .line 147
    :cond_4
    nop

    .line 149
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 151
    :goto_2
    goto :goto_4

    .line 150
    :catchall_1
    move-exception p0

    goto :goto_2

    .line 144
    :catchall_2
    move-exception v0

    goto :goto_3

    :catchall_3
    move-exception v1

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    .line 145
    :goto_3
    :try_start_4
    const-string v2, "UxQinglong"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "read "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " failed"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 147
    if-eqz v1, :cond_5

    .line 149
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    .line 154
    :cond_5
    :goto_4
    const/4 p0, 0x0

    return p0

    .line 147
    :catchall_4
    move-exception p0

    if-eqz v1, :cond_6

    .line 149
    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 151
    goto :goto_5

    .line 150
    :catchall_5
    move-exception v0

    .line 153
    :cond_6
    :goto_5
    throw p0
.end method

.method public static logCommand()Ljava/lang/String;
    .locals 1

    .line 286
    const-string v0, "cd ~ && bash ~/.ql/log.sh"

    return-object v0
.end method

.method public static openPanel(Landroid/content/Context;)V
    .locals 3

    .line 291
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "http://127.0.0.1:5700"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 292
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 293
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    goto :goto_0

    .line 294
    :catchall_0
    move-exception p0

    .line 295
    const-string v0, "UxQinglong"

    const-string v1, "open panel failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 297
    :goto_0
    return-void
.end method

.method private static panelProcessAlive()Z
    .locals 11

    .line 159
    new-instance v0, Ljava/io/File;

    const-string v1, "/proc"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 160
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 161
    return v1

    .line 163
    :cond_0
    nop

    .line 164
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v2, :cond_6

    aget-object v5, v0, v3

    .line 165
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 166
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-nez v6, :cond_1

    .line 167
    goto :goto_5

    .line 169
    :cond_1
    add-int/lit8 v4, v4, 0x1

    const/16 v6, 0x7d0

    if-le v4, v6, :cond_2

    .line 170
    goto :goto_6

    .line 172
    :cond_2
    new-instance v6, Ljava/io/File;

    const-string v7, "cmdline"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 173
    nop

    .line 175
    const/4 v5, 0x0

    :try_start_0
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/FileReader;

    invoke-direct {v8, v6}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 176
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v6, 0x80

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 177
    const/16 v6, 0x100

    new-array v6, v6, [C

    .line 179
    :goto_1
    invoke-virtual {v7, v6}, Ljava/io/BufferedReader;->read([C)I

    move-result v8

    if-lez v8, :cond_3

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    const/16 v10, 0x200

    if-ge v9, v10, :cond_3

    .line 180
    invoke-virtual {v5, v6, v1, v8}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 182
    :cond_3
    const-string v6, "build/app.js"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ltz v5, :cond_4

    .line 183
    nop

    .line 188
    nop

    .line 190
    :try_start_2
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 192
    goto :goto_2

    .line 191
    :catchall_0
    move-exception v0

    .line 183
    :goto_2
    const/4 v0, 0x1

    return v0

    .line 188
    :cond_4
    nop

    .line 190
    :try_start_3
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V

    goto :goto_4

    .line 185
    :catchall_1
    move-exception v5

    move-object v5, v7

    goto :goto_3

    :catchall_2
    move-exception v6

    .line 188
    :goto_3
    if-eqz v5, :cond_5

    .line 190
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 192
    :goto_4
    goto :goto_5

    .line 191
    :catchall_3
    move-exception v5

    goto :goto_4

    .line 164
    :cond_5
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 196
    :cond_6
    :goto_6
    return v1
.end method

.method private static pidFileAlive()Z
    .locals 7

    .line 100
    nop

    .line 102
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    new-instance v4, Ljava/io/File;

    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->dir()Ljava/io/File;

    move-result-object v5

    const-string v6, "panel.pid"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 103
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 104
    if-nez v1, :cond_0

    .line 105
    nop

    .line 112
    nop

    .line 114
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 116
    goto :goto_0

    .line 115
    :catchall_0
    move-exception v1

    .line 105
    :goto_0
    return v0

    .line 107
    :cond_0
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 108
    const/4 v3, 0x1

    if-le v1, v3, :cond_1

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "/proc/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    .line 112
    :cond_1
    nop

    .line 114
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 116
    goto :goto_1

    .line 115
    :catchall_1
    move-exception v1

    .line 108
    :goto_1
    return v0

    .line 109
    :catchall_2
    move-exception v1

    move-object v1, v2

    goto :goto_2

    :catchall_3
    move-exception v2

    .line 110
    :goto_2
    nop

    .line 112
    if-eqz v1, :cond_2

    .line 114
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 116
    goto :goto_3

    .line 115
    :catchall_4
    move-exception v1

    .line 110
    :cond_2
    :goto_3
    return v0
.end method

.method public static runCommand()Ljava/lang/String;
    .locals 1

    .line 275
    const-string v0, "cd ~ && bash ~/.ql/run.sh"

    return-object v0
.end method

.method public static running()Z
    .locals 1

    .line 53
    invoke-static {}, Lcom/termux/app/ux/UxQinglong;->findPanelPid()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static stopCommand()Ljava/lang/String;
    .locals 1

    .line 280
    const-string v0, "cd ~ && bash ~/.ql/stop.sh; echo; echo \'\u6309\u56de\u8f66\u5173\u95ed\u6b64\u6807\u7b7e \u2026\'; read -r _"

    return-object v0
.end method
