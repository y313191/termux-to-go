.class final Lcom/termux/app/TermuxInstaller;
.super Ljava/lang/Object;
.source "TermuxInstaller.java"


# static fields
.field private static final BOOTSTRAP_SECOND_STAGE_DIR:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/termux/termux-bootstrap/second-stage"

.field private static final BOOTSTRAP_SECOND_STAGE_LOCK:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/termux/termux-bootstrap/second-stage/termux-bootstrap-second-stage.sh.lock"

.field private static final BOOTSTRAP_SECOND_STAGE_SCRIPT:Ljava/lang/String; = "/data/data/com.termux/files/usr/etc/termux/termux-bootstrap/second-stage/termux-bootstrap-second-stage.sh"

.field private static final LOG_TAG:Ljava/lang/String; = "TermuxInstaller"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/io/File;)Lcom/termux/shared/errors/Error;
    .locals 1
    .param p0, "x0"    # Ljava/io/File;

    .line 61
    invoke-static {p0}, Lcom/termux/app/TermuxInstaller;->ensureDirectoryExists(Ljava/io/File;)Lcom/termux/shared/errors/Error;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()V
    .locals 0

    .line 61
    invoke-static {}, Lcom/termux/app/TermuxInstaller;->runBootstrapSecondStage()V

    return-void
.end method

.method private static ensureDirectoryExists(Ljava/io/File;)Lcom/termux/shared/errors/Error;
    .locals 1
    .param p0, "directory"    # Ljava/io/File;

    .line 402
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/shared/file/FileUtils;->createDirectoryFile(Ljava/lang/String;)Lcom/termux/shared/errors/Error;

    move-result-object v0

    return-object v0
.end method

.method public static native getZip()[B
.end method

.method private static isSymlink(Ljava/io/File;)Z
    .locals 2
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 493
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v0

    iget v0, v0, Landroid/system/StructStat;->st_mode:I

    sget v1, Landroid/system/OsConstants;->S_IFLNK:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$showBootstrapErrorDialog$0(Landroid/app/Activity;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 279
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 280
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 281
    return-void
.end method

.method static synthetic lambda$showBootstrapErrorDialog$1(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "whenDone"    # Ljava/lang/Runnable;
    .param p2, "dialog"    # Landroid/content/DialogInterface;
    .param p3, "which"    # I

    .line 283
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 284
    const-string v0, "/data/data/com.termux/files/usr"

    const/4 v1, 0x1

    const-string v2, "termux prefix directory"

    invoke-static {v2, v0, v1}, Lcom/termux/shared/file/FileUtils;->deleteFile(Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/shared/errors/Error;

    .line 285
    invoke-static {p0, p1}, Lcom/termux/app/TermuxInstaller;->setupBootstrapIfNeeded(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 286
    return-void
.end method

.method static synthetic lambda$showBootstrapErrorDialog$2(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 3
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "whenDone"    # Ljava/lang/Runnable;

    .line 277
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/termux/R$string;->bootstrap_error_title:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->bootstrap_error_body:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->bootstrap_error_abort:I

    new-instance v2, Lcom/termux/app/TermuxInstaller$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/termux/app/TermuxInstaller$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    .line 278
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->bootstrap_error_try_again:I

    new-instance v2, Lcom/termux/app/TermuxInstaller$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/termux/app/TermuxInstaller$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 282
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 286
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_0

    .line 289
    goto :goto_0

    .line 287
    :catch_0
    move-exception v0

    .line 290
    :goto_0
    return-void
.end method

.method public static loadZipBytes()[B
    .locals 1

    .line 498
    const-string v0, "termux-bootstrap"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 499
    invoke-static {}, Lcom/termux/app/TermuxInstaller;->getZip()[B

    move-result-object v0

    return-object v0
.end method

.method private static runBootstrapSecondStage()V
    .locals 11

    .line 420
    const-string v0, "/data/data/com.termux/files/usr"

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/data/com.termux/files/usr/etc/termux/termux-bootstrap/second-stage/termux-bootstrap-second-stage.sh"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 421
    .local v1, "script":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    const-string v3, "TermuxInstaller"

    if-nez v2, :cond_0

    .line 422
    const-string v0, "Bootstrap second stage script not found at \"/data/data/com.termux/files/usr/etc/termux/termux-bootstrap/second-stage/termux-bootstrap-second-stage.sh\", skipping."

    invoke-static {v3, v0}, Lcom/termux/shared/logger/Logger;->logWarn(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    return-void

    .line 430
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x1c0

    invoke-static {v2, v4}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 433
    goto :goto_0

    .line 431
    :catch_0
    move-exception v2

    .line 432
    .local v2, "e":Ljava/lang/Exception;
    const-string v4, "Failed to make bootstrap second stage script executable"

    invoke-static {v3, v4, v2}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 438
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    new-instance v2, Ljava/io/File;

    const-string v4, "/data/data/com.termux/files/usr/etc/termux/termux-bootstrap/second-stage/termux-bootstrap-second-stage.sh.lock"

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 440
    .local v2, "lock":Ljava/io/File;
    :try_start_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v2}, Lcom/termux/app/TermuxInstaller;->isSymlink(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 446
    :cond_1
    goto :goto_2

    .line 441
    :cond_2
    :goto_1
    const-string v4, "Bootstrap second stage already marked as done, nothing to run."

    invoke-static {v3, v4}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 442
    return-void

    .line 444
    :catch_1
    move-exception v4

    .line 449
    :goto_2
    :try_start_2
    new-instance v4, Ljava/lang/ProcessBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 450
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    const-string v6, "/"

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 451
    invoke-virtual {v4, v5}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v4

    .line 456
    .local v4, "builder":Ljava/lang/ProcessBuilder;
    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v5

    .line 457
    .local v5, "env":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v6, "PATH"

    const-string v7, "/data/data/com.termux/files/usr/bin:/system/bin:/system/xbin"

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    const-string v6, "HOME"

    const-string v7, "/data/data/com.termux/files/home"

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    const-string v6, "TMPDIR"

    const-string v7, "/data/data/com.termux/files/usr/tmp"

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    const-string v6, "PREFIX"

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    const-string v6, "LD_LIBRARY_PATH"

    const-string v7, "/data/data/com.termux/files/usr/lib"

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    const-string v6, "TERMUX_PREFIX"

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 465
    .local v0, "process":Ljava/lang/Process;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 466
    .local v6, "output":Ljava/lang/StringBuilder;
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v7, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 468
    .local v7, "reader":Ljava/io/BufferedReader;
    :goto_3
    :try_start_3
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    move-object v9, v8

    .local v9, "line":Ljava/lang/String;
    if-eqz v8, :cond_3

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v10, 0xa

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    .line 469
    .end local v9    # "line":Ljava/lang/String;
    :cond_3
    :try_start_4
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V

    .line 470
    .end local v7    # "reader":Ljava/io/BufferedReader;
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v7

    .line 471
    .local v7, "exitCode":I
    if-nez v7, :cond_4

    .line 472
    const-string v8, "Bootstrap second stage completed successfully."

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 474
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Bootstrap second stage exited with code "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ":\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lcom/termux/shared/logger/Logger;->logWarn(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 478
    .end local v0    # "process":Ljava/lang/Process;
    .end local v4    # "builder":Ljava/lang/ProcessBuilder;
    .end local v5    # "env":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v6    # "output":Ljava/lang/StringBuilder;
    .end local v7    # "exitCode":I
    :goto_4
    goto :goto_6

    .line 466
    .restart local v0    # "process":Ljava/lang/Process;
    .restart local v4    # "builder":Ljava/lang/ProcessBuilder;
    .restart local v5    # "env":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v6    # "output":Ljava/lang/StringBuilder;
    .local v7, "reader":Ljava/io/BufferedReader;
    :catchall_0
    move-exception v8

    :try_start_5
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v9

    :try_start_6
    invoke-virtual {v8, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v1    # "script":Ljava/io/File;
    .end local v2    # "lock":Ljava/io/File;
    :goto_5
    throw v8
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .line 476
    .end local v0    # "process":Ljava/lang/Process;
    .end local v4    # "builder":Ljava/lang/ProcessBuilder;
    .end local v5    # "env":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v6    # "output":Ljava/lang/StringBuilder;
    .end local v7    # "reader":Ljava/io/BufferedReader;
    .restart local v1    # "script":Ljava/io/File;
    .restart local v2    # "lock":Ljava/io/File;
    :catch_2
    move-exception v0

    .line 477
    .local v0, "e":Ljava/lang/Exception;
    const-string v4, "Failed to run bootstrap second stage"

    invoke-static {v3, v4, v0}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 483
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_6
    :try_start_7
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {v2}, Lcom/termux/app/TermuxInstaller;->isSymlink(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 484
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/system/Os;->symlink(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 488
    :cond_5
    goto :goto_7

    .line 486
    :catch_3
    move-exception v0

    .line 487
    .restart local v0    # "e":Ljava/lang/Exception;
    const-string v4, "Failed to create bootstrap second stage lock"

    invoke-static {v3, v4, v0}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 489
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_7
    return-void
.end method

.method private static sendBootstrapCrashReportNotification(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 11
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "message"    # Ljava/lang/String;

    .line 294
    const-string v0, "Termux Bootstrap Error"

    .line 298
    .local v0, "title":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "## Termux Bootstrap Error\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 300
    invoke-static {p0}, Lcom/termux/shared/termux/TermuxUtils;->getTermuxDebugMarkdownString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v9, Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;->TERMUX_AND_PLUGIN_PACKAGES:Lcom/termux/shared/termux/TermuxUtils$AppInfoMode;

    .line 298
    const-string v3, "TermuxInstaller"

    const-string v4, "Termux Bootstrap Error"

    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v10, 0x1

    move-object v2, p0

    .end local p0    # "activity":Landroid/app/Activity;
    .local v2, "activity":Landroid/app/Activity;
    invoke-static/range {v2 .. v10}, Lcom/termux/shared/termux/crash/TermuxCrashUtils;->sendCrashReportNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/String;ZZLcom/termux/shared/termux/TermuxUtils$AppInfoMode;Z)V

    .line 302
    return-void
.end method

.method static setupBootstrapIfNeeded(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 11
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "whenDone"    # Ljava/lang/Runnable;

    .line 72
    const/4 v0, 0x1

    invoke-static {p0, v0, v0}, Lcom/termux/shared/termux/file/TermuxFileUtils;->isTermuxFilesDirectoryAccessible(Landroid/content/Context;ZZ)Lcom/termux/shared/errors/Error;

    move-result-object v1

    .line 73
    .local v1, "filesDirectoryAccessibleError":Lcom/termux/shared/errors/Error;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 77
    .local v3, "isFilesDirectoryAccessible":Z
    :goto_0
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    const-string v6, "/data/data/com.termux/files/usr"

    const-string v7, "TermuxInstaller"

    if-lt v4, v5, :cond_1

    invoke-static {p0}, Lcom/termux/shared/android/PackageUtils;->isCurrentUserThePrimaryUser(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 78
    sget v4, Lcom/termux/R$string;->bootstrap_error_not_primary_user_message:I

    .line 79
    invoke-static {v6, v2}, Lcom/termux/shared/markdown/MarkdownUtils;->getMarkdownCodeForString(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v5, v0, v2

    .line 78
    invoke-virtual {p0, v4, v0}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 80
    .local v0, "bootstrapErrorMessage":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isFilesDirectoryAccessible: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-static {v7, v0}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    invoke-static {p0, v0}, Lcom/termux/app/TermuxInstaller;->sendBootstrapCrashReportNotification(Landroid/app/Activity;Ljava/lang/String;)V

    .line 83
    sget v2, Lcom/termux/R$string;->bootstrap_error_title:I

    .line 84
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 83
    invoke-static {p0, v2, v0}, Lcom/termux/shared/interact/MessageDialogUtils;->exitAppWithErrorMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    return-void

    .line 89
    .end local v0    # "bootstrapErrorMessage":Ljava/lang/String;
    :cond_1
    const/4 v4, 0x0

    if-nez v3, :cond_3

    .line 90
    invoke-static {v1}, Lcom/termux/shared/errors/Error;->getMinimalErrorString(Lcom/termux/shared/errors/Error;)Ljava/lang/String;

    move-result-object v5

    .line 92
    .local v5, "bootstrapErrorMessage":Ljava/lang/String;
    invoke-static {p0}, Lcom/termux/shared/android/PackageUtils;->isAppInstalledOnExternalStorage(Landroid/content/Context;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 93
    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    const-string v9, "^/data/user/0/"

    const-string v10, "/data/data/"

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "/data/data/com.termux/files"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 94
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget v9, Lcom/termux/R$string;->bootstrap_error_installed_on_portable_sd:I

    .line 95
    invoke-static {v6, v2}, Lcom/termux/shared/markdown/MarkdownUtils;->getMarkdownCodeForString(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v6, v0, v2

    .line 94
    invoke-virtual {p0, v9, v0}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 98
    :cond_2
    invoke-static {v7, v5}, Lcom/termux/shared/logger/Logger;->logError(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-static {p0, v5}, Lcom/termux/app/TermuxInstaller;->sendBootstrapCrashReportNotification(Landroid/app/Activity;Ljava/lang/String;)V

    .line 100
    sget v0, Lcom/termux/R$string;->bootstrap_error_title:I

    .line 101
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-static {p0, v0, v5, v4}, Lcom/termux/shared/interact/MessageDialogUtils;->showMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnDismissListener;)V

    .line 103
    return-void

    .line 107
    .end local v5    # "bootstrapErrorMessage":Ljava/lang/String;
    :cond_3
    invoke-static {v6, v0}, Lcom/termux/shared/file/FileUtils;->directoryFileExists(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 108
    invoke-static {}, Lcom/termux/shared/termux/file/TermuxFileUtils;->isTermuxPrefixDirectoryEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 109
    const-string v5, "The termux prefix directory \"/data/data/com.termux/files/usr\" exists but is empty or only contains specific unimportant files."

    invoke-static {v7, v5}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 111
    :cond_4
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 112
    return-void

    .line 114
    :cond_5
    invoke-static {v6, v2}, Lcom/termux/shared/file/FileUtils;->fileExists(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 115
    const-string v5, "The termux prefix directory \"/data/data/com.termux/files/usr\" does not exist but another file exists at its destination."

    invoke-static {v7, v5}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_6
    :goto_1
    sget v5, Lcom/termux/R$string;->bootstrap_installer_body:I

    invoke-virtual {p0, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v4, v5, v0, v2}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    .line 119
    .local v0, "progress":Landroid/app/ProgressDialog;
    new-instance v2, Lcom/termux/app/TermuxInstaller$1;

    invoke-direct {v2, p0, p1, v0}, Lcom/termux/app/TermuxInstaller$1;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V

    .line 266
    invoke-virtual {v2}, Lcom/termux/app/TermuxInstaller$1;->start()V

    .line 267
    return-void
.end method

.method static setupStorageSymlinks(Landroid/content/Context;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .line 305
    const-string v0, "termux-storage"

    .line 306
    .local v0, "LOG_TAG":Ljava/lang/String;
    const-string v1, "Termux Setup Storage Error"

    .line 308
    .local v1, "title":Ljava/lang/String;
    const-string v2, "termux-storage"

    const-string v3, "Setting up storage symlinks."

    invoke-static {v2, v3}, Lcom/termux/shared/logger/Logger;->logInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    new-instance v2, Lcom/termux/app/TermuxInstaller$2;

    invoke-direct {v2, p0}, Lcom/termux/app/TermuxInstaller$2;-><init>(Landroid/content/Context;)V

    .line 398
    invoke-virtual {v2}, Lcom/termux/app/TermuxInstaller$2;->start()V

    .line 399
    return-void
.end method

.method public static showBootstrapErrorDialog(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 2
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "whenDone"    # Ljava/lang/Runnable;
    .param p2, "message"    # Ljava/lang/String;

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bootstrap Error:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TermuxInstaller"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logErrorExtended(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    invoke-static {p0, p2}, Lcom/termux/app/TermuxInstaller;->sendBootstrapCrashReportNotification(Landroid/app/Activity;Ljava/lang/String;)V

    .line 275
    new-instance v0, Lcom/termux/app/TermuxInstaller$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/termux/app/TermuxInstaller$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 291
    return-void
.end method
