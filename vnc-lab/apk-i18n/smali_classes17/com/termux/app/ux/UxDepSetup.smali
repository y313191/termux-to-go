.class public final Lcom/termux/app/ux/UxDepSetup;
.super Ljava/lang/Object;
.source "UxDepSetup.java"


# static fields
.field private static final FILES:Ljava/lang/String; = "/data/data/com.termux/files"

.field private static final HOME:Ljava/lang/String; = "/data/data/com.termux/files/home"

.field private static final LOG:Ljava/lang/String; = "/data/data/com.termux/files/ux-dep-setup.log"

.field private static final LOG_MAX:J = 0x40000L

.field private static final NEEDED:[[Ljava/lang/String;

.field private static final PREFIX:Ljava/lang/String; = "/data/data/com.termux/files/usr"

.field private static final RETRY_MS:J = 0x36ee80L

.field private static final STAMP:Ljava/lang/String; = "/data/data/com.termux/files/usr/var/lib/ux-dep-setup.stamp"

.field private static final TAG:Ljava/lang/String; = "UxDepSetup"

.field private static volatile sOk:Z

.field private static final sRunning:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 41
    const/4 v0, 0x2

    new-array v0, v0, [[Ljava/lang/String;

    const-string v1, "lib/libpixman-1.so"

    const-string v2, "libpixman"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "lib/libacl.so"

    const-string v3, "libacl"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sput-object v0, Lcom/termux/app/ux/UxDepSetup;->NEEDED:[[Ljava/lang/String;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/termux/app/ux/UxDepSetup;->sRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 50
    sput-boolean v2, Lcom/termux/app/ux/UxDepSetup;->sOk:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 31
    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->runApt()V

    return-void
.end method

.method static synthetic access$100()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 31
    sget-object v0, Lcom/termux/app/ux/UxDepSetup;->sRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method private static appendLog(Ljava/lang/String;)V
    .locals 6

    .line 212
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/ux-dep-setup.log"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 213
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x40000

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 215
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 217
    :cond_0
    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 218
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 219
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    goto :goto_0

    .line 220
    :catchall_0
    move-exception p0

    .line 222
    :goto_0
    return-void
.end method

.method public static ensure(Landroid/content/Context;)V
    .locals 3

    .line 67
    :try_start_0
    sget-boolean v0, Lcom/termux/app/ux/UxDepSetup;->sOk:Z

    if-eqz v0, :cond_0

    .line 68
    return-void

    .line 70
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->missing()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 71
    sput-boolean v1, Lcom/termux/app/ux/UxDepSetup;->sOk:Z

    .line 72
    return-void

    .line 75
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/usr/bin/apt-get"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    .line 76
    return-void

    .line 78
    :cond_2
    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->recentlyTried()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 79
    return-void

    .line 81
    :cond_3
    sget-object v0, Lcom/termux/app/ux/UxDepSetup;->sRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_4

    .line 82
    return-void

    .line 84
    :cond_4
    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 85
    :goto_0
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/termux/app/ux/UxDepSetup$1;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDepSetup$1;-><init>()V

    const-string v2, "ux-dep-setup"

    invoke-direct {p0, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 95
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    goto :goto_1

    .line 96
    :catchall_0
    move-exception p0

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ensure failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UxDepSetup"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :goto_1
    return-void
.end method

.method private static markTried()V
    .locals 3

    .line 199
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/usr/var/lib/ux-dep-setup.stamp"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 200
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 201
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    .line 202
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 204
    :cond_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setLastModified(J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    goto :goto_0

    .line 206
    :catchall_0
    move-exception v0

    .line 208
    :goto_0
    return-void
.end method

.method private static missing()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 175
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/termux/app/ux/UxDepSetup;->NEEDED:[[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 176
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/termux/app/ux/UxDepSetup;->NEEDED:[[Ljava/lang/String;

    aget-object v4, v4, v2

    aget-object v4, v4, v1

    const-string v5, "/data/data/com.termux/files/usr"

    invoke-direct {v3, v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 177
    sget-object v3, Lcom/termux/app/ux/UxDepSetup;->NEEDED:[[Ljava/lang/String;

    aget-object v3, v3, v2

    aget-object v3, v3, v1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 180
    :cond_1
    return-object v0
.end method

.method public static ok()Z
    .locals 1

    .line 57
    sget-boolean v0, Lcom/termux/app/ux/UxDepSetup;->sOk:Z

    return v0
.end method

.method private static packages()Ljava/lang/String;
    .locals 6

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 160
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lcom/termux/app/ux/UxDepSetup;->NEEDED:[[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 161
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/termux/app/ux/UxDepSetup;->NEEDED:[[Ljava/lang/String;

    aget-object v4, v4, v2

    aget-object v4, v4, v1

    const-string v5, "/data/data/com.termux/files/usr"

    invoke-direct {v3, v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 162
    goto :goto_1

    .line 164
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 165
    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 167
    :cond_1
    sget-object v3, Lcom/termux/app/ux/UxDepSetup;->NEEDED:[[Ljava/lang/String;

    aget-object v3, v3, v2

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 170
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "libpixman libacl"

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method private static recentlyTried()Z
    .locals 6

    .line 187
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/usr/var/lib/ux-dep-setup.stamp"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 188
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    .line 189
    return v0

    .line 191
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x36ee80

    cmp-long v1, v2, v4

    if-gez v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 192
    :catchall_0
    move-exception v1

    .line 193
    return v0
.end method

.method private static runApt()V
    .locals 7

    .line 104
    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->markTried()V

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 106
    const-string v1, "=== "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " missing="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->missing()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 107
    const-string v2, " ===\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    const/16 v1, 0xa

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "U=/data/data/com.termux/files/usr\nif ! compgen -G \"$U/var/lib/apt/lists/*Packages*\" >/dev/null 2>&1; then\n  apt-get update >/dev/null 2>&1 || true\nfi\nexport DEBIAN_FRONTEND=noninteractive\napt-get install -y "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 116
    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->packages()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 2>&1\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 117
    new-instance v3, Ljava/lang/ProcessBuilder;

    const-string v4, "/data/data/com.termux/files/usr/bin/bash"

    const-string v5, "-c"

    filled-new-array {v4, v5, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 118
    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 119
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "PREFIX"

    const-string v6, "/data/data/com.termux/files/usr"

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "HOME"

    const-string v6, "/data/data/com.termux/files/home"

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "PATH"

    const-string v6, "/data/data/com.termux/files/usr/bin:/system/bin:/system/xbin"

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "TMPDIR"

    const-string v6, "/data/data/com.termux/files/usr/tmp"

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "LANG"

    const-string v6, "C.UTF-8"

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "LD_PRELOAD"

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    const-string v5, "LD_LIBRARY_PATH"

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 129
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/termux/app/ux/UxDepSetup$2;

    invoke-direct {v5, v3}, Lcom/termux/app/ux/UxDepSetup$2;-><init>(Ljava/lang/Process;)V

    const-string v6, "ux-dep-setup-watchdog"

    invoke-direct {v4, v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 138
    invoke-virtual {v4, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 139
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 141
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 143
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 144
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 146
    :cond_0
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    move-result v2

    .line 147
    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V

    .line 148
    const-string v3, "rc="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " after="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->missing()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    goto :goto_1

    .line 149
    :catchall_0
    move-exception v2

    .line 150
    const-string v3, "exception: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 152
    :goto_1
    invoke-static {}, Lcom/termux/app/ux/UxDepSetup;->missing()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    sput-boolean v2, Lcom/termux/app/ux/UxDepSetup;->sOk:Z

    .line 153
    const-string v2, "ok="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v3, Lcom/termux/app/ux/UxDepSetup;->sOk:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxDepSetup;->appendLog(Ljava/lang/String;)V

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "done, ok="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/termux/app/ux/UxDepSetup;->sOk:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UxDepSetup"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    return-void
.end method
