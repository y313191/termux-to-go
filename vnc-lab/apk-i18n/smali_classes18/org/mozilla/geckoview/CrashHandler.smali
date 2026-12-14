.class public Lorg/mozilla/geckoview/CrashHandler;
.super Ljava/lang/Object;
.source "CrashHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static final DEFAULT_SERVER_URL:Ljava/lang/String; = "https://crash-reports.mozilla.com/submit?id=%1$s&version=%2$s&buildid=%3$s"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoCrashHandler"

.field private static final MAIN_THREAD:Ljava/lang/Thread;


# instance fields
.field private final mAppContext:Landroid/content/Context;

.field private mCrashing:Z

.field private final mHandlerService:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandlerThread:Ljava/lang/Thread;

.field private mUnregistered:Z

.field private final systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->mAppContext:Landroid/content/Context;

    .line 120
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    .line 121
    iput-object p2, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    .line 122
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 123
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 124
    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 106
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 107
    return-void
.end method

.method public constructor <init>(Ljava/lang/Thread;Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iput-object p2, p0, Lorg/mozilla/geckoview/CrashHandler;->mAppContext:Landroid/content/Context;

    .line 149
    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    .line 150
    iput-object p3, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    .line 151
    invoke-virtual {p1}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 152
    invoke-virtual {p1, p0}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 153
    return-void
.end method

.method public constructor <init>(Ljava/lang/Thread;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 133
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Ljava/lang/Thread;Landroid/content/Context;Ljava/lang/Class;)V

    .line 134
    return-void
.end method

.method public static createDefaultCrashHandler(Landroid/content/Context;)Lorg/mozilla/geckoview/CrashHandler;
    .locals 2

    .line 594
    new-instance v0, Lorg/mozilla/geckoview/CrashHandler$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/CrashHandler$1;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-object v0
.end method

.method private static getCrashTime()J
    .locals 4

    .line 206
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 87
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 88
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 89
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 90
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 91
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getJavaPackageName()Ljava/lang/String;
    .locals 1

    .line 219
    const-class v0, Lorg/mozilla/geckoview/CrashHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getProcessName()Ljava/lang/String;
    .locals 6

    .line 225
    :try_start_0
    new-instance v0, Ljava/io/FileReader;

    const-string v1, "/proc/self/cmdline"

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    .line 226
    const/16 v1, 0x40

    new-array v2, v1, [C
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 228
    :try_start_1
    invoke-virtual {v0, v2}, Ljava/io/FileReader;->read([C)I

    move-result v3

    if-lez v3, :cond_1

    .line 230
    filled-new-array {v2}, [[C

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 231
    new-instance v5, Ljava/lang/String;

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-direct {v5, v2, v4, v1}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 234
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 231
    return-object v1

    .line 234
    :cond_1
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 235
    nop

    .line 237
    goto :goto_1

    .line 234
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 235
    throw v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 236
    :catch_0
    move-exception v0

    .line 239
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getRootException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 2

    .line 70
    nop

    .line 71
    move-object v0, p0

    :goto_0
    if-eqz p0, :cond_0

    .line 72
    nop

    .line 71
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    move-object v1, v0

    move-object v0, p0

    move-object p0, v1

    goto :goto_0

    .line 75
    :cond_0
    return-object v0
.end method

.method private static getStartupTime()J
    .locals 4

    .line 211
    new-instance v0, Ljava/io/File;

    const-string v1, "/proc/self/cmdline"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 212
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 213
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getCrashTime()J

    move-result-wide v0

    return-wide v0

    .line 215
    :cond_0
    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method private static launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 391
    move-object/from16 v0, p1

    move-object/from16 v1, p7

    const-string v2, "remoteType"

    const/4 v3, 0x1

    const-string v4, "Error launching crash reporter"

    const-string v6, "GeckoCrashHandler"

    if-eqz v0, :cond_1

    .line 392
    :try_start_0
    new-instance v7, Landroid/content/Intent;

    const-string v8, "org.mozilla.gecko.ACTION_CRASHED"

    const/4 v9, 0x0

    move-object/from16 v10, p0

    invoke-direct {v7, v8, v9, v0, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    .line 394
    const-string v8, "minidumpPath"

    move-object/from16 v15, p3

    invoke-virtual {v7, v8, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 395
    const-string v8, "extrasPath"

    move-object/from16 v14, p4

    invoke-virtual {v7, v8, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 396
    const-string v8, "processVisibility"

    move-object/from16 v13, p5

    invoke-virtual {v7, v8, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 397
    const-string v8, "processType"

    move-object/from16 v12, p6

    invoke-virtual {v7, v8, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 398
    if-eqz v1, :cond_0

    .line 399
    invoke-virtual {v7, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 401
    :cond_0
    invoke-virtual {v0, v7}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 402
    return v3

    .line 405
    :cond_1
    move-object/from16 v10, p0

    move-object/from16 v15, p3

    move-object/from16 v14, p4

    move-object/from16 v13, p5

    move-object/from16 v12, p6

    new-instance v0, Ljava/util/ArrayList;

    const-string v9, "/system/bin/am"

    const-string v7, "start-foreground-service"

    const-string v11, "--user"

    const-string v8, "-3"

    const-string v16, "-a"

    const-string v17, "org.mozilla.gecko.ACTION_CRASHED"

    const-string v18, "-n"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v5, 0x2f

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 415
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "--es"

    const-string v19, "minidumpPath"

    const-string v20, "--es"

    const-string v21, "extrasPath"

    const-string v23, "--es"

    const-string v24, "processVisibility"

    const-string v26, "--es"

    const-string v27, "processType"

    move-object v10, v7

    move-object v12, v8

    move-object/from16 v13, v16

    move-object/from16 v14, v17

    move-object/from16 v15, v18

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v18, v19

    move-object/from16 v19, p3

    move-object/from16 v22, p4

    move-object/from16 v25, p5

    move-object/from16 v28, p6

    filled-new-array/range {v9 .. v28}, [Ljava/lang/String;

    move-result-object v3

    .line 407
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 428
    if-eqz v1, :cond_2

    .line 429
    const-string v3, "--es"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 430
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 431
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 434
    :cond_2
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 435
    invoke-virtual {v1, v0}, Ljava/lang/ProcessBuilder;->command(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 451
    goto :goto_0

    .line 448
    :catch_0
    move-exception v0

    .line 449
    const-string v1, "Interrupted while waiting to launch crash reporter"

    invoke-static {v6, v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 452
    :goto_0
    const/4 v1, 0x1

    return v1

    .line 440
    :catch_1
    move-exception v0

    .line 441
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_3

    instance-of v1, v0, Landroid/app/ForegroundServiceStartNotAllowedException;

    if-eqz v1, :cond_3

    .line 443
    invoke-static {v6, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 444
    const/4 v1, 0x0

    return v1

    .line 446
    :cond_3
    throw v0

    .line 436
    :catch_2
    move-exception v0

    .line 437
    invoke-static {v6, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 438
    const/4 v1, 0x0

    return v1
.end method

.method static launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Lorg/mozilla/gecko/util/GeckoBundle;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/content/Context;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")Z"
        }
    .end annotation

    .line 458
    nop

    .line 461
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 462
    const-string v0, "minidumpPath"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 463
    const-string v0, "extrasPath"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 464
    const-string v0, "processVisibility"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 465
    const-string v0, "processType"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 466
    const-string v0, "remoteType"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 458
    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static logException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 5

    .line 184
    const-string v0, "GeckoCrashHandler"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ">>> REPORTING UNCAUGHT EXCEPTION FROM THREAD "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 187
    invoke-static {p0}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 189
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 193
    sget-object p1, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    if-eq p1, p0, :cond_0

    .line 194
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Main thread ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->getThreadId(Ljava/lang/Thread;)J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") stack:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    sget-object p0, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p0, v1

    .line 196
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "    "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 202
    :cond_0
    goto :goto_1

    .line 199
    :catchall_0
    move-exception p0

    .line 203
    :goto_1
    return-void
.end method

.method private static normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 332
    if-nez p0, :cond_0

    .line 333
    const-string p0, ""

    return-object p0

    .line 335
    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static terminateProcess()V
    .locals 1

    .line 97
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 98
    return-void
.end method


# virtual methods
.method public getAppContext()Landroid/content/Context;
    .locals 1

    .line 269
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mAppContext:Landroid/content/Context;

    return-object v0
.end method

.method public getAppPackageName()Ljava/lang/String;
    .locals 1

    .line 249
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object v0

    .line 251
    if-eqz v0, :cond_0

    .line 252
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 256
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getProcessName()Ljava/lang/String;

    move-result-object v0

    .line 257
    if-eqz v0, :cond_1

    .line 258
    return-object v0

    .line 262
    :cond_1
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getJavaPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCrashDump(Ljava/lang/Thread;Ljava/lang/Throwable;)[B
    .locals 0

    .line 326
    const/4 p1, 0x0

    new-array p1, p1, [B

    return-object p1
.end method

.method public getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;
    .locals 6

    .line 282
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object p1

    .line 283
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 284
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppPackageName()Ljava/lang/String;

    move-result-object v1

    .line 286
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->CrashTime:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getCrashTime()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 287
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->StartupTime:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getStartupTime()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 288
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_ProcessName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_PackageName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getAppNotes()Ljava/lang/String;

    move-result-object v2

    .line 292
    if-eqz v2, :cond_0

    .line 293
    sget-object v3, Lorg/mozilla/geckoview/CrashReport$Annotation;->Notes:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    :cond_0
    if-eqz p1, :cond_1

    .line 297
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 299
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 300
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->BuildID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 303
    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    .line 304
    invoke-static {p1}, Landroidx/core/content/pm/PackageInfoCompat;->getLongVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 302
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 305
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->InstallTime:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 306
    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 305
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 309
    goto :goto_0

    .line 307
    :catch_0
    move-exception p1

    .line 308
    const-string v1, "GeckoCrashHandler"

    const-string v2, "Error getting package info"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 312
    :cond_1
    :goto_0
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->JavaStackTrace:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lorg/mozilla/geckoview/CrashHandler;->getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    return-object v0
.end method

.method public getServerUrl(Landroid/os/Bundle;)Ljava/lang/String;
    .locals 3

    .line 347
    sget-object v0, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 349
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/CrashHandler;->normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 350
    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/geckoview/CrashHandler;->normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->BuildID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 351
    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/CrashHandler;->normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 347
    const-string v0, "https://crash-reports.mozilla.com/submit?id=%1$s&version=%2$s&buildid=%3$s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public launchCrashReporter(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8

    .line 364
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    if-nez v0, :cond_0

    .line 365
    const-string p1, "GeckoCrashHandler"

    const-string p2, "No crash handler service defined, unable to report crash"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    const/4 p1, 0x0

    return p1

    .line 369
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    .line 371
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object v1

    .line 372
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppPackageName()Ljava/lang/String;

    move-result-object v2

    .line 369
    const-string v5, "MAIN"

    const-string v6, "main"

    const/4 v7, 0x0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v0 .. v7}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 7

    .line 479
    const-string v0, "GeckoCrashHandler"

    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object v1

    .line 480
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    .line 484
    if-eqz v1, :cond_0

    .line 485
    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    goto :goto_0

    .line 487
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/data/data/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/cache"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 490
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 491
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 492
    return v4

    .line 495
    :cond_1
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".dmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 496
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ".extra"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 501
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashDump(Ljava/lang/Thread;Ljava/lang/Throwable;)[B

    move-result-object v1

    .line 502
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 504
    :try_start_1
    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 506
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 507
    nop

    .line 512
    nop

    .line 517
    :try_start_3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;

    move-result-object p1

    .line 518
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/CrashHandler;->getServerUrl(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p2

    .line 519
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->ServerURL:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 522
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 524
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 525
    invoke-virtual {p2, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 526
    goto :goto_1

    .line 528
    :cond_2
    new-instance p1, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    .line 530
    :try_start_4
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 532
    :try_start_5
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    .line 533
    nop

    .line 537
    nop

    .line 539
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 532
    :catchall_0
    move-exception p2

    :try_start_6
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V

    .line 533
    throw p2
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    .line 534
    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 535
    :goto_2
    const-string p2, "Error writing extra file"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 536
    return v4

    .line 506
    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 507
    throw p1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    .line 509
    :catch_2
    move-exception p1

    .line 510
    const-string p2, "Error writing minidump file"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 511
    return v4
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    .line 550
    iget-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mCrashing:Z

    if-eqz v0, :cond_0

    .line 552
    return-void

    .line 555
    :cond_0
    nop

    .line 556
    if-nez p1, :cond_1

    .line 558
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    .line 562
    :cond_1
    nop

    .line 563
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mUnregistered:Z

    if-nez v0, :cond_2

    .line 566
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mCrashing:Z

    .line 567
    invoke-static {p2}, Lorg/mozilla/geckoview/CrashHandler;->getRootException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p2

    .line 568
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->logException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 570
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 581
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->terminateProcess()V

    .line 572
    return-void

    .line 576
    :cond_2
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_3

    .line 578
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 581
    :cond_3
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->terminateProcess()V

    .line 582
    nop

    .line 583
    return-void

    .line 581
    :catchall_0
    move-exception p1

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->terminateProcess()V

    .line 582
    throw p1
.end method

.method public unregister()V
    .locals 2

    .line 158
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mUnregistered:Z

    .line 164
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-ne v0, p0, :cond_1

    .line 166
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    iget-object v1, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    goto :goto_0

    .line 169
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-ne v0, p0, :cond_1

    .line 170
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 173
    :cond_1
    :goto_0
    return-void
.end method
