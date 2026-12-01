.class public final Lcom/termux/app/ux/UxSigninStore;
.super Ljava/lang/Object;
.source "UxSigninStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/ux/UxSigninStore$Snap;,
        Lcom/termux/app/ux/UxSigninStore$Task;,
        Lcom/termux/app/ux/UxSigninStore$Sink;
    }
.end annotation


# static fields
.field public static final ACCOUNTS:Ljava/lang/String; = "/data/data/com.termux/files/home/.signin/accounts"

.field public static final ASSET_DIR:Ljava/lang/String; = "ux-signin"

.field public static final DEFAULT_SCHEDULE:Ljava/lang/String; = "10 8 * * *"

.field public static final FILES:Ljava/lang/String; = "/data/data/com.termux/files"

.field public static final HOME:Ljava/lang/String; = "/data/data/com.termux/files/home"

.field public static final LOGS:Ljava/lang/String; = "/data/data/com.termux/files/home/.signin/logs"

.field public static final PREFIX:Ljava/lang/String; = "/data/data/com.termux/files/usr"

.field public static final ROOT:Ljava/lang/String; = "/data/data/com.termux/files/home/.signin"

.field public static final SCHEDULE:Ljava/lang/String; = "/data/data/com.termux/files/home/.signin/schedule"

.field public static final STATE:Ljava/lang/String; = "/data/data/com.termux/files/home/.signin/state.json"

.field private static final TAG:Ljava/lang/String; = "UxSignin"

.field public static final TASKS:Ljava/lang/String; = "/data/data/com.termux/files/home/.signin/tasks"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    return-void
.end method

.method public static applySchedule(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 303
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 304
    :goto_0
    invoke-static {p0}, Lcom/termux/app/ux/UxSigninStore;->validCron(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 307
    const-string v0, "/data/data/com.termux/files/usr/bin/bash"

    const-string v1, "/data/data/com.termux/files/home/.signin/setup.sh"

    filled-new-array {v0, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    const-wide/32 v0, 0xea60

    invoke-static {v0, v1, p0}, Lcom/termux/app/ux/UxSigninStore;->exec(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 305
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u5b9a\u65f6\u683c\u5f0f\u4e0d\u5bf9\uff0c\u8981 5 \u6bb5\uff1a\u5206 \u65f6 \u65e5 \u6708 \u5468"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static varargs builder([Ljava/lang/String;)Ljava/lang/ProcessBuilder;
    .locals 1

    .line 461
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 462
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 463
    invoke-static {v0}, Lcom/termux/app/ux/UxSigninStore;->env(Ljava/lang/ProcessBuilder;)V

    .line 464
    return-object v0
.end method

.method private static copyAssets(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;Ljava/lang/StringBuilder;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 265
    if-nez v0, :cond_0

    .line 266
    return-void

    .line 268
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_8

    aget-object v4, v0, v3

    .line 269
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 270
    invoke-virtual {p0, v5}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 271
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 272
    if-eqz v6, :cond_3

    array-length v6, v6

    if-lez v6, :cond_3

    .line 273
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 274
    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u65e0\u6cd5\u521b\u5efa "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 276
    :cond_2
    :goto_1
    invoke-static {p0, v5, v7, p3}, Lcom/termux/app/ux/UxSigninStore;->copyAssets(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;Ljava/lang/StringBuilder;)V

    .line 277
    goto :goto_3

    .line 280
    :cond_3
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    const/16 v8, 0xa

    if-eqz v6, :cond_4

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 281
    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    const-string v9, "/data/data/com.termux/files/home/.signin/tasks"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 282
    const-string v5, "\u8df3\u8fc7\u5df2\u5b58\u5728\u7684\u4efb\u52a1 "

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 283
    goto :goto_3

    .line 285
    :cond_4
    invoke-virtual {p0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 286
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 287
    const/16 v9, 0x2000

    new-array v9, v9, [B

    .line 289
    :goto_2
    invoke-virtual {v5, v9}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_5

    .line 290
    invoke-virtual {v6, v9, v2, v10}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_2

    .line 292
    :cond_5
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 293
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 294
    const-string v5, ".sh"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, ".py"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 295
    :cond_6
    const/4 v5, 0x1

    invoke-virtual {v7, v5, v5}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 297
    :cond_7
    const-string v5, "+ "

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 268
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 299
    :cond_8
    return-void
.end method

.method public static createTask(Ljava/lang/String;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 351
    const-string v0, "[A-Za-z0-9_-]{1,32}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 354
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".py"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/data/data/com.termux/files/home/.signin/tasks"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 358
    new-instance v1, Ljava/io/File;

    const-string v3, "_template.py"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxSigninStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 359
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 363
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NAME = \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NAME = \"example\""

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 364
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NAME = \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\'"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "NAME = \'example\'"

    invoke-virtual {v1, v2, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 365
    invoke-static {v0, p0}, Lcom/termux/app/ux/UxSigninStore;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 366
    return-object v0

    .line 360
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u7f3a tasks/_template.py\uff0c\u5148\u91cd\u88c5\u7b7e\u5230\u6846\u67b6"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 356
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u5df2\u7ecf\u6709\u540c\u540d\u4efb\u52a1\u4e86"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 352
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u540d\u5b57\u53ea\u80fd\u7528\u5b57\u6bcd\u3001\u6570\u5b57\u3001_ \u548c -\uff08\u6700\u591a 32 \u4e2a\u5b57\u7b26\uff09"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static crondRunning()Z
    .locals 3

    .line 217
    :try_start_0
    const-string v0, "/data/data/com.termux/files/usr/bin/bash"

    const-string v1, "-c"

    const-string v2, "pgrep -x crond >/dev/null 2>&1 && echo 1 || echo 0"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0x3a98

    invoke-static {v1, v2, v0}, Lcom/termux/app/ux/UxSigninStore;->exec(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 219
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 220
    :catchall_0
    move-exception v0

    .line 221
    const/4 v0, 0x0

    return v0
.end method

.method public static describe(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 620
    if-nez p0, :cond_0

    .line 621
    const-string p0, ""

    return-object p0

    .line 623
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 624
    array-length v1, v0

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    aget-object v2, v0, v1

    const-string v3, "\\d{1,2}"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    aget-object v4, v0, v2

    invoke-virtual {v4, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x2

    aget-object v3, v0, v3

    .line 625
    const-string v4, "*"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x3

    aget-object v3, v0, v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x4

    aget-object v3, v0, v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 626
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6bcf\u5929 "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget-object v2, v0, v2

    invoke-static {v2}, Lcom/termux/app/ux/UxSigninStore;->pad2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ":"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/termux/app/ux/UxSigninStore;->pad2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 628
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static describeNext(J)Ljava/lang/String;
    .locals 6

    .line 633
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    .line 634
    const-string p0, "\u2014"

    return-object p0

    .line 636
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 637
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 638
    invoke-virtual {v1, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 639
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 p1, 0xb

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninStore;->pad2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 640
    const/16 p1, 0xc

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxSigninStore;->pad2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 641
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x6

    if-ne v2, v3, :cond_1

    .line 642
    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 643
    :goto_0
    if-eqz v2, :cond_2

    .line 644
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u4eca\u5929 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 646
    :cond_2
    invoke-virtual {v0, v5, p1}, Ljava/util/Calendar;->add(II)V

    .line 647
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_3

    .line 648
    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, v5}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v0, v2, :cond_3

    const/4 v4, 0x1

    goto :goto_1

    :cond_3
    nop

    .line 649
    :goto_1
    if-eqz v4, :cond_4

    .line 650
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u660e\u5929 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 652
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u6708"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {v1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u65e5 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static env(Ljava/lang/ProcessBuilder;)V
    .locals 2

    .line 468
    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object p0

    .line 469
    const-string v0, "PREFIX"

    const-string v1, "/data/data/com.termux/files/usr"

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    const-string v0, "HOME"

    const-string v1, "/data/data/com.termux/files/home"

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    const-string v0, "PATH"

    const-string v1, "/data/data/com.termux/files/usr/bin:/system/bin:/system/xbin"

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    const-string v0, "TMPDIR"

    const-string v1, "/data/data/com.termux/files/usr/tmp"

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    const-string v0, "LANG"

    const-string v1, "C.UTF-8"

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    const-string v0, "LD_PRELOAD"

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 475
    const-string v0, "LD_LIBRARY_PATH"

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    return-void
.end method

.method public static varargs exec(J[Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 433
    invoke-static {p2}, Lcom/termux/app/ux/UxSigninStore;->builder([Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p2

    .line 434
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/termux/app/ux/UxSigninStore$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxSigninStore$3;-><init>(JLjava/lang/Process;)V

    const-string p0, "ux-signin-exec"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 443
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 444
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 445
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 446
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 448
    :goto_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 449
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 451
    :cond_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    .line 453
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 455
    goto :goto_1

    .line 454
    :catch_0
    move-exception p1

    .line 456
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 457
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static expand(Ljava/lang/String;II)[Z
    .locals 9

    .line 538
    add-int/lit8 v0, p2, 0x1

    new-array v0, v0, [Z

    .line 539
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_7

    aget-object v4, p0, v3

    .line 540
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 541
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 542
    goto :goto_4

    .line 544
    :cond_0
    nop

    .line 545
    const/16 v5, 0x2f

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 546
    const/4 v6, 0x1

    if-ltz v5, :cond_1

    .line 547
    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 548
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 546
    :cond_1
    const/4 v7, 0x1

    .line 552
    :goto_1
    const-string v5, "*"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 553
    nop

    .line 554
    move v5, p1

    move v4, p2

    goto :goto_2

    .line 555
    :cond_2
    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 556
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 557
    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 558
    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 559
    goto :goto_2

    .line 560
    :cond_3
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 561
    move v4, v5

    .line 563
    :goto_2
    if-ge v7, v6, :cond_4

    .line 564
    const/4 v7, 0x1

    .line 566
    :cond_4
    nop

    :goto_3
    if-gt v5, v4, :cond_6

    if-gt v5, p2, :cond_6

    .line 567
    if-lt v5, p1, :cond_5

    .line 568
    aput-boolean v6, v0, v5

    .line 566
    :cond_5
    add-int/2addr v5, v7

    goto :goto_3

    .line 539
    :cond_6
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 572
    :cond_7
    return-object v0
.end method

.method private static fieldOk(Ljava/lang/String;II)Z
    .locals 2

    .line 325
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 326
    return v1

    .line 329
    :cond_0
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/termux/app/ux/UxSigninStore;->expand(Ljava/lang/String;II)[Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 330
    const/4 p0, 0x1

    return p0

    .line 331
    :catchall_0
    move-exception p0

    .line 332
    return v1
.end method

.method public static install(Landroid/content/res/AssetManager;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/home/.signin"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 249
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u521b\u5efa /data/data/com.termux/files/home/.signin"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 251
    :cond_1
    :goto_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/home/.signin/tasks"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 252
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/home/.signin/logs"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 253
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/home/.signin/accounts"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 254
    const-string v2, "ux-signin"

    invoke-static {p0, v2, v1, v0}, Lcom/termux/app/ux/UxSigninStore;->copyAssets(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;Ljava/lang/StringBuilder;)V

    .line 255
    const-string p0, "-c"

    const-string v1, "chmod 700 /data/data/com.termux/files/home/.signin/accounts"

    const-string v2, "/data/data/com.termux/files/usr/bin/bash"

    filled-new-array {v2, p0, v1}, [Ljava/lang/String;

    move-result-object p0

    const-wide/32 v1, 0xea60

    invoke-static {v1, v2, p0}, Lcom/termux/app/ux/UxSigninStore;->exec(J[Ljava/lang/String;)Ljava/lang/String;

    .line 256
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->schedule()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/termux/app/ux/UxSigninStore;->applySchedule(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 257
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    const-string p0, "UxSignin"

    const-string v1, "installed"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static installed()Z
    .locals 3

    .line 107
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/home/.signin"

    const-string v2, "run.py"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/usr"

    const-string v2, "bin/python3"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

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

.method public static nextRunAt(Ljava/lang/String;)J
    .locals 19

    .line 582
    const-wide/16 v1, 0x0

    if-nez p0, :cond_0

    .line 583
    return-wide v1

    .line 585
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v3, "\\s+"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 586
    array-length v3, v0

    const/4 v4, 0x5

    if-eq v3, v4, :cond_1

    .line 587
    return-wide v1

    .line 590
    :cond_1
    const/4 v3, 0x0

    :try_start_0
    aget-object v5, v0, v3

    const/16 v6, 0x3b

    invoke-static {v5, v3, v6}, Lcom/termux/app/ux/UxSigninStore;->expand(Ljava/lang/String;II)[Z

    move-result-object v5

    .line 591
    const/4 v6, 0x1

    aget-object v7, v0, v6

    const/16 v8, 0x17

    invoke-static {v7, v3, v8}, Lcom/termux/app/ux/UxSigninStore;->expand(Ljava/lang/String;II)[Z

    move-result-object v7

    .line 592
    const/4 v8, 0x2

    aget-object v9, v0, v8

    const/16 v10, 0x1f

    invoke-static {v9, v6, v10}, Lcom/termux/app/ux/UxSigninStore;->expand(Ljava/lang/String;II)[Z

    move-result-object v9

    .line 593
    const/4 v10, 0x3

    aget-object v10, v0, v10

    const/16 v11, 0xc

    invoke-static {v10, v6, v11}, Lcom/termux/app/ux/UxSigninStore;->expand(Ljava/lang/String;II)[Z

    move-result-object v10

    .line 594
    const/4 v12, 0x4

    aget-object v0, v0, v12

    const/4 v12, 0x7

    invoke-static {v0, v3, v12}, Lcom/termux/app/ux/UxSigninStore;->expand(Ljava/lang/String;II)[Z

    move-result-object v0

    .line 595
    array-length v13, v0

    if-le v13, v12, :cond_2

    aget-boolean v13, v0, v12

    if-eqz v13, :cond_2

    .line 596
    aput-boolean v6, v0, v3

    .line 598
    :cond_2
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v13

    .line 599
    const/16 v14, 0xd

    invoke-virtual {v13, v14, v3}, Ljava/util/Calendar;->set(II)V

    .line 600
    const/16 v14, 0xe

    invoke-virtual {v13, v14, v3}, Ljava/util/Calendar;->set(II)V

    .line 601
    invoke-virtual {v13, v11, v6}, Ljava/util/Calendar;->add(II)V

    .line 602
    nop

    :goto_0
    const/16 v14, 0x2d00

    if-ge v3, v14, :cond_4

    .line 603
    invoke-virtual {v13, v11}, Ljava/util/Calendar;->get(I)I

    move-result v14

    .line 604
    const/16 v15, 0xb

    invoke-virtual {v13, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    .line 605
    invoke-virtual {v13, v4}, Ljava/util/Calendar;->get(I)I

    move-result v16

    .line 606
    invoke-virtual {v13, v8}, Ljava/util/Calendar;->get(I)I

    move-result v17

    add-int/lit8 v17, v17, 0x1

    .line 607
    invoke-virtual {v13, v12}, Ljava/util/Calendar;->get(I)I

    move-result v18

    add-int/lit8 v18, v18, -0x1

    .line 608
    aget-boolean v14, v5, v14

    if-eqz v14, :cond_3

    aget-boolean v14, v7, v15

    if-eqz v14, :cond_3

    aget-boolean v14, v9, v16

    if-eqz v14, :cond_3

    aget-boolean v14, v10, v17

    if-eqz v14, :cond_3

    aget-boolean v14, v0, v18

    if-eqz v14, :cond_3

    .line 609
    invoke-virtual {v13}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0

    .line 611
    :cond_3
    invoke-virtual {v13, v11, v6}, Ljava/util/Calendar;->add(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 602
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 614
    :cond_4
    goto :goto_1

    .line 613
    :catchall_0
    move-exception v0

    .line 615
    :goto_1
    return-wide v1
.end method

.method private static pad2(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 657
    :try_start_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%02d"

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 658
    :catchall_0
    move-exception v0

    .line 659
    return-object p0
.end method

.method public static probe()Lcom/termux/app/ux/UxSigninStore$Snap;
    .locals 13

    .line 111
    new-instance v0, Lcom/termux/app/ux/UxSigninStore$Snap;

    invoke-direct {v0}, Lcom/termux/app/ux/UxSigninStore$Snap;-><init>()V

    .line 112
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->installed()Z

    move-result v1

    iput-boolean v1, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->installed:Z

    .line 113
    iget-boolean v1, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->installed:Z

    if-nez v1, :cond_0

    .line 114
    return-object v0

    .line 116
    :cond_0
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->schedule()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->schedule:Ljava/lang/String;

    .line 117
    iget-object v1, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->schedule:Ljava/lang/String;

    invoke-static {v1}, Lcom/termux/app/ux/UxSigninStore;->nextRunAt(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->nextAt:J

    .line 118
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->tasks()[Lcom/termux/app/ux/UxSigninStore$Task;

    move-result-object v1

    iput-object v1, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    .line 119
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->readState()Lorg/json/JSONObject;

    move-result-object v1

    .line 120
    const/4 v2, 0x0

    if-nez v1, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    const-string v3, "tasks"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 121
    :goto_0
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->today()Ljava/lang/String;

    move-result-object v3

    .line 122
    iget-object v4, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->tasks:[Lcom/termux/app/ux/UxSigninStore$Task;

    array-length v5, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_7

    aget-object v8, v4, v7

    .line 123
    if-nez v1, :cond_2

    move-object v9, v2

    goto :goto_2

    :cond_2
    iget-object v9, v8, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 124
    :goto_2
    if-nez v9, :cond_3

    .line 125
    goto :goto_4

    .line 127
    :cond_3
    const/4 v10, 0x1

    iput-boolean v10, v8, Lcom/termux/app/ux/UxSigninStore$Task;->hasState:Z

    .line 128
    const-string v11, "ok"

    invoke-virtual {v9, v11, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    iput-boolean v11, v8, Lcom/termux/app/ux/UxSigninStore$Task;->ok:Z

    .line 129
    const-string v11, "msg"

    const-string v12, ""

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v8, Lcom/termux/app/ux/UxSigninStore$Task;->msg:Ljava/lang/String;

    .line 130
    const-string v11, "at"

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v8, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    .line 131
    const-string v11, "ms"

    invoke-virtual {v9, v11, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v8, Lcom/termux/app/ux/UxSigninStore$Task;->ms:I

    .line 132
    iget-object v9, v8, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    invoke-virtual {v9, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 133
    iget-boolean v9, v8, Lcom/termux/app/ux/UxSigninStore$Task;->ok:Z

    if-eqz v9, :cond_4

    .line 134
    iget v9, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->okToday:I

    add-int/2addr v9, v10

    iput v9, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->okToday:I

    goto :goto_3

    .line 136
    :cond_4
    iget v9, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->failToday:I

    add-int/2addr v9, v10

    iput v9, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->failToday:I

    .line 139
    :cond_5
    :goto_3
    iget-object v9, v8, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    iget-object v10, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->lastAt:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_6

    .line 140
    iget-object v8, v8, Lcom/termux/app/ux/UxSigninStore$Task;->at:Ljava/lang/String;

    iput-object v8, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->lastAt:Ljava/lang/String;

    .line 122
    :cond_6
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 143
    :cond_7
    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->crondRunning()Z

    move-result v1

    iput-boolean v1, v0, Lcom/termux/app/ux/UxSigninStore$Snap;->crond:Z

    .line 144
    return-object v0
.end method

.method public static read(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    .line 481
    const-string v0, ""

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 485
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x80000

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    new-array v1, v2, [B

    .line 486
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 487
    const/4 p0, 0x0

    const/4 v4, 0x0

    .line 489
    :goto_0
    if-ge v4, v2, :cond_1

    sub-int v5, v2, v4

    invoke-virtual {v3, v1, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_1

    .line 490
    add-int/2addr v4, v5

    goto :goto_0

    .line 492
    :cond_1
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 493
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, p0, v4, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 494
    :catchall_0
    move-exception p0

    .line 495
    return-object v0

    .line 482
    :cond_2
    :goto_1
    return-object v0
.end method

.method private static readState()Lorg/json/JSONObject;
    .locals 3

    .line 183
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/home/.signin/state.json"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/termux/app/ux/UxSigninStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    :goto_0
    return-object v0

    .line 185
    :catchall_0
    move-exception v1

    .line 186
    return-object v0
.end method

.method public static readTodayLog()Ljava/lang/String;
    .locals 3

    .line 231
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->todayLogPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSigninStore;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 232
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 233
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.termux/files/home/.signin/logs"

    const-string v2, "cron.log"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const v1, 0x8000

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxSigninStore;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 235
    :cond_0
    return-object v0
.end method

.method public static remove(Ljava/lang/String;)V
    .locals 3

    .line 345
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".py"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/data/data/com.termux/files/home/.signin/tasks"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 346
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".py.off"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 347
    return-void
.end method

.method public static run([Ljava/lang/String;Lcom/termux/app/ux/UxSigninStore$Sink;J)I
    .locals 5

    .line 378
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 379
    const-string v1, "/data/data/com.termux/files/usr/bin/python3"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 380
    const-string v1, "-u"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    const-string v1, "/data/data/com.termux/files/home/.signin/run.py"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 382
    if-eqz p0, :cond_1

    .line 383
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 384
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 385
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 389
    :cond_1
    nop

    .line 391
    const/4 p0, 0x0

    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    invoke-direct {v1, v0}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    .line 392
    new-instance v0, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/home/.signin"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    .line 393
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 394
    invoke-static {v1}, Lcom/termux/app/ux/UxSigninStore;->env(Ljava/lang/ProcessBuilder;)V

    .line 395
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 396
    nop

    .line 397
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/termux/app/ux/UxSigninStore$2;

    invoke-direct {v2, p2, p3, p0}, Lcom/termux/app/ux/UxSigninStore$2;-><init>(JLjava/lang/Process;)V

    const-string p2, "ux-signin-watchdog"

    invoke-direct {v1, v2, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 406
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 407
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 409
    new-instance p2, Ljava/io/BufferedReader;

    new-instance p3, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-direct {p3, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {p2, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 411
    :cond_2
    :goto_1
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 412
    if-eqz p1, :cond_2

    .line 413
    invoke-interface {p1, p3}, Lcom/termux/app/ux/UxSigninStore$Sink;->line(Ljava/lang/String;)V

    goto :goto_1

    .line 416
    :cond_3
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V

    .line 417
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p2

    .line 418
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 419
    return p2

    .line 420
    :catchall_0
    move-exception p2

    .line 421
    if-eqz p1, :cond_4

    .line 422
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u542f\u52a8\u5931\u8d25\uff1a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/termux/app/ux/UxSigninStore$Sink;->line(Ljava/lang/String;)V

    .line 424
    :cond_4
    if-eqz p0, :cond_5

    .line 425
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V

    .line 427
    :cond_5
    const/4 p0, -0x1

    return p0
.end method

.method public static schedule()Ljava/lang/String;
    .locals 5

    .line 193
    const-string v0, " "

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/data/com.termux/files/home/.signin/schedule"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/termux/app/ux/UxSigninStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 194
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 195
    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 198
    :cond_0
    goto :goto_0

    .line 197
    :catchall_0
    move-exception v2

    .line 200
    :goto_0
    :try_start_1
    const-string v2, "/data/data/com.termux/files/usr/bin/bash"

    const-string v3, "-c"

    const-string v4, "crontab -l 2>/dev/null | grep -v \'^#\' | grep -v \'^$\' | head -1"

    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x4e20

    invoke-static {v3, v4, v2}, Lcom/termux/app/ux/UxSigninStore;->exec(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 203
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 204
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 205
    const-string v3, "\\s+"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 206
    array-length v3, v2

    const/4 v4, 0x5

    if-lt v3, v4, :cond_1

    .line 207
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v2, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v3, v2, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x2

    aget-object v3, v2, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x3

    aget-object v3, v2, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x4

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v0

    .line 211
    :cond_1
    goto :goto_1

    .line 210
    :catchall_1
    move-exception v0

    .line 212
    :goto_1
    const-string v0, "10 8 * * *"

    return-object v0
.end method

.method public static setDisabled(Ljava/lang/String;Z)V
    .locals 6

    .line 337
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".py"

    const-string v3, ".py.off"

    if-eqz p1, :cond_0

    move-object v4, v2

    goto :goto_0

    :cond_0
    move-object v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "/data/data/com.termux/files/home/.signin/tasks"

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    new-instance v1, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p1, :cond_1

    move-object v2, v3

    :cond_1
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 340
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 342
    :cond_2
    return-void
.end method

.method public static tail(Ljava/io/File;I)Ljava/lang/String;
    .locals 8

    .line 511
    const-string v0, ""

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 515
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 516
    int-to-long v3, p1

    sub-long v3, v1, v3

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 517
    new-instance p1, Ljava/io/RandomAccessFile;

    const-string v7, "r"

    invoke-direct {p1, p0, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 518
    invoke-virtual {p1, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 519
    sub-long/2addr v1, v3

    long-to-int p0, v1

    new-array p0, p0, [B

    .line 520
    invoke-virtual {p1, p0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 521
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V

    .line 522
    new-instance p1, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p1, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 523
    cmp-long p0, v3, v5

    if-lez p0, :cond_1

    .line 524
    const/16 p0, 0xa

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    .line 525
    if-ltz p0, :cond_1

    .line 526
    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 529
    :cond_1
    return-object p1

    .line 530
    :catchall_0
    move-exception p0

    .line 531
    return-object v0

    .line 512
    :cond_2
    :goto_0
    return-object v0
.end method

.method public static tasks()[Lcom/termux/app/ux/UxSigninStore$Task;
    .locals 8

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 149
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/home/.signin/tasks"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 151
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 152
    new-array v0, v2, [Lcom/termux/app/ux/UxSigninStore$Task;

    return-object v0

    .line 154
    :cond_0
    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v5, v1, v4

    .line 155
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 156
    new-instance v6, Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-direct {v6}, Lcom/termux/app/ux/UxSigninStore$Task;-><init>()V

    .line 157
    const-string v7, ".py"

    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 158
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x3

    invoke-virtual {v5, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    goto :goto_1

    .line 159
    :cond_1
    const-string v7, ".py.off"

    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 160
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x7

    invoke-virtual {v5, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    .line 161
    const/4 v5, 0x1

    iput-boolean v5, v6, Lcom/termux/app/ux/UxSigninStore$Task;->disabled:Z

    .line 166
    :goto_1
    iget-object v5, v6, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    const-string v7, "_"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, v6, Lcom/termux/app/ux/UxSigninStore$Task;->name:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 167
    goto :goto_2

    .line 169
    :cond_2
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 171
    :cond_4
    new-array v1, v2, [Lcom/termux/app/ux/UxSigninStore$Task;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/termux/app/ux/UxSigninStore$Task;

    .line 172
    new-instance v1, Lcom/termux/app/ux/UxSigninStore$1;

    invoke-direct {v1}, Lcom/termux/app/ux/UxSigninStore$1;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 178
    return-object v0
.end method

.method public static today()Ljava/lang/String;
    .locals 8

    .line 664
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 665
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 666
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v5

    add-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x5

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v3, v6, v7

    aput-object v5, v6, v2

    aput-object v0, v6, v4

    .line 665
    const-string v0, "%04d-%02d-%02d"

    invoke-static {v1, v0, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static todayLogPath()Ljava/lang/String;
    .locals 2

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/data/data/com.termux/files/home/.signin/logs/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/termux/app/ux/UxSigninStore;->today()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".log"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static validCron(Ljava/lang/String;)Z
    .locals 8

    .line 311
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 312
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    .line 313
    return v1

    .line 315
    :cond_0
    new-array v0, v2, [[I

    const/16 v3, 0x3b

    filled-new-array {v1, v3}, [I

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v3, 0x17

    filled-new-array {v1, v3}, [I

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v0, v4

    const/16 v3, 0x1f

    filled-new-array {v4, v3}, [I

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v0, v5

    const/16 v3, 0xc

    filled-new-array {v4, v3}, [I

    move-result-object v3

    const/4 v5, 0x3

    aput-object v3, v0, v5

    const/4 v3, 0x7

    filled-new-array {v1, v3}, [I

    move-result-object v3

    const/4 v5, 0x4

    aput-object v3, v0, v5

    .line 316
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    .line 317
    aget-object v5, p0, v3

    aget-object v6, v0, v3

    aget v6, v6, v1

    aget-object v7, v0, v3

    aget v7, v7, v4

    invoke-static {v5, v6, v7}, Lcom/termux/app/ux/UxSigninStore;->fieldOk(Ljava/lang/String;II)Z

    move-result v5

    if-nez v5, :cond_1

    .line 318
    return v1

    .line 316
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 321
    :cond_2
    return v4
.end method

.method public static write(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 500
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 501
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    .line 502
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 504
    :cond_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 505
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 506
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 507
    return-void
.end method
