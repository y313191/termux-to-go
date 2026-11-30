.class public final Lcom/termux/app/TermuxActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "TermuxActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/termux/app/TermuxActivity$TermuxActivityBroadcastReceiver;
    }
.end annotation


# static fields
.field public static final ACTION_UX_APPEARANCE_CHANGED:Ljava/lang/String; = "com.termux.app.ux_appearance_changed"

.field private static final ARG_ACTIVITY_RECREATED:Ljava/lang/String; = "activity_recreated"

.field private static final ARG_TERMINAL_TOOLBAR_TEXT_INPUT:Ljava/lang/String; = "terminal_toolbar_text_input"

.field private static final CONTEXT_MENU_AUTOFILL_PASSWORD:I = 0x2

.field private static final CONTEXT_MENU_AUTOFILL_USERNAME:I = 0xb

.field private static final CONTEXT_MENU_HELP_ID:I = 0x7

.field private static final CONTEXT_MENU_KILL_PROCESS_ID:I = 0x4

.field private static final CONTEXT_MENU_REPORT_ID:I = 0x9

.field private static final CONTEXT_MENU_RESET_TERMINAL_ID:I = 0x3

.field private static final CONTEXT_MENU_SELECT_URL_ID:I = 0x0

.field private static final CONTEXT_MENU_SETTINGS_ID:I = 0x8

.field private static final CONTEXT_MENU_SHARE_SELECTED_TEXT:I = 0xa

.field private static final CONTEXT_MENU_SHARE_TRANSCRIPT_ID:I = 0x1

.field private static final CONTEXT_MENU_STYLING_ID:I = 0x5

.field private static final CONTEXT_MENU_TOGGLE_KEEP_SCREEN_ON:I = 0x6

.field public static final EXTRA_CUSTOM_CWD:Ljava/lang/String; = "com.termux.app.custom_cwd"

.field public static final EXTRA_FORCE_NEW_SESSION:Ljava/lang/String; = "com.termux.app.force_new_session"

.field public static final EXTRA_SESSION_HANDLE:Ljava/lang/String; = "com.termux.app.session_handle"

.field private static final LOG_TAG:Ljava/lang/String; = "TermuxActivity"

.field private static sLastInstance:Lcom/termux/app/TermuxActivity;


# instance fields
.field mExtraKeysView:Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

.field private mIsActivityRecreated:Z

.field private mIsInvalidState:Z

.field private mIsOnResumeAfterOnCreate:Z

.field private mIsVisible:Z

.field mLastToast:Landroid/widget/Toast;

.field private mNavBarHeight:I

.field private mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

.field private mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

.field private mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

.field private mTerminalToolbarDefaultHeight:F

.field mTerminalView:Lcom/termux/view/TerminalView;

.field mTermuxActivityBottomSpaceView:Landroid/view/View;

.field private final mTermuxActivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field mTermuxActivityRootView:Lcom/termux/app/terminal/TermuxActivityRootView;

.field mTermuxService:Lcom/termux/app/TermuxService;

.field mTermuxSessionListViewController:Lcom/termux/app/terminal/TermuxSessionsListViewController;

.field mTermuxTerminalExtraKeys:Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;

.field mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

.field mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 178
    new-instance v0, Lcom/termux/app/TermuxActivity$TermuxActivityBroadcastReceiver;

    invoke-direct {v0, p0}, Lcom/termux/app/TermuxActivity$TermuxActivityBroadcastReceiver;-><init>(Lcom/termux/app/TermuxActivity;)V

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 194
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsOnResumeAfterOnCreate:Z

    .line 201
    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsActivityRecreated:Z

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/TermuxActivity;)Z
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/TermuxActivity;

    .line 80
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsVisible:Z

    return v0
.end method

.method static synthetic access$100(Lcom/termux/app/TermuxActivity;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/TermuxActivity;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 80
    invoke-direct {p0, p1}, Lcom/termux/app/TermuxActivity;->fixTermuxActivityBroadcastReceiverIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/TermuxActivity;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/TermuxActivity;
    .param p1, "x1"    # Z

    .line 80
    invoke-direct {p0, p1}, Lcom/termux/app/TermuxActivity;->reloadActivityStyling(Z)V

    return-void
.end method

.method private fixTermuxActivityBroadcastReceiverIntent(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1077
    if-nez p1, :cond_0

    return-void

    .line 1079
    :cond_0
    const-string v0, "com.termux.app.reload_style"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1080
    .local v1, "extraReloadStyle":Ljava/lang/String;
    const-string v2, "storage"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1081
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 1082
    const-string v0, "com.termux.app.request_storage_permissions"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1084
    :cond_1
    return-void
.end method

.method public static getCachedTermuxService()Lcom/termux/app/TermuxService;
    .locals 4

    .line 103
    sget-object v0, Lcom/termux/app/TermuxActivity;->sLastInstance:Lcom/termux/app/TermuxActivity;

    .line 104
    .local v0, "activity":Lcom/termux/app/TermuxActivity;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 105
    :cond_0
    iget-object v1, v0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    if-nez v1, :cond_1

    .line 107
    :try_start_0
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 108
    .local v1, "appContext":Landroid/content/Context;
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/termux/app/TermuxService;

    invoke-direct {v2, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 109
    .local v2, "intent":Landroid/content/Intent;
    invoke-virtual {v1, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    nop

    .end local v1    # "appContext":Landroid/content/Context;
    .end local v2    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 110
    :catch_0
    move-exception v1

    .line 113
    :cond_1
    :goto_0
    iget-object v1, v0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    return-object v1
.end method

.method public static getLastInstance()Lcom/termux/app/TermuxActivity;
    .locals 1

    .line 97
    sget-object v0, Lcom/termux/app/TermuxActivity;->sLastInstance:Lcom/termux/app/TermuxActivity;

    return-object v0
.end method

.method private handleUxIntent(Landroid/content/Intent;)Z
    .locals 9
    .param p1, "intent"    # Landroid/content/Intent;

    .line 490
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 492
    :cond_0
    const-string v1, "com.termux.app.session_handle"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 493
    .local v1, "sessionHandle":Ljava/lang/String;
    const-string v2, "com.termux.app.custom_cwd"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 494
    .local v2, "customCwd":Ljava/lang/String;
    const-string v3, "com.termux.app.force_new_session"

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    .line 496
    .local v3, "forceNewSession":Z
    if-nez v1, :cond_1

    if-nez v2, :cond_1

    if-nez v3, :cond_1

    return v0

    .line 498
    :cond_1
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    invoke-virtual {v0}, Lcom/termux/app/TermuxService;->isTermuxSessionsEmpty()Z

    move-result v0

    const/4 v4, 0x1

    if-nez v0, :cond_4

    if-eqz v1, :cond_4

    .line 499
    const/4 v0, 0x0

    .line 500
    .local v0, "targetSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    iget-object v5, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    invoke-virtual {v5}, Lcom/termux/app/TermuxService;->getTermuxSessions()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    .line 501
    .local v6, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    invoke-virtual {v6}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v7

    .line 502
    .local v7, "terminalSession":Lcom/termux/terminal/TerminalSession;
    if-eqz v7, :cond_2

    iget-object v8, v7, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 503
    move-object v0, v6

    .line 504
    goto :goto_1

    .line 506
    .end local v6    # "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    .end local v7    # "terminalSession":Lcom/termux/terminal/TerminalSession;
    :cond_2
    goto :goto_0

    .line 508
    :cond_3
    :goto_1
    if-eqz v0, :cond_4

    .line 509
    iget-object v5, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 510
    return v4

    .line 514
    .end local v0    # "targetSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    :cond_4
    if-eqz v2, :cond_5

    move-object v0, v2

    goto :goto_2

    .line 515
    :cond_5
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->mCurrentSessionCwd()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->mCurrentSessionCwd()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getDefaultWorkingDirectory()Ljava/lang/String;

    move-result-object v0

    :goto_2
    nop

    .line 517
    .local v0, "workingDirectory":Ljava/lang/String;
    iget-boolean v5, p0, Lcom/termux/app/TermuxActivity;->mIsVisible:Z

    if-eqz v5, :cond_7

    .line 518
    new-instance v5, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/TermuxActivity;Ljava/lang/String;)V

    invoke-static {p0, v5}, Lcom/termux/app/TermuxInstaller;->setupBootstrapIfNeeded(Landroid/app/Activity;Ljava/lang/Runnable;)V

    goto :goto_3

    .line 530
    :cond_7
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->finishActivityIfNotFinishing()V

    .line 533
    :goto_3
    return v4
.end method

.method static synthetic lambda$showKillSessionDialog$10(Lcom/termux/terminal/TerminalSession;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "session"    # Lcom/termux/terminal/TerminalSession;
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .line 865
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 866
    invoke-virtual {p0}, Lcom/termux/terminal/TerminalSession;->finishIfRunning()V

    .line 867
    return-void
.end method

.method private mCurrentSessionCwd()Ljava/lang/String;
    .locals 2

    .line 538
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 539
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->getCwd()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public static newInstance(Landroid/content/Context;)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .line 1153
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/termux/app/TermuxActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1154
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1155
    return-object v0
.end method

.method private onResetTerminalSession(Lcom/termux/terminal/TerminalSession;)V
    .locals 2
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 873
    if-eqz p1, :cond_0

    .line 874
    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->reset()V

    .line 875
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/termux/R$string;->msg_terminal_reset:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/termux/app/TermuxActivity;->showToast(Ljava/lang/String;Z)V

    .line 877
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    if-eqz v0, :cond_0

    .line 878
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->onResetTerminalSession()V

    .line 880
    :cond_0
    return-void
.end method

.method private registerTermuxActivityBroadcastReceiver()V
    .locals 2

    .line 1064
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1065
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "com.termux.app.notify_app_crash"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1066
    const-string v1, "com.termux.app.reload_style"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1067
    const-string v1, "com.termux.app.request_storage_permissions"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1069
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/termux/app/TermuxActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1070
    return-void
.end method

.method private reloadActivityStyling(Z)V
    .locals 3
    .param p1, "recreateActivity"    # Z

    .line 1114
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    if-eqz v0, :cond_1

    .line 1115
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->reloadProperties()V

    .line 1117
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mExtraKeysView:Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    if-eqz v0, :cond_0

    .line 1118
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mExtraKeysView:Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->shouldExtraKeysTextBeAllCaps()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/termux/shared/termux/extrakeys/ExtraKeysView;->setButtonTextAllCaps(Z)V

    .line 1119
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mExtraKeysView:Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalExtraKeys:Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;

    invoke-virtual {v1}, Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;->getExtraKeysInfo()Lcom/termux/shared/termux/extrakeys/ExtraKeysInfo;

    move-result-object v1

    iget v2, p0, Lcom/termux/app/TermuxActivity;->mTerminalToolbarDefaultHeight:F

    invoke-virtual {v0, v1, v2}, Lcom/termux/shared/termux/extrakeys/ExtraKeysView;->reload(Lcom/termux/shared/termux/extrakeys/ExtraKeysInfo;F)V

    .line 1123
    :cond_0
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getNightMode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/shared/termux/theme/TermuxThemeUtils;->setAppNightMode(Ljava/lang/String;)V

    .line 1126
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setMargins()V

    .line 1127
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setTerminalToolbarHeight()V

    .line 1129
    invoke-static {p0}, Lcom/termux/app/api/file/FileReceiverActivity;->updateFileReceiverActivityComponentsState(Landroid/content/Context;)V

    .line 1131
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    if-eqz v0, :cond_2

    .line 1132
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->onReloadActivityStyling()V

    .line 1134
    :cond_2
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    if-eqz v0, :cond_3

    .line 1135
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onReloadActivityStyling()V

    .line 1140
    :cond_3
    if-eqz p1, :cond_4

    .line 1141
    const-string v0, "TermuxActivity"

    const-string v1, "Recreating activity"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1142
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->recreate()V

    .line 1144
    :cond_4
    return-void
.end method

.method private reloadProperties()V
    .locals 1

    .line 571
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->loadTermuxPropertiesFromDisk()V

    .line 573
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    if-eqz v0, :cond_0

    .line 574
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onReloadProperties()V

    .line 575
    :cond_0
    return-void
.end method

.method private saveTerminalToolbarTextInput(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 680
    if-nez p1, :cond_0

    return-void

    .line 682
    :cond_0
    sget v0, Lcom/termux/R$id;->terminal_toolbar_text_input:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 683
    .local v0, "textInputView":Landroid/widget/EditText;
    if-eqz v0, :cond_1

    .line 684
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 685
    .local v1, "textInput":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "terminal_toolbar_text_input"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    .end local v1    # "textInput":Ljava/lang/String;
    :cond_1
    return-void
.end method

.method private setActivityTheme()V
    .locals 2

    .line 581
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getNightMode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/shared/termux/theme/TermuxThemeUtils;->setAppNightMode(Ljava/lang/String;)V

    .line 586
    invoke-static {}, Lcom/termux/shared/theme/NightMode;->getAppNightMode()Lcom/termux/shared/theme/NightMode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/shared/theme/NightMode;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/termux/shared/activity/media/AppCompatActivityUtils;->setNightMode(Landroidx/appcompat/app/AppCompatActivity;Ljava/lang/String;Z)V

    .line 587
    return-void
.end method

.method private setMargins()V
    .locals 3

    .line 590
    sget v0, Lcom/termux/R$id;->activity_termux_root_relative_layout:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 591
    .local v0, "relativeLayout":Landroid/widget/RelativeLayout;
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getTerminalMarginHorizontal()I

    move-result v1

    .line 592
    .local v1, "marginHorizontal":I
    iget-object v2, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v2}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getTerminalMarginVertical()I

    move-result v2

    .line 593
    .local v2, "marginVertical":I
    invoke-static {v0, v1, v2, v1, v2}, Lcom/termux/shared/view/ViewUtils;->setLayoutMarginsInDp(Landroid/view/View;IIII)V

    .line 594
    return-void
.end method

.method private setNewSessionButtonView()V
    .locals 2

    .line 699
    sget v0, Lcom/termux/R$id;->new_session_button:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 700
    .local v0, "newSessionButton":Landroid/view/View;
    new-instance v1, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda11;-><init>(Lcom/termux/app/TermuxActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 701
    new-instance v1, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/TermuxActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 708
    return-void
.end method

.method private setQuickCommandMenuView()V
    .locals 1

    .line 727
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

    if-nez v0, :cond_0

    new-instance v0, Lcom/termux/app/ux/UxTermQuickMenu;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxTermQuickMenu;-><init>(Lcom/termux/app/TermuxActivity;)V

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

    .line 728
    :cond_0
    return-void
.end method

.method private setSettingsButtonView()V
    .locals 2

    .line 692
    sget v0, Lcom/termux/R$id;->settings_button:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 693
    .local v0, "settingsButton":Landroid/widget/ImageButton;
    new-instance v1, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda5;-><init>(Lcom/termux/app/TermuxActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 696
    return-void
.end method

.method private setTerminalToolbarHeight()V
    .locals 4

    .line 656
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTerminalToolbarViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    .line 657
    .local v0, "terminalToolbarViewPager":Landroidx/viewpager/widget/ViewPager;
    if-nez v0, :cond_0

    return-void

    .line 659
    :cond_0
    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 660
    .local v1, "layoutParams":Landroid/view/ViewGroup$LayoutParams;
    iget v2, p0, Lcom/termux/app/TermuxActivity;->mTerminalToolbarDefaultHeight:F

    .line 661
    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalExtraKeys:Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;

    invoke-virtual {v3}, Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;->getExtraKeysInfo()Lcom/termux/shared/termux/extrakeys/ExtraKeysInfo;

    move-result-object v3

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalExtraKeys:Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;

    invoke-virtual {v3}, Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;->getExtraKeysInfo()Lcom/termux/shared/termux/extrakeys/ExtraKeysInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/termux/shared/termux/extrakeys/ExtraKeysInfo;->getMatrix()[[Lcom/termux/shared/termux/extrakeys/ExtraKeyButton;

    move-result-object v3

    array-length v3, v3

    :goto_0
    int-to-float v3, v3

    mul-float v2, v2, v3

    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    .line 662
    invoke-virtual {v3}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getTerminalToolbarHeightScaleFactor()F

    move-result v3

    mul-float v2, v2, v3

    .line 660
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 663
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 664
    return-void
.end method

.method private setTerminalToolbarView(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 636
    new-instance v0, Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;

    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    iget-object v2, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/view/TerminalView;Lcom/termux/app/terminal/TermuxTerminalViewClient;Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;)V

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalExtraKeys:Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;

    .line 639
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTerminalToolbarViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    .line 640
    .local v0, "terminalToolbarViewPager":Landroidx/viewpager/widget/ViewPager;
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->shouldShowTerminalToolbar()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setVisibility(I)V

    .line 642
    :cond_0
    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 643
    .local v1, "layoutParams":Landroid/view/ViewGroup$LayoutParams;
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v2, v2

    iput v2, p0, Lcom/termux/app/TermuxActivity;->mTerminalToolbarDefaultHeight:F

    .line 645
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setTerminalToolbarHeight()V

    .line 647
    const/4 v2, 0x0

    .line 648
    .local v2, "savedTextInput":Ljava/lang/String;
    if-eqz p1, :cond_1

    .line 649
    const-string v3, "terminal_toolbar_text_input"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 651
    :cond_1
    new-instance v3, Lcom/termux/app/terminal/io/TerminalToolbarViewPager$PageAdapter;

    invoke-direct {v3, p0, v2}, Lcom/termux/app/terminal/io/TerminalToolbarViewPager$PageAdapter;-><init>(Lcom/termux/app/TermuxActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 652
    new-instance v3, Lcom/termux/app/terminal/io/TerminalToolbarViewPager$OnPageChangeListener;

    invoke-direct {v3, p0, v0}, Lcom/termux/app/terminal/io/TerminalToolbarViewPager$OnPageChangeListener;-><init>(Lcom/termux/app/TermuxActivity;Landroidx/viewpager/widget/ViewPager;)V

    invoke-virtual {v0, v3}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 653
    return-void
.end method

.method private setTermuxSessionsListView()V
    .locals 3

    .line 626
    sget v0, Lcom/termux/R$id;->terminal_sessions_list:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 627
    .local v0, "termuxSessionsListView":Landroid/widget/ListView;
    new-instance v1, Lcom/termux/app/terminal/TermuxSessionsListViewController;

    iget-object v2, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    invoke-virtual {v2}, Lcom/termux/app/TermuxService;->getTermuxSessions()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/termux/app/terminal/TermuxSessionsListViewController;-><init>(Lcom/termux/app/TermuxActivity;Ljava/util/List;)V

    iput-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxSessionListViewController:Lcom/termux/app/terminal/TermuxSessionsListViewController;

    .line 628
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxSessionListViewController:Lcom/termux/app/terminal/TermuxSessionsListViewController;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 629
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxSessionListViewController:Lcom/termux/app/terminal/TermuxSessionsListViewController;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 630
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxSessionListViewController:Lcom/termux/app/terminal/TermuxSessionsListViewController;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 631
    return-void
.end method

.method private setTermuxTerminalViewAndClients()V
    .locals 2

    .line 611
    new-instance v0, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-direct {v0, p0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;-><init>(Lcom/termux/app/TermuxActivity;)V

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    .line 612
    new-instance v0, Lcom/termux/app/terminal/TermuxTerminalViewClient;

    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-direct {v0, p0, v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;-><init>(Lcom/termux/app/TermuxActivity;Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;)V

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    .line 615
    sget v0, Lcom/termux/R$id;->terminal_view:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/termux/view/TerminalView;

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    .line 616
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0, v1}, Lcom/termux/view/TerminalView;->setTerminalViewClient(Lcom/termux/view/TerminalViewClient;)V

    .line 618
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    if-eqz v0, :cond_0

    .line 619
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onCreate()V

    .line 621
    :cond_0
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    if-eqz v0, :cond_1

    .line 622
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->onCreate()V

    .line 623
    :cond_1
    return-void
.end method

.method private setToggleKeyboardView()V
    .locals 2

    .line 711
    sget v0, Lcom/termux/R$id;->toggle_keyboard_button:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda6;-><init>(Lcom/termux/app/TermuxActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 716
    sget v0, Lcom/termux/R$id;->toggle_keyboard_button:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda7;-><init>(Lcom/termux/app/TermuxActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 720
    return-void
.end method

.method private showKillSessionDialog(Lcom/termux/terminal/TerminalSession;)V
    .locals 3
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 859
    if-nez p1, :cond_0

    return-void

    .line 861
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 862
    .local v0, "b":Landroid/app/AlertDialog$Builder;
    const v1, 0x1080027

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 863
    sget v1, Lcom/termux/R$string;->title_confirm_kill_process:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 864
    new-instance v1, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda9;-><init>(Lcom/termux/terminal/TerminalSession;)V

    const v2, 0x1040013

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 868
    const v1, 0x1040009

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 869
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 870
    return-void
.end method

.method private showStylingDialog()V
    .locals 5

    .line 883
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 884
    .local v0, "stylingIntent":Landroid/content/Intent;
    const-string v1, "com.termux.styling"

    const-string v2, "com.termux.styling.TermuxStyleActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 886
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 894
    goto :goto_1

    .line 887
    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 890
    .local v1, "e":Ljava/lang/RuntimeException;
    :goto_0
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v3, Lcom/termux/R$string;->error_styling_not_installed:I

    invoke-virtual {p0, v3}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    sget v3, Lcom/termux/R$string;->action_styling_install:I

    new-instance v4, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda8;

    invoke-direct {v4, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda8;-><init>(Lcom/termux/app/TermuxActivity;)V

    .line 891
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 893
    const/high16 v3, 0x1040000

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 895
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_1
    return-void
.end method

.method public static startTermuxActivity(Landroid/content/Context;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 1149
    invoke-static {p0}, Lcom/termux/app/TermuxActivity;->newInstance(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/termux/shared/activity/ActivityUtils;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Lcom/termux/shared/errors/Error;

    .line 1150
    return-void
.end method

.method private toggleKeepScreenOn()V
    .locals 2

    .line 897
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->getKeepScreenOn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 898
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/termux/view/TerminalView;->setKeepScreenOn(Z)V

    .line 899
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    invoke-virtual {v0, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->setKeepScreenOn(Z)V

    goto :goto_0

    .line 901
    :cond_0
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/termux/view/TerminalView;->setKeepScreenOn(Z)V

    .line 902
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    invoke-virtual {v0, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->setKeepScreenOn(Z)V

    .line 904
    :goto_0
    return-void
.end method

.method private unregisterTermuxActivityBroadcastReceiver()V
    .locals 1

    .line 1073
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1074
    return-void
.end method

.method public static updateTermuxActivityStyling(Landroid/content/Context;Z)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "recreateActivity"    # Z

    .line 1058
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.termux.app.reload_style"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1059
    .local v0, "stylingIntent":Landroid/content/Intent;
    const-string v1, "com.termux.app.TermuxActivity.EXTRA_RECREATE_ACTIVITY"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1060
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 1061
    return-void
.end method


# virtual methods
.method public addTermuxActivityRootViewGlobalLayoutListener()V
    .locals 2

    .line 599
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTermuxActivityRootView()Lcom/termux/app/terminal/TermuxActivityRootView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxActivityRootView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTermuxActivityRootView()Lcom/termux/app/terminal/TermuxActivityRootView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 600
    return-void
.end method

.method public finishActivityIfNotFinishing()V
    .locals 1

    .line 758
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 759
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->finish()V

    .line 761
    :cond_0
    return-void
.end method

.method public getCurrentSession()Lcom/termux/terminal/TerminalSession;
    .locals 1

    .line 1039
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    if-eqz v0, :cond_0

    .line 1040
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    return-object v0

    .line 1042
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;
    .locals 1

    .line 982
    sget v0, Lcom/termux/R$id;->drawer_layout:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    return-object v0
.end method

.method public getExtraKeysView()Lcom/termux/shared/termux/extrakeys/ExtraKeysView;
    .locals 1

    .line 970
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mExtraKeysView:Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    return-object v0
.end method

.method public getNavBarHeight()I
    .locals 1

    .line 958
    iget v0, p0, Lcom/termux/app/TermuxActivity;->mNavBarHeight:I

    return v0
.end method

.method public getPreferences()Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;
    .locals 1

    .line 1046
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    return-object v0
.end method

.method public getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;
    .locals 1

    .line 1050
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    return-object v0
.end method

.method public getTerminalToolbarDefaultHeight()F
    .locals 1

    .line 991
    iget v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalToolbarDefaultHeight:F

    return v0
.end method

.method public getTerminalToolbarViewPager()Landroidx/viewpager/widget/ViewPager;
    .locals 1

    .line 987
    sget v0, Lcom/termux/R$id;->terminal_toolbar_view_pager:I

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    return-object v0
.end method

.method public getTerminalView()Lcom/termux/view/TerminalView;
    .locals 1

    .line 1026
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    return-object v0
.end method

.method public getTermuxActivityBottomSpaceView()Landroid/view/View;
    .locals 1

    .line 966
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityBottomSpaceView:Landroid/view/View;

    return-object v0
.end method

.method public getTermuxActivityRootView()Lcom/termux/app/terminal/TermuxActivityRootView;
    .locals 1

    .line 962
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityRootView:Lcom/termux/app/terminal/TermuxActivityRootView;

    return-object v0
.end method

.method public getTermuxService()Lcom/termux/app/TermuxService;
    .locals 1

    .line 1022
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    return-object v0
.end method

.method public getTermuxTerminalExtraKeys()Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;
    .locals 1

    .line 974
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalExtraKeys:Lcom/termux/app/terminal/io/TermuxTerminalExtraKeys;

    return-object v0
.end method

.method public getTermuxTerminalSessionClient()Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;
    .locals 1

    .line 1034
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    return-object v0
.end method

.method public getTermuxTerminalViewClient()Lcom/termux/app/terminal/TermuxTerminalViewClient;
    .locals 1

    .line 1030
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    return-object v0
.end method

.method public hasQuickCommands()Z
    .locals 1

    .line 738
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setQuickCommandMenuView()V

    .line 739
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTermQuickMenu;->hasCommands()Z

    move-result v0

    return v0
.end method

.method public isActivityRecreated()Z
    .locals 1

    .line 1016
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsActivityRecreated:Z

    return v0
.end method

.method public isOnResumeAfterOnCreate()Z
    .locals 1

    .line 1012
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsOnResumeAfterOnCreate:Z

    return v0
.end method

.method public isTerminalToolbarTextInputViewSelected()Z
    .locals 2

    .line 999
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTerminalToolbarViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isTerminalViewSelected()Z
    .locals 1

    .line 995
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTerminalToolbarViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 1008
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsVisible:Z

    return v0
.end method

.method synthetic lambda$handleUxIntent$2$com-termux-app-TermuxActivity(Ljava/lang/String;)V
    .locals 8
    .param p1, "workingDirectory"    # Ljava/lang/String;

    .line 519
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    if-nez v0, :cond_0

    return-void

    .line 521
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p1

    .end local p1    # "workingDirectory":Ljava/lang/String;
    .local v5, "workingDirectory":Ljava/lang/String;
    :try_start_1
    invoke-virtual/range {v1 .. v7}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object p1

    .line 523
    .local p1, "newSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz p1, :cond_1

    .line 524
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {p1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V
    :try_end_1
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_1 .. :try_end_1} :catch_0

    .line 527
    .end local p1    # "newSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    :cond_1
    goto :goto_0

    .line 525
    :catch_0
    move-exception v0

    goto :goto_0

    .end local v5    # "workingDirectory":Ljava/lang/String;
    .local p1, "workingDirectory":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object v5, p1

    .line 528
    .end local p1    # "workingDirectory":Ljava/lang/String;
    .restart local v5    # "workingDirectory":Ljava/lang/String;
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$com-termux-app-TermuxActivity(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1
    .param p1, "v"    # Landroid/view/View;
    .param p2, "insets"    # Landroid/view/WindowInsets;

    .line 277
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    iput v0, p0, Lcom/termux/app/TermuxActivity;->mNavBarHeight:I

    .line 278
    return-object p2
.end method

.method synthetic lambda$onServiceConnected$1$com-termux-app-TermuxActivity(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 450
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    if-nez v0, :cond_0

    return-void

    .line 452
    :cond_0
    const/4 v0, 0x0

    .line 453
    .local v0, "launchFailsafe":Z
    if-eqz p1, :cond_1

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 454
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "com.termux.app.failsafe_session"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    move v0, v1

    .line 456
    :cond_1
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->addNewSession(ZLjava/lang/String;)V
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_0

    .line 459
    .end local v0    # "launchFailsafe":Z
    goto :goto_0

    .line 457
    :catch_0
    move-exception v0

    .line 460
    :goto_0
    return-void
.end method

.method synthetic lambda$setNewSessionButtonView$4$com-termux-app-TermuxActivity(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .line 700
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->addNewSession(ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setNewSessionButtonView$5$com-termux-app-TermuxActivity(Ljava/lang/String;)V
    .locals 2
    .param p1, "text"    # Ljava/lang/String;

    .line 703
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->addNewSession(ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setNewSessionButtonView$6$com-termux-app-TermuxActivity(Ljava/lang/String;)V
    .locals 2
    .param p1, "text"    # Ljava/lang/String;

    .line 704
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->addNewSession(ZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setNewSessionButtonView$7$com-termux-app-TermuxActivity(Landroid/view/View;)Z
    .locals 10
    .param p1, "v"    # Landroid/view/View;

    .line 702
    sget v1, Lcom/termux/R$string;->title_create_named_session:I

    sget v3, Lcom/termux/R$string;->action_create_named_session_confirm:I

    new-instance v4, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/TermuxActivity;)V

    sget v5, Lcom/termux/R$string;->action_new_session_failsafe:I

    new-instance v6, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/TermuxActivity;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x0

    const/4 v7, -0x1

    move-object v0, p0

    invoke-static/range {v0 .. v9}, Lcom/termux/shared/termux/interact/TextInputDialogUtils;->textInput(Landroid/app/Activity;ILjava/lang/String;ILcom/termux/shared/termux/interact/TextInputDialogUtils$TextSetListener;ILcom/termux/shared/termux/interact/TextInputDialogUtils$TextSetListener;ILcom/termux/shared/termux/interact/TextInputDialogUtils$TextSetListener;Landroid/content/DialogInterface$OnDismissListener;)V

    .line 706
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$setSettingsButtonView$3$com-termux-app-TermuxActivity(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 694
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/termux/app/activities/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0}, Lcom/termux/shared/activity/ActivityUtils;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Lcom/termux/shared/errors/Error;

    .line 695
    return-void
.end method

.method synthetic lambda$setToggleKeyboardView$8$com-termux-app-TermuxActivity(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 712
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onToggleSoftKeyboardRequest()V

    .line 713
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    .line 714
    return-void
.end method

.method synthetic lambda$setToggleKeyboardView$9$com-termux-app-TermuxActivity(Landroid/view/View;)Z
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 717
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->toggleTerminalToolbar()V

    .line 718
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$showStylingDialog$11$com-termux-app-TermuxActivity(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .line 892
    new-instance v0, Landroid/content/Intent;

    const-string v1, "https://f-droid.org/en/packages/com.termux.styling"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-static {p0, v0}, Lcom/termux/shared/activity/ActivityUtils;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Lcom/termux/shared/errors/Error;

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 939
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 940
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onActivityResult: requestCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", resultCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3}, Lcom/termux/shared/data/IntentUtils;->getIntentString(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TermuxActivity"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 941
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_0

    .line 942
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->requestStoragePermission(Z)V

    .line 944
    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 749
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 750
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    goto :goto_0

    .line 752
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->finishActivityIfNotFinishing()V

    .line 754
    :goto_0
    return-void
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 4
    .param p1, "item"    # Landroid/view/MenuItem;

    .line 807
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 809
    .local v0, "session":Lcom/termux/terminal/TerminalSession;
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_0

    .line 847
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result v1

    return v1

    .line 820
    :pswitch_0
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v1}, Lcom/termux/view/TerminalView;->requestAutoFillUsername()V

    .line 821
    return v2

    .line 817
    :pswitch_1
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->shareSelectedText()V

    .line 818
    return v2

    .line 844
    :pswitch_2
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->reportIssueFromTranscript()V

    .line 845
    return v2

    .line 841
    :pswitch_3
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/termux/app/activities/SettingsActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v1}, Lcom/termux/shared/activity/ActivityUtils;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Lcom/termux/shared/errors/Error;

    .line 842
    return v2

    .line 838
    :pswitch_4
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/termux/app/activities/HelpActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v1}, Lcom/termux/shared/activity/ActivityUtils;->startActivity(Landroid/content/Context;Landroid/content/Intent;)Lcom/termux/shared/errors/Error;

    .line 839
    return v2

    .line 835
    :pswitch_5
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->toggleKeepScreenOn()V

    .line 836
    return v2

    .line 832
    :pswitch_6
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->showStylingDialog()V

    .line 833
    return v2

    .line 829
    :pswitch_7
    invoke-direct {p0, v0}, Lcom/termux/app/TermuxActivity;->showKillSessionDialog(Lcom/termux/terminal/TerminalSession;)V

    .line 830
    return v2

    .line 826
    :pswitch_8
    invoke-direct {p0, v0}, Lcom/termux/app/TermuxActivity;->onResetTerminalSession(Lcom/termux/terminal/TerminalSession;)V

    .line 827
    return v2

    .line 823
    :pswitch_9
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v1}, Lcom/termux/view/TerminalView;->requestAutoFillPassword()V

    .line 824
    return v2

    .line 814
    :pswitch_a
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->shareSessionTranscript()V

    .line 815
    return v2

    .line 811
    :pswitch_b
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v1}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->showUrlSelection()V

    .line 812
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onContextMenuClosed(Landroid/view/Menu;)V
    .locals 1
    .param p1, "menu"    # Landroid/view/Menu;

    .line 853
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onContextMenuClosed(Landroid/view/Menu;)V

    .line 855
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v0, p1}, Lcom/termux/view/TerminalView;->onContextMenuClosed(Landroid/view/Menu;)V

    .line 856
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 239
    const-string v0, "onCreate"

    const-string v1, "TermuxActivity"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsOnResumeAfterOnCreate:Z

    .line 241
    sput-object p0, Lcom/termux/app/TermuxActivity;->sLastInstance:Lcom/termux/app/TermuxActivity;

    .line 243
    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 244
    const-string v3, "activity_recreated"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, p0, Lcom/termux/app/TermuxActivity;->mIsActivityRecreated:Z

    .line 247
    :cond_0
    const/16 v3, 0xe

    invoke-static {p0, v3, v2}, Lcom/termux/shared/activities/ReportActivity;->deleteReportInfoFilesOlderThanXDays(Landroid/content/Context;IZ)Lcom/termux/shared/errors/Error;

    .line 250
    invoke-static {}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->getProperties()Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    .line 251
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->reloadProperties()V

    .line 253
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setActivityTheme()V

    .line 255
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 257
    sget v3, Lcom/termux/R$layout;->activity_termux:I

    invoke-virtual {p0, v3}, Lcom/termux/app/TermuxActivity;->setContentView(I)V

    .line 261
    invoke-static {p0, v0}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->build(Landroid/content/Context;Z)Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    .line 262
    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    if-nez v3, :cond_1

    .line 264
    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsInvalidState:Z

    .line 265
    return-void

    .line 268
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setMargins()V

    .line 270
    sget v3, Lcom/termux/R$id;->activity_termux_root_view:I

    invoke-virtual {p0, v3}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/termux/app/terminal/TermuxActivityRootView;

    iput-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityRootView:Lcom/termux/app/terminal/TermuxActivityRootView;

    .line 271
    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityRootView:Lcom/termux/app/terminal/TermuxActivityRootView;

    invoke-virtual {v3, p0}, Lcom/termux/app/terminal/TermuxActivityRootView;->setActivity(Lcom/termux/app/TermuxActivity;)V

    .line 272
    sget v3, Lcom/termux/R$id;->activity_termux_bottom_space_view:I

    invoke-virtual {p0, v3}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityBottomSpaceView:Landroid/view/View;

    .line 273
    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxActivityRootView:Lcom/termux/app/terminal/TermuxActivityRootView;

    new-instance v4, Lcom/termux/app/terminal/TermuxActivityRootView$WindowInsetsListener;

    invoke-direct {v4}, Lcom/termux/app/terminal/TermuxActivityRootView$WindowInsetsListener;-><init>()V

    invoke-virtual {v3, v4}, Lcom/termux/app/terminal/TermuxActivityRootView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 275
    const v3, 0x1020002

    invoke-virtual {p0, v3}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 276
    .local v3, "content":Landroid/view/View;
    new-instance v4, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda10;-><init>(Lcom/termux/app/TermuxActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 281
    iget-object v4, p0, Lcom/termux/app/TermuxActivity;->mProperties:Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;

    invoke-virtual {v4}, Lcom/termux/shared/termux/settings/properties/TermuxAppSharedProperties;->isUsingFullScreen()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 282
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x400

    invoke-virtual {v4, v5}, Landroid/view/Window;->addFlags(I)V

    .line 285
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setTermuxTerminalViewAndClients()V

    .line 287
    invoke-direct {p0, p1}, Lcom/termux/app/TermuxActivity;->setTerminalToolbarView(Landroid/os/Bundle;)V

    .line 289
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setSettingsButtonView()V

    .line 291
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setNewSessionButtonView()V

    .line 293
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setToggleKeyboardView()V

    .line 295
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setQuickCommandMenuView()V

    .line 297
    iget-object v4, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {p0, v4}, Lcom/termux/app/TermuxActivity;->registerForContextMenu(Landroid/view/View;)V

    .line 299
    invoke-static {p0}, Lcom/termux/app/api/file/FileReceiverActivity;->updateFileReceiverActivityComponentsState(Landroid/content/Context;)V

    .line 303
    :try_start_0
    new-instance v4, Landroid/content/Intent;

    const-class v5, Lcom/termux/app/TermuxService;

    invoke-direct {v4, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 304
    .local v4, "serviceIntent":Landroid/content/Intent;
    invoke-virtual {p0, v4}, Lcom/termux/app/TermuxActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 308
    invoke-virtual {p0, v4, p0, v2}, Lcom/termux/app/TermuxActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_3

    .line 318
    .end local v4    # "serviceIntent":Landroid/content/Intent;
    nop

    .line 322
    invoke-static {p0}, Lcom/termux/shared/termux/TermuxUtils;->sendTermuxOpenedBroadcast(Landroid/content/Context;)V

    .line 323
    return-void

    .line 309
    .restart local v4    # "serviceIntent":Landroid/content/Intent;
    :cond_3
    :try_start_1
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v5, "bindService() failed"

    invoke-direct {v2, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v3    # "content":Landroid/view/View;
    .end local p1    # "savedInstanceState":Landroid/os/Bundle;
    throw v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 310
    .end local v4    # "serviceIntent":Landroid/content/Intent;
    .restart local v3    # "content":Landroid/view/View;
    .restart local p1    # "savedInstanceState":Landroid/os/Bundle;
    :catch_0
    move-exception v2

    .line 311
    .local v2, "e":Ljava/lang/Exception;
    const-string v4, "TermuxActivity failed to start TermuxService"

    invoke-static {v1, v4, v2}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 312
    nop

    .line 313
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v4, "app is in background"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 314
    sget v1, Lcom/termux/R$string;->error_termux_service_start_failed_bg:I

    goto :goto_0

    :cond_4
    sget v1, Lcom/termux/R$string;->error_termux_service_start_failed_general:I

    .line 313
    :goto_0
    invoke-virtual {p0, v1}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 312
    invoke-static {p0, v1, v0}, Lcom/termux/shared/logger/Logger;->showToast(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 316
    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsInvalidState:Z

    .line 317
    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 8
    .param p1, "menu"    # Landroid/view/ContextMenu;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .line 776
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v0

    .line 777
    .local v0, "currentSession":Lcom/termux/terminal/TerminalSession;
    if-nez v0, :cond_0

    return-void

    .line 779
    :cond_0
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v1}, Lcom/termux/view/TerminalView;->isAutoFillEnabled()Z

    move-result v1

    .line 781
    .local v1, "autoFillEnabled":Z
    sget v2, Lcom/termux/R$string;->action_select_url:I

    const/4 v3, 0x0

    invoke-interface {p1, v3, v3, v3, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 782
    sget v2, Lcom/termux/R$string;->action_share_transcript:I

    const/4 v4, 0x1

    invoke-interface {p1, v3, v4, v3, v2}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 783
    iget-object v2, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v2}, Lcom/termux/view/TerminalView;->getStoredSelectedText()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/termux/shared/data/DataUtils;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 784
    const/16 v2, 0xa

    sget v5, Lcom/termux/R$string;->action_share_selected_text:I

    invoke-interface {p1, v3, v2, v3, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 785
    :cond_1
    if-eqz v1, :cond_2

    .line 786
    const/16 v2, 0xb

    sget v5, Lcom/termux/R$string;->action_autofill_username:I

    invoke-interface {p1, v3, v2, v3, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 787
    :cond_2
    if-eqz v1, :cond_3

    .line 788
    const/4 v2, 0x2

    sget v5, Lcom/termux/R$string;->action_autofill_password:I

    invoke-interface {p1, v3, v2, v3, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 789
    :cond_3
    const/4 v2, 0x3

    sget v5, Lcom/termux/R$string;->action_reset_terminal:I

    invoke-interface {p1, v3, v2, v3, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 790
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v5, Lcom/termux/R$string;->action_kill_process:I

    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getCurrentSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v6

    invoke-virtual {v6}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v3

    invoke-virtual {v2, v5, v7}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x4

    invoke-interface {p1, v3, v5, v3, v2}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v2

    invoke-virtual {v0}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v5

    invoke-interface {v2, v5}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 791
    const/4 v2, 0x5

    sget v5, Lcom/termux/R$string;->action_style_terminal:I

    invoke-interface {p1, v3, v2, v3, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 792
    const/4 v2, 0x6

    sget v5, Lcom/termux/R$string;->action_toggle_keep_screen_on:I

    invoke-interface {p1, v3, v2, v3, v5}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    move-result-object v2

    iget-object v4, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    invoke-virtual {v4}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->shouldKeepScreenOn()Z

    move-result v4

    invoke-interface {v2, v4}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 793
    const/4 v2, 0x7

    sget v4, Lcom/termux/R$string;->action_open_help:I

    invoke-interface {p1, v3, v2, v3, v4}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 794
    const/16 v2, 0x8

    sget v4, Lcom/termux/R$string;->action_open_settings:I

    invoke-interface {p1, v3, v2, v3, v4}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 795
    const/16 v2, 0x9

    sget v4, Lcom/termux/R$string;->action_report_issue:I

    invoke-interface {p1, v3, v2, v3, v4}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    .line 796
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 1
    .param p1, "menu"    # Landroid/view/Menu;

    .line 801
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    invoke-virtual {v0}, Lcom/termux/view/TerminalView;->showContextMenu()Z

    .line 802
    const/4 v0, 0x0

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .line 392
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 394
    const-string v0, "TermuxActivity"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsInvalidState:Z

    if-eqz v0, :cond_0

    return-void

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 400
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    invoke-virtual {v0}, Lcom/termux/app/TermuxService;->unsetTermuxTerminalSessionClient()V

    .line 401
    iput-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    .line 404
    :cond_1
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

    if-eqz v0, :cond_2

    .line 405
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTermQuickMenu;->destroy()V

    .line 406
    iput-object v1, p0, Lcom/termux/app/TermuxActivity;->mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

    .line 410
    :cond_2
    :try_start_0
    invoke-virtual {p0, p0}, Lcom/termux/app/TermuxActivity;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 413
    goto :goto_0

    .line 411
    :catch_0
    move-exception v0

    .line 414
    :goto_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .line 948
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 949
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRequestPermissionsResult: requestCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", permissions: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", grantResults: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TermuxActivity"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 950
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_0

    .line 951
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/termux/app/TermuxActivity;->requestStoragePermission(Z)V

    .line 953
    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 349
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 351
    const-string v0, "onResume"

    const-string v1, "TermuxActivity"

    invoke-static {v1, v0}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsInvalidState:Z

    if-eqz v0, :cond_0

    return-void

    .line 355
    :cond_0
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    if-eqz v0, :cond_1

    .line 356
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->onResume()V

    .line 358
    :cond_1
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    if-eqz v0, :cond_2

    .line 359
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onResume()V

    .line 363
    :cond_2
    invoke-static {p0, v1}, Lcom/termux/shared/termux/crash/TermuxCrashUtils;->notifyAppCrashFromCrashLogFile(Landroid/content/Context;Ljava/lang/String;)V

    .line 365
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsOnResumeAfterOnCreate:Z

    .line 366
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 418
    const-string v0, "TermuxActivity"

    const-string v1, "onSaveInstanceState"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logVerbose(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 421
    invoke-direct {p0, p1}, Lcom/termux/app/TermuxActivity;->saveTerminalToolbarTextInput(Landroid/os/Bundle;)V

    .line 422
    const-string v0, "activity_recreated"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 423
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 436
    const-string v0, "TermuxActivity"

    const-string v1, "onServiceConnected"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    move-object v0, p2

    check-cast v0, Lcom/termux/app/TermuxService$LocalBinder;

    iget-object v0, v0, Lcom/termux/app/TermuxService$LocalBinder;->service:Lcom/termux/app/TermuxService;

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    .line 439
    sput-object p0, Lcom/termux/app/TermuxActivity;->sLastInstance:Lcom/termux/app/TermuxActivity;

    .line 441
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setTermuxSessionsListView()V

    .line 443
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 444
    .local v0, "intent":Landroid/content/Intent;
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/termux/app/TermuxActivity;->setIntent(Landroid/content/Intent;)V

    .line 446
    invoke-direct {p0, v0}, Lcom/termux/app/TermuxActivity;->handleUxIntent(Landroid/content/Intent;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 447
    iget-object v2, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    invoke-virtual {v2}, Lcom/termux/app/TermuxService;->isTermuxSessionsEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 448
    iget-boolean v1, p0, Lcom/termux/app/TermuxActivity;->mIsVisible:Z

    if-eqz v1, :cond_0

    .line 449
    new-instance v1, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/TermuxActivity$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/TermuxActivity;Landroid/content/Intent;)V

    invoke-static {p0, v1}, Lcom/termux/app/TermuxInstaller;->setupBootstrapIfNeeded(Landroid/app/Activity;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 463
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->finishActivityIfNotFinishing()V

    goto :goto_0

    .line 469
    :cond_1
    iget-boolean v2, p0, Lcom/termux/app/TermuxActivity;->mIsActivityRecreated:Z

    if-nez v2, :cond_2

    if-eqz v0, :cond_2

    const-string v2, "android.intent.action.RUN"

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 471
    const-string v2, "com.termux.app.failsafe_session"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    .line 472
    .local v2, "isFailSafe":Z
    iget-object v3, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v3, v2, v1}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->addNewSession(ZLjava/lang/String;)V

    .line 473
    .end local v2    # "isFailSafe":Z
    goto :goto_0

    .line 474
    :cond_2
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    iget-object v2, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->getCurrentStoredSessionOrLast()Lcom/termux/terminal/TerminalSession;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->setCurrentSession(Lcom/termux/terminal/TerminalSession;)V

    .line 480
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mTermuxService:Lcom/termux/app/TermuxService;

    iget-object v2, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v1, v2}, Lcom/termux/app/TermuxService;->setTermuxTerminalSessionClient(Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;)V

    .line 481
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 544
    const-string v0, "TermuxActivity"

    const-string v1, "onServiceDisconnected"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->finishActivityIfNotFinishing()V

    .line 548
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 327
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 329
    const-string v0, "TermuxActivity"

    const-string v1, "onStart"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsInvalidState:Z

    if-eqz v0, :cond_0

    return-void

    .line 333
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsVisible:Z

    .line 335
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    if-eqz v0, :cond_1

    .line 336
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->onStart()V

    .line 338
    :cond_1
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    if-eqz v0, :cond_2

    .line 339
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onStart()V

    .line 341
    :cond_2
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    invoke-virtual {v0}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->isTerminalMarginAdjustmentEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 342
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->addTermuxActivityRootViewGlobalLayoutListener()V

    .line 344
    :cond_3
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->registerTermuxActivityBroadcastReceiver()V

    .line 345
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 370
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 372
    const-string v0, "TermuxActivity"

    const-string v1, "onStop"

    invoke-static {v0, v1}, Lcom/termux/shared/logger/Logger;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    iget-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsInvalidState:Z

    if-eqz v0, :cond_0

    return-void

    .line 376
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/TermuxActivity;->mIsVisible:Z

    .line 378
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    if-eqz v0, :cond_1

    .line 379
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->onStop()V

    .line 381
    :cond_1
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    if-eqz v0, :cond_2

    .line 382
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalViewClient:Lcom/termux/app/terminal/TermuxTerminalViewClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalViewClient;->onStop()V

    .line 384
    :cond_2
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->removeTermuxActivityRootViewGlobalLayoutListener()V

    .line 386
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->unregisterTermuxActivityBroadcastReceiver()V

    .line 387
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getDrawer()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    .line 388
    return-void
.end method

.method public onUxAppearanceChanged()V
    .locals 3

    .line 560
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    if-eqz v0, :cond_0

    .line 561
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxTerminalSessionActivityClient:Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxTerminalSessionActivityClient;->checkForFontAndColors()V

    .line 564
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTerminalView:Lcom/termux/view/TerminalView;

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->build(Landroid/content/Context;Z)Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v1

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->getFontSize()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/termux/view/TerminalView;->setTextSize(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 567
    goto :goto_0

    .line 565
    :catch_0
    move-exception v0

    .line 566
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "TermuxActivity"

    const-string v2, "Failed to update terminal font size"

    invoke-static {v1, v2, v0}, Lcom/termux/shared/logger/Logger;->logStackTraceWithMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 568
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public removeTermuxActivityRootViewGlobalLayoutListener()V
    .locals 2

    .line 603
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTermuxActivityRootView()Lcom/termux/app/terminal/TermuxActivityRootView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 604
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTermuxActivityRootView()Lcom/termux/app/terminal/TermuxActivityRootView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxActivityRootView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTermuxActivityRootView()Lcom/termux/app/terminal/TermuxActivityRootView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 605
    :cond_0
    return-void
.end method

.method public requestStoragePermission(Z)V
    .locals 1
    .param p1, "isPermissionCallback"    # Z

    .line 914
    new-instance v0, Lcom/termux/app/TermuxActivity$1;

    invoke-direct {v0, p0, p1}, Lcom/termux/app/TermuxActivity$1;-><init>(Lcom/termux/app/TermuxActivity;Z)V

    .line 934
    invoke-virtual {v0}, Lcom/termux/app/TermuxActivity$1;->start()V

    .line 935
    return-void
.end method

.method public setExtraKeysView(Lcom/termux/shared/termux/extrakeys/ExtraKeysView;)V
    .locals 0
    .param p1, "extraKeysView"    # Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    .line 978
    iput-object p1, p0, Lcom/termux/app/TermuxActivity;->mExtraKeysView:Lcom/termux/shared/termux/extrakeys/ExtraKeysView;

    .line 979
    return-void
.end method

.method public showQuickCommands()V
    .locals 1

    .line 732
    invoke-direct {p0}, Lcom/termux/app/TermuxActivity;->setQuickCommandMenuView()V

    .line 733
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mQuickMenu:Lcom/termux/app/ux/UxTermQuickMenu;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxTermQuickMenu;->show()V

    .line 734
    return-void
.end method

.method public showToast(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "longDuration"    # Z

    .line 765
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 766
    :cond_0
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mLastToast:Landroid/widget/Toast;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mLastToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 767
    :cond_1
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/TermuxActivity;->mLastToast:Landroid/widget/Toast;

    .line 768
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mLastToast:Landroid/widget/Toast;

    const/16 v1, 0x30

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/widget/Toast;->setGravity(III)V

    .line 769
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mLastToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 770
    return-void

    .line 765
    :cond_2
    :goto_0
    return-void
.end method

.method public termuxSessionListNotifyUpdated()V
    .locals 1

    .line 1004
    iget-object v0, p0, Lcom/termux/app/TermuxActivity;->mTermuxSessionListViewController:Lcom/termux/app/terminal/TermuxSessionsListViewController;

    invoke-virtual {v0}, Lcom/termux/app/terminal/TermuxSessionsListViewController;->notifyDataSetChanged()V

    .line 1005
    return-void
.end method

.method public toggleTerminalToolbar()V
    .locals 4

    .line 667
    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->getTerminalToolbarViewPager()Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    .line 668
    .local v0, "terminalToolbarViewPager":Landroidx/viewpager/widget/ViewPager;
    if-nez v0, :cond_0

    return-void

    .line 670
    :cond_0
    iget-object v1, p0, Lcom/termux/app/TermuxActivity;->mPreferences:Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    invoke-virtual {v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->toogleShowTerminalToolbar()Z

    move-result v1

    .line 671
    .local v1, "showNow":Z
    if-eqz v1, :cond_1

    sget v2, Lcom/termux/R$string;->msg_enabling_terminal_toolbar:I

    goto :goto_0

    :cond_1
    sget v2, Lcom/termux/R$string;->msg_disabling_terminal_toolbar:I

    :goto_0
    invoke-virtual {p0, v2}, Lcom/termux/app/TermuxActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/termux/shared/logger/Logger;->showToast(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 672
    if-eqz v1, :cond_2

    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v0, v2}, Landroidx/viewpager/widget/ViewPager;->setVisibility(I)V

    .line 673
    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/termux/app/TermuxActivity;->isTerminalToolbarTextInputViewSelected()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 675
    sget v2, Lcom/termux/R$id;->terminal_toolbar_text_input:I

    invoke-virtual {p0, v2}, Lcom/termux/app/TermuxActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    .line 677
    :cond_3
    return-void
.end method
