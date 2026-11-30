.class public Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;
.super Lcom/termux/shared/termux/terminal/TermuxTerminalSessionClientBase;
.source "TermuxTerminalSessionActivityClient.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "TermuxTerminalSessionActivityClient"

.field private static final MAX_SESSIONS:I = 0x8


# instance fields
.field private final mActivity:Lcom/termux/app/TermuxActivity;

.field private mBellSoundId:I

.field private mBellSoundPool:Landroid/media/SoundPool;


# direct methods
.method public constructor <init>(Lcom/termux/app/TermuxActivity;)V
    .locals 0
    .param p1, "activity"    # Lcom/termux/app/TermuxActivity;

    .line 53
    invoke-direct {p0}, Lcom/termux/shared/termux/terminal/TermuxTerminalSessionClientBase;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    .line 55
    return-void
.end method

.method private getCurrentStoredSession()Lcom/termux/terminal/TerminalSession;
    .locals 3

    .line 420
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->getCurrentSession()Ljava/lang/String;

    move-result-object v0

    .line 423
    .local v0, "sessionHandle":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 424
    return-object v1

    .line 427
    :cond_0
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v2

    .line 428
    .local v2, "service":Lcom/termux/app/TermuxService;
    if-nez v2, :cond_1

    return-object v1

    .line 430
    :cond_1
    invoke-virtual {v2, v0}, Lcom/termux/app/TermuxService;->getTerminalSessionForHandle(Ljava/lang/String;)Lcom/termux/terminal/TerminalSession;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$checkAndScrollToSession$1(Landroid/widget/ListView;I)V
    .locals 0
    .param p0, "termuxSessionsListView"    # Landroid/widget/ListView;
    .param p1, "indexOfSession"    # I

    .line 470
    invoke-virtual {p0, p1}, Landroid/widget/ListView;->smoothScrollToPosition(I)V

    return-void
.end method

.method private declared-synchronized loadBellSoundPool()V
    .locals 4

    monitor-enter p0

    .line 268
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;

    if-nez v0, :cond_0

    .line 269
    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v0

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 270
    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    .line 271
    const/16 v3, 0xd

    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    .line 269
    invoke-virtual {v0, v2}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v0

    .line 271
    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 274
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;

    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/shared/R$raw;->bell:I

    invoke-virtual {v0, v2, v3, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    iput v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundId:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 278
    goto :goto_0

    .line 275
    .end local p0    # "this":Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;
    :catch_0
    move-exception v0

    .line 277
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v1, "TermuxTerminalSessionActivityClient"

    const-string v2, "Failed to load bell sound pool"

    invoke-static {v1, v2, v0}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 280
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 267
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method private declared-synchronized releaseBellSoundPool()V
    .locals 1

    monitor-enter p0

    .line 284
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    .line 285
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V

    .line 286
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    .end local p0    # "this":Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;
    :cond_0
    monitor-exit p0

    return-void

    .line 283
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private renameSession(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 3
    .param p1, "sessionToRename"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "text"    # Ljava/lang/String;

    .line 354
    if-nez p1, :cond_0

    return-void

    .line 355
    :cond_0
    iput-object p2, p1, Lcom/termux/terminal/TerminalSession;->mSessionName:Ljava/lang/String;

    .line 356
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 357
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-eqz v0, :cond_1

    .line 358
    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->getTermuxSessionForTerminalSession(Lcom/termux/terminal/TerminalSession;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v1

    .line 359
    .local v1, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v1, :cond_1

    .line 360
    invoke-virtual {v1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getExecutionCommand()Lcom/termux/shared/shell/command/ExecutionCommand;

    move-result-object v2

    iput-object p2, v2, Lcom/termux/shared/shell/command/ExecutionCommand;->shellName:Ljava/lang/String;

    .line 362
    .end local v1    # "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    :cond_1
    return-void
.end method


# virtual methods
.method public addNewSession(ZLjava/lang/String;)V
    .locals 8
    .param p1, "isFailSafe"    # Z
    .param p2, "sessionName"    # Ljava/lang/String;

    .line 365
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v1

    .line 366
    .local v1, "service":Lcom/termux/app/TermuxService;
    if-nez v1, :cond_0

    return-void

    .line 368
    :cond_0
    invoke-virtual {v1}, Lcom/termux/app/TermuxService;->getTermuxSessionsSize()I

    move-result v0

    const/16 v2, 0x8

    if-lt v0, v2, :cond_1

    .line 369
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/termux/R$string;->title_max_terminals_reached:I

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v2, Lcom/termux/R$string;->msg_max_terminals_reached:I

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 370
    const v2, 0x104000a

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move v6, p1

    move-object v7, p2

    goto :goto_1

    .line 372
    :cond_1
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 375
    .local v0, "currentSession":Lcom/termux/terminal/TerminalSession;
    if-nez v0, :cond_2

    .line 376
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v2

    invoke-virtual {v2}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getDefaultWorkingDirectory()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    .local v2, "workingDirectory":Ljava/lang/String;
    goto :goto_0

    .line 378
    .end local v2    # "workingDirectory":Ljava/lang/String;
    :cond_2
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getCwd()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    .line 381
    .local v5, "workingDirectory":Ljava/lang/String;
    :goto_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x0

    move v6, p1

    move-object v7, p2

    .end local p1    # "isFailSafe":Z
    .end local p2    # "sessionName":Ljava/lang/String;
    .local v6, "isFailSafe":Z
    .local v7, "sessionName":Ljava/lang/String;
    invoke-virtual/range {v1 .. v7}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object p1

    .line 382
    .local p1, "newTermuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-nez p1, :cond_3

    return-void

    .line 384
    :cond_3
    invoke-virtual {p1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object p2

    .line 385
    .local p2, "newTerminalSession":Lcom/termux/terminal/TerminalSession;
    invoke-virtual {p0, p2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 387
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    .line 389
    .end local v0    # "currentSession":Lcom/termux/terminal/TerminalSession;
    .end local v5    # "workingDirectory":Ljava/lang/String;
    .end local p1    # "newTermuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    .end local p2    # "newTerminalSession":Lcom/termux/terminal/TerminalSession;
    :goto_1
    return-void
.end method

.method public checkAndScrollToSession(Lcom/termux/terminal/TerminalSession;)V
    .locals 6
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 459
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 460
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 461
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-nez v0, :cond_1

    return-void

    .line 463
    :cond_1
    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->getIndexOfSession(Lcom/termux/terminal/TerminalSession;)I

    move-result v1

    .line 464
    .local v1, "indexOfSession":I
    if-gez v1, :cond_2

    return-void

    .line 465
    :cond_2
    iget-object v2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v3, Lcom/termux/R$id;->terminal_sessions_list:I

    invoke-virtual {v2, v3}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 466
    .local v2, "termuxSessionsListView":Landroid/widget/ListView;
    if-nez v2, :cond_3

    return-void

    .line 468
    :cond_3
    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 470
    new-instance v3, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2, v1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda0;-><init>(Landroid/widget/ListView;I)V

    const-wide/16 v4, 0x3e8

    invoke-virtual {v2, v3, v4, v5}, Landroid/widget/ListView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 471
    return-void
.end method

.method public checkForFontAndColors()V
    .locals 9

    .line 496
    :try_start_0
    sget-object v0, Lcom/termux/shared/termux/TermuxConstants;->TERMUX_COLOR_PROPERTIES_FILE:Ljava/io/File;

    .line 497
    .local v0, "colorsFile":Ljava/io/File;
    sget-object v1, Lcom/termux/shared/termux/TermuxConstants;->TERMUX_FONT_FILE:Ljava/io/File;

    .line 499
    .local v1, "fontFile":Ljava/io/File;
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    .line 500
    .local v2, "props":Ljava/util/Properties;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 501
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 502
    .local v3, "in":Ljava/io/InputStream;
    :try_start_1
    invoke-virtual {v2, v3}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 503
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 501
    :catchall_0
    move-exception v4

    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v5

    :try_start_4
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v4

    .line 506
    .end local v3    # "in":Ljava/io/InputStream;
    :cond_0
    :goto_1
    sget-object v3, Lcom/termux/terminal/TerminalColors;->COLOR_SCHEME:Lcom/termux/terminal/TerminalColorScheme;

    invoke-virtual {v3, v2}, Lcom/termux/terminal/TerminalColorScheme;->updateWith(Ljava/util/Properties;)V

    .line 507
    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v3}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v3

    .line 508
    .local v3, "session":Lcom/termux/terminal/TerminalSession;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 509
    invoke-virtual {v3}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v4

    iget-object v4, v4, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    invoke-virtual {v4}, Lcom/termux/terminal/TerminalColors;->reset()V

    .line 511
    :cond_1
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->updateBackgroundColor()V

    .line 513
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_2

    invoke-static {v1}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object v4

    goto :goto_2

    :cond_2
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 514
    .local v4, "newTypeface":Landroid/graphics/Typeface;
    :goto_2
    iget-object v5, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v5}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/termux/view/TerminalView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 517
    .end local v0    # "colorsFile":Ljava/io/File;
    .end local v1    # "fontFile":Ljava/io/File;
    .end local v2    # "props":Ljava/util/Properties;
    .end local v3    # "session":Lcom/termux/terminal/TerminalSession;
    .end local v4    # "newTypeface":Landroid/graphics/Typeface;
    goto :goto_3

    .line 515
    :catch_0
    move-exception v0

    .line 516
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "TermuxTerminalSessionActivityClient"

    const-string v2, "Error in checkForFontAndColors()"

    invoke-static {v1, v2, v0}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 518
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    return-void
.end method

.method public getCurrentStoredSessionOrLast()Lcom/termux/terminal/TerminalSession;
    .locals 4

    .line 401
    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->getCurrentStoredSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 403
    .local v0, "stored":Lcom/termux/terminal/TerminalSession;
    if-eqz v0, :cond_0

    .line 405
    return-object v0

    .line 408
    :cond_0
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v1

    .line 409
    .local v1, "service":Lcom/termux/app/TermuxService;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    return-object v2

    .line 411
    :cond_1
    invoke-virtual {v1}, Lcom/termux/app/TermuxService;->getLastTermuxSession()Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v3

    .line 412
    .local v3, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v3, :cond_2

    .line 413
    invoke-virtual {v3}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v2

    return-object v2

    .line 415
    :cond_2
    return-object v2
.end method

.method public getTerminalCursorStyle()Ljava/lang/Integer;
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getTerminalCursorStyle()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$renameSession$0$com-termux-app-terminal-TermuxTerminalSessionActivityClient(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 0
    .param p1, "sessionToRename"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "text"    # Ljava/lang/String;

    .line 348
    invoke-direct {p0, p1, p2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->renameSession(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V

    .line 349
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->termuxSessionListNotifyUpdated()V

    .line 350
    return-void
.end method

.method notifyOfSessionChange()V
    .locals 4

    .line 308
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 310
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->areTerminalSessionChangeToastsDisabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 311
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 312
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->toToastTitle(Lcom/termux/terminal/TerminalSession;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/termux/app/TermuxActivity;->showToast(Ljava/lang/String;Z)V

    .line 314
    .end local v0    # "session":Lcom/termux/terminal/TerminalSession;
    :cond_1
    return-void
.end method

.method public onBell(Lcom/termux/terminal/TerminalSession;)V
    .locals 8
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 201
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getBellBehaviour()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 208
    :pswitch_0
    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->loadBellSoundPool()V

    .line 209
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_1

    .line 210
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundPool:Landroid/media/SoundPool;

    iget v2, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mBellSoundId:I

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    invoke-virtual/range {v1 .. v7}, Landroid/media/SoundPool;->play(IFFIIF)I

    goto :goto_0

    .line 205
    :pswitch_1
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0}, Lcom/termux/shared/termux/terminal/io/BellHandler;->getInstance(Landroid/content/Context;)Lcom/termux/shared/termux/terminal/io/BellHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/termux/terminal/io/BellHandler;->doBell()V

    .line 206
    nop

    .line 216
    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onColorsChanged(Lcom/termux/terminal/TerminalSession;)V
    .locals 1
    .param p1, "changedSession"    # Lcom/termux/terminal/TerminalSession;

    .line 220
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    if-ne v0, p1, :cond_0

    .line 221
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->updateBackgroundColor()V

    .line 222
    :cond_0
    return-void
.end method

.method public onCopyTextToClipboard(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;)V
    .locals 1
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "text"    # Ljava/lang/String;

    .line 185
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-static {v0, p2}, Lcom/termux/shared/interact/ShareUtils;->copyTextToClipboard(Landroid/content/Context;Ljava/lang/String;)V

    .line 188
    return-void
.end method

.method public onCreate()V
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->checkForFontAndColors()V

    .line 63
    return-void
.end method

.method public onPasteTextFromClipboard(Lcom/termux/terminal/TerminalSession;)V
    .locals 2
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 192
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/termux/shared/interact/ShareUtils;->getTextStringFromClipboardIfSet(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v0

    .line 195
    .local v0, "text":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 196
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v1

    iget-object v1, v1, Lcom/termux/view/TerminalView;->mEmulator:Lcom/termux/terminal/TerminalEmulator;

    invoke-virtual {v1, v0}, Lcom/termux/terminal/TerminalEmulator;->paste(Ljava/lang/String;)V

    .line 197
    :cond_1
    return-void
.end method

.method public onReloadActivityStyling()V
    .locals 0

    .line 112
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->checkForFontAndColors()V

    .line 113
    return-void
.end method

.method public onResetTerminalSession()V
    .locals 2

    .line 254
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lcom/termux/view/TerminalView;->setTerminalCursorBlinkerState(ZZ)V

    .line 255
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 89
    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->loadBellSoundPool()V

    .line 90
    return-void
.end method

.method public onSessionFinished(Lcom/termux/terminal/TerminalSession;)V
    .locals 8
    .param p1, "finishedSession"    # Lcom/termux/terminal/TerminalSession;

    .line 140
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 142
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/termux/app/TermuxService;->wantsToStop()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 148
    :cond_0
    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->getIndexOfSession(Lcom/termux/terminal/TerminalSession;)I

    move-result v1

    .line 153
    .local v1, "index":I
    const/4 v2, 0x0

    .line 154
    .local v2, "isPluginExecutionCommandWithPendingResult":Z
    invoke-virtual {v0, v1}, Lcom/termux/app/TermuxService;->getTermuxSession(I)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v3

    .line 155
    .local v3, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v3, :cond_1

    .line 156
    invoke-virtual {v3}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getExecutionCommand()Lcom/termux/shared/shell/command/ExecutionCommand;

    move-result-object v4

    invoke-virtual {v4}, Lcom/termux/shared/shell/command/ExecutionCommand;->isPluginExecutionCommandWithPendingResult()Z

    move-result v2

    .line 157
    if-eqz v2, :cond_1

    .line 158
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/termux/terminal/TerminalSession;->mSessionName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\" session will be force finished automatically since result in pending."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "TermuxTerminalSessionActivityClient"

    invoke-static {v5, v4}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    :cond_1
    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v4}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v4}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v4

    if-eq p1, v4, :cond_2

    .line 164
    if-ltz v1, :cond_2

    .line 165
    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->toToastTitle(Lcom/termux/terminal/TerminalSession;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " - exited"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6, v5}, Lcom/termux/app/TermuxActivity;->showToast(Ljava/lang/String;Z)V

    .line 168
    :cond_2
    iget-object v4, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v4}, Lcom/termux/app/TermuxActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const-string v6, "android.software.leanback"

    invoke-virtual {v4, v6}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 171
    invoke-virtual {v0}, Lcom/termux/app/TermuxService;->getTermuxSessionsSize()I

    move-result v4

    if-gt v4, v5, :cond_3

    if-eqz v2, :cond_6

    .line 172
    :cond_3
    invoke-virtual {p0, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->removeFinishedSession(Lcom/termux/terminal/TerminalSession;)V

    goto :goto_0

    .line 177
    :cond_4
    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->getExitStatus()I

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->getExitStatus()I

    move-result v4

    const/16 v5, 0x82

    if-eq v4, v5, :cond_5

    if-eqz v2, :cond_6

    .line 178
    :cond_5
    invoke-virtual {p0, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->removeFinishedSession(Lcom/termux/terminal/TerminalSession;)V

    .line 181
    :cond_6
    :goto_0
    return-void

    .line 144
    .end local v1    # "index":I
    .end local v2    # "isPluginExecutionCommandWithPendingResult":Z
    .end local v3    # "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    :cond_7
    :goto_1
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->finishActivityIfNotFinishing()V

    .line 145
    return-void
.end method

.method public onStart()V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->getCurrentStoredSessionOrLast()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 74
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->termuxSessionListNotifyUpdated()V

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->onScreenUpdated()V

    .line 80
    return-void
.end method

.method public onStop()V
    .locals 0

    .line 98
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentStoredSession()V

    .line 104
    invoke-direct {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->releaseBellSoundPool()V

    .line 105
    return-void
.end method

.method public onTerminalCursorStateChange(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 227
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    .line 228
    const-string v0, "TermuxTerminalSessionActivityClient"

    const-string v1, "Ignoring call to start cursor blinking since activity is not visible"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    return-void

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/termux/view/TerminalView;->setTerminalCursorBlinkerState(ZZ)V

    .line 235
    return-void
.end method

.method public onTextChanged(Lcom/termux/terminal/TerminalSession;)V
    .locals 1
    .param p1, "changedSession"    # Lcom/termux/terminal/TerminalSession;

    .line 119
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 121
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->onScreenUpdated()V

    .line 122
    :cond_1
    return-void
.end method

.method public onTitleChanged(Lcom/termux/terminal/TerminalSession;)V
    .locals 3
    .param p1, "updatedSession"    # Lcom/termux/terminal/TerminalSession;

    .line 126
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    if-eq p1, v0, :cond_1

    .line 132
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {p0, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->toToastTitle(Lcom/termux/terminal/TerminalSession;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/TermuxActivity;->showToast(Ljava/lang/String;Z)V

    .line 135
    :cond_1
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->termuxSessionListNotifyUpdated()V

    .line 136
    return-void
.end method

.method public removeFinishedSession(Lcom/termux/terminal/TerminalSession;)V
    .locals 5
    .param p1, "finishedSession"    # Lcom/termux/terminal/TerminalSession;

    .line 435
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 436
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-nez v0, :cond_0

    return-void

    .line 438
    :cond_0
    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->removeTermuxSession(Lcom/termux/terminal/TerminalSession;)I

    move-result v1

    .line 440
    .local v1, "index":I
    invoke-virtual {v0}, Lcom/termux/app/TermuxService;->getTermuxSessionsSize()I

    move-result v2

    .line 441
    .local v2, "size":I
    if-nez v2, :cond_1

    .line 443
    iget-object v3, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v3}, Lcom/termux/app/TermuxActivity;->finishActivityIfNotFinishing()V

    goto :goto_0

    .line 445
    :cond_1
    if-lt v1, v2, :cond_2

    .line 446
    add-int/lit8 v1, v2, -0x1

    .line 448
    :cond_2
    invoke-virtual {v0, v1}, Lcom/termux/app/TermuxService;->getTermuxSession(I)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v3

    .line 449
    .local v3, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v3, :cond_3

    .line 450
    invoke-virtual {v3}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 452
    .end local v3    # "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    :cond_3
    :goto_0
    return-void
.end method

.method public renameSession(Lcom/termux/terminal/TerminalSession;)V
    .locals 10
    .param p1, "sessionToRename"    # Lcom/termux/terminal/TerminalSession;

    .line 345
    if-nez p1, :cond_0

    return-void

    .line 347
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    sget v1, Lcom/termux/R$string;->title_rename_session:I

    iget-object v2, p1, Lcom/termux/terminal/TerminalSession;->mSessionName:Ljava/lang/String;

    sget v3, Lcom/termux/R$string;->action_rename_session_confirm:I

    new-instance v4, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;Lcom/termux/terminal/TerminalSession;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    invoke-static/range {v0 .. v9}, Lcom/termux/shared/termux/interact/TextInputDialogUtils;->textInput(Landroid/app/Activity;ILjava/lang/String;ILcom/termux/shared/termux/interact/TextInputDialogUtils$TextSetListener;ILcom/termux/shared/termux/interact/TextInputDialogUtils$TextSetListener;ILcom/termux/shared/termux/interact/TextInputDialogUtils$TextSetListener;Landroid/content/DialogInterface$OnDismissListener;)V

    .line 351
    return-void
.end method

.method public setCurrentSession(Lcom/termux/terminal/TerminalSession;)V
    .locals 1
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 294
    if-nez p1, :cond_0

    return-void

    .line 296
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTerminalView()Lcom/termux/view/TerminalView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/view/TerminalView;->attachSession(Lcom/termux/terminal/TerminalSession;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 298
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->notifyOfSessionChange()V

    .line 303
    :cond_1
    invoke-virtual {p0, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->checkAndScrollToSession(Lcom/termux/terminal/TerminalSession;)V

    .line 304
    invoke-virtual {p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->updateBackgroundColor()V

    .line 305
    return-void
.end method

.method public setCurrentStoredSession()V
    .locals 3

    .line 392
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 393
    .local v0, "currentSession":Lcom/termux/terminal/TerminalSession;
    if-eqz v0, :cond_0

    .line 394
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v1

    iget-object v2, v0, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->setCurrentSession(Ljava/lang/String;)V

    goto :goto_0

    .line 396
    :cond_0
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->setCurrentSession(Ljava/lang/String;)V

    .line 397
    :goto_0
    return-void
.end method

.method public setTerminalShellPid(Lcom/termux/terminal/TerminalSession;I)V
    .locals 3
    .param p1, "terminalSession"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "pid"    # I

    .line 239
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 240
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-nez v0, :cond_0

    return-void

    .line 242
    :cond_0
    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->getTermuxSessionForTerminalSession(Lcom/termux/terminal/TerminalSession;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v1

    .line 243
    .local v1, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v1, :cond_1

    .line 244
    invoke-virtual {v1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getExecutionCommand()Lcom/termux/shared/shell/command/ExecutionCommand;

    move-result-object v2

    iput p2, v2, Lcom/termux/shared/shell/command/ExecutionCommand;->mPid:I

    .line 245
    :cond_1
    return-void
.end method

.method public switchToSession(I)V
    .locals 3
    .param p1, "index"    # I

    .line 335
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 336
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-nez v0, :cond_0

    return-void

    .line 338
    :cond_0
    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->getTermuxSession(I)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v1

    .line 339
    .local v1, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v1, :cond_1

    .line 340
    invoke-virtual {v1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 341
    :cond_1
    return-void
.end method

.method public switchToSession(Z)V
    .locals 6
    .param p1, "forward"    # Z

    .line 317
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 318
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-nez v0, :cond_0

    return-void

    .line 320
    :cond_0
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v1

    .line 321
    .local v1, "currentTerminalSession":Lcom/termux/terminal/TerminalSession;
    invoke-virtual {v0, v1}, Lcom/termux/app/TermuxService;->getIndexOfSession(Lcom/termux/terminal/TerminalSession;)I

    move-result v2

    .line 322
    .local v2, "index":I
    invoke-virtual {v0}, Lcom/termux/app/TermuxService;->getTermuxSessionsSize()I

    move-result v3

    .line 323
    .local v3, "size":I
    if-eqz p1, :cond_1

    .line 324
    add-int/lit8 v2, v2, 0x1

    if-lt v2, v3, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    .line 326
    :cond_1
    add-int/lit8 v2, v2, -0x1

    if-gez v2, :cond_2

    add-int/lit8 v2, v3, -0x1

    .line 329
    :cond_2
    :goto_0
    invoke-virtual {v0, v2}, Lcom/termux/app/TermuxService;->getTermuxSession(I)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v4

    .line 330
    .local v4, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v4, :cond_3

    .line 331
    invoke-virtual {v4}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 332
    :cond_3
    return-void
.end method

.method public termuxSessionListNotifyUpdated()V
    .locals 1

    .line 455
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->termuxSessionListNotifyUpdated()V

    .line 456
    return-void
.end method

.method toToastTitle(Lcom/termux/terminal/TerminalSession;)Ljava/lang/String;
    .locals 6
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 475
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 476
    .local v0, "service":Lcom/termux/app/TermuxService;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 478
    :cond_0
    invoke-virtual {v0, p1}, Lcom/termux/app/TermuxService;->getIndexOfSession(Lcom/termux/terminal/TerminalSession;)I

    move-result v2

    .line 479
    .local v2, "indexOfSession":I
    if-gez v2, :cond_1

    return-object v1

    .line 480
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 481
    .local v1, "toastTitle":Ljava/lang/StringBuilder;
    iget-object v3, p1, Lcom/termux/terminal/TerminalSession;->mSessionName:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, " "

    if-nez v3, :cond_2

    .line 482
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p1, Lcom/termux/terminal/TerminalSession;->mSessionName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    :cond_2
    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->getTitle()Ljava/lang/String;

    move-result-object v3

    .line 485
    .local v3, "title":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 487
    iget-object v5, p1, Lcom/termux/terminal/TerminalSession;->mSessionName:Ljava/lang/String;

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    const-string v4, "\n"

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 488
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method public updateBackgroundColor()V
    .locals 4

    .line 521
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 522
    :cond_0
    iget-object v0, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 523
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 524
    iget-object v1, p0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->mActivity:Lcom/termux/app/TermuxActivity;

    invoke-virtual {v1}, Lcom/termux/app/TermuxActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getEmulator()Lcom/termux/terminal/TerminalEmulator;

    move-result-object v2

    iget-object v2, v2, Lcom/termux/terminal/TerminalEmulator;->mColors:Lcom/termux/terminal/TerminalColors;

    iget-object v2, v2, Lcom/termux/terminal/TerminalColors;->mCurrentColors:[I

    const/16 v3, 0x101

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 526
    :cond_1
    return-void
.end method
