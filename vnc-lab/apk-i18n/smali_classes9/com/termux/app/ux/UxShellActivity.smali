.class public Lcom/termux/app/ux/UxShellActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "UxShellActivity.java"


# static fields
.field private static final EXTRA_START_PAGE:Ljava/lang/String; = "ux_start_page"

.field private static final KEY_CURRENT_PAGE:Ljava/lang/String; = "ux_current_page"

.field public static final PAGE_FILES:I = 0x1

.field public static final PAGE_HOME:I = 0x0

.field public static final PAGE_SETTINGS:I = 0x3

.field public static final PAGE_VNC:I = 0x2

.field private static final REQUEST_STORAGE_LEGACY:I = 0x29


# instance fields
.field private mBottomBar:Landroid/view/View;

.field private mBoundService:Lcom/termux/app/TermuxService;

.field private mCurrentPage:I

.field private final mHandler:Landroid/os/Handler;

.field private mLastUiModeDark:Z

.field private mPageContainer:Landroid/view/ViewGroup;

.field private mPages:[Lcom/termux/app/ux/UxPage;

.field private mPendingClose:Lcom/termux/terminal/TerminalSession;

.field private mPrefs:Lcom/termux/app/ux/UxPrefs;

.field private mRootView:Landroid/view/View;

.field private final mServiceConnection:Landroid/content/ServiceConnection;

.field private mSessionRefresh:Ljava/lang/Runnable;

.field private mStorageRequestPending:Z

.field private mTabIcons:[Landroid/widget/ImageView;

.field private mTabLabels:[Landroid/widget/TextView;

.field private mTabs:[Landroid/widget/LinearLayout;

.field private mVncImmersive:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput v0, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    .line 72
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    .line 494
    new-instance v0, Lcom/termux/app/ux/UxShellActivity$1;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxShellActivity$1;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mServiceConnection:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxShellActivity;)Lcom/termux/app/TermuxService;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxShellActivity;

    .line 37
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    return-object v0
.end method

.method static synthetic access$002(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;)Lcom/termux/app/TermuxService;
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxShellActivity;
    .param p1, "x1"    # Lcom/termux/app/TermuxService;

    .line 37
    iput-object p1, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    return-object p1
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxShellActivity;)Lcom/termux/terminal/TerminalSession;
    .locals 1
    .param p0, "x0"    # Lcom/termux/app/ux/UxShellActivity;

    .line 37
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPendingClose:Lcom/termux/terminal/TerminalSession;

    return-object v0
.end method

.method static synthetic access$102(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/terminal/TerminalSession;)Lcom/termux/terminal/TerminalSession;
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxShellActivity;
    .param p1, "x1"    # Lcom/termux/terminal/TerminalSession;

    .line 37
    iput-object p1, p0, Lcom/termux/app/ux/UxShellActivity;->mPendingClose:Lcom/termux/terminal/TerminalSession;

    return-object p1
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/termux/app/ux/UxShellActivity;
    .param p1, "x1"    # Lcom/termux/app/TermuxService;
    .param p2, "x2"    # Lcom/termux/terminal/TerminalSession;

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxShellActivity;->doCloseSession(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    return-void
.end method

.method private applyImmersiveBars()V
    .locals 2

    .line 187
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 194
    return-void
.end method

.method public static applyNightModePreference(Landroid/content/Context;)V
    .locals 1

    # "force_dark" wins over "follow system" (added by UxDarkModeHelper).
    invoke-static {p0}, Lcom/termux/app/ux/UxDarkModeHelper;->nightMode(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V

    return-void
.end method

.method private bindTabs()V
    .locals 7

    .line 113
    const/16 v0, 0x6

    new-array v1, v0, [Landroid/widget/LinearLayout;

    const-string v2, "ux_tab_home"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v6, 0x0

    aput-object v2, v1, v6

    const-string v2, "ux_tab_files"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v6, 0x1

    aput-object v2, v1, v6

    const-string v2, "ux_tab_vnc"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v6, 0x2

    aput-object v2, v1, v6

    const-string v2, "ux_tab_services"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "ux_tab_browse"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v6, 0x4

    aput-object v2, v1, v6

    const-string v2, "ux_tab_more"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v6, 0x5

    aput-object v2, v1, v6

    iput-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mTabs:[Landroid/widget/LinearLayout;

    .line 119
    new-array v1, v0, [Landroid/widget/ImageView;

    const-string v2, "ux_tab_home_icon"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v6, 0x0

    aput-object v2, v1, v6

    const-string v2, "ux_tab_files_icon"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v6, 0x1

    aput-object v2, v1, v6

    const-string v2, "ux_tab_vnc_icon"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v6, 0x2

    aput-object v2, v1, v6

    const-string v2, "ux_tab_services_icon"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "ux_tab_browse_icon"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v6, 0x4

    aput-object v2, v1, v6

    const-string v2, "ux_tab_more_icon"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v6, 0x5

    aput-object v2, v1, v6

    iput-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mTabIcons:[Landroid/widget/ImageView;

    .line 125
    new-array v0, v0, [Landroid/widget/TextView;

    const-string v2, "ux_tab_home_label"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v6, 0x0

    aput-object v2, v0, v6

    const-string v2, "ux_tab_files_label"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v6, 0x1

    aput-object v2, v0, v6

    const-string v2, "ux_tab_vnc_label"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v6, 0x2

    aput-object v2, v0, v6

    const-string v2, "ux_tab_services_label"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v6, 0x3

    aput-object v2, v0, v6

    const-string v2, "ux_tab_browse_label"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v6, 0x4

    aput-object v2, v0, v6

    const-string v2, "ux_tab_more_label"

    invoke-static {p0, v2}, Lcom/termux/app/ux/ServicePanelView;->id(Landroid/app/Activity;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v6, 0x5

    aput-object v2, v0, v6

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mTabLabels:[Landroid/widget/TextView;

    .line 132
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mTabs:[Landroid/widget/LinearLayout;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 133
    move v1, v0

    .line 134
    .local v1, "index":I
    iget-object v2, p0, Lcom/termux/app/ux/UxShellActivity;->mTabs:[Landroid/widget/LinearLayout;

    aget-object v2, v2, v0

    new-instance v3, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v1}, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda5;-><init>(Lcom/termux/app/ux/UxShellActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    .end local v1    # "index":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 136
    .end local v0    # "i":I
    :cond_0
    invoke-static {p0}, Lcom/termux/app/ux/UxPageAnim;->installTabs(Landroid/app/Activity;)V

    return-void
.end method

.method private buildTerminalIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2
    .param p1, "cwd"    # Ljava/lang/String;
    .param p2, "sessionHandle"    # Ljava/lang/String;

    .line 361
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/termux/app/TermuxActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 362
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 363
    if-eqz p1, :cond_0

    const-string v1, "com.termux.app.custom_cwd"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 364
    :cond_0
    if-eqz p2, :cond_1

    const-string v1, "com.termux.app.session_handle"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 365
    :cond_1
    return-object v0
.end method

.method private doCloseSession(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
    .locals 5
    .param p1, "service"    # Lcom/termux/app/TermuxService;
    .param p2, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 408
    invoke-virtual {p1, p2}, Lcom/termux/app/TermuxService;->getIndexOfSession(Lcom/termux/terminal/TerminalSession;)I

    move-result v0

    .line 409
    .local v0, "index":I
    if-gez v0, :cond_0

    .line 410
    sget v1, Lcom/termux/R$string;->ux_session_close_failed:I

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 411
    return-void

    .line 416
    :cond_0
    invoke-virtual {p2}, Lcom/termux/terminal/TerminalSession;->finishIfRunning()V

    .line 418
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, p2}, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda1;-><init>(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    const-wide/16 v3, 0xc8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 419
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, p2}, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda2;-><init>(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    const-wide/16 v3, 0x2bc

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 420
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, p2}, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda3;-><init>(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    const-wide/16 v3, 0x5dc

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 424
    const/4 v1, 0x1

    :try_start_0
    invoke-static {p0, v1}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->build(Landroid/content/Context;Z)Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/termux/shared/termux/settings/preferences/TermuxAppSharedPreferences;->setCurrentSession(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 426
    goto :goto_0

    .line 425
    :catch_0
    move-exception v1

    .line 428
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->refreshSessionsAfterClose()V

    .line 429
    return-void
.end method

.method public static dp(Landroid/content/Context;I)I
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "value"    # I

    .line 685
    int-to-float v0, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private ensureServiceConnected()V
    .locals 3

    .line 479
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    if-eqz v0, :cond_0

    return-void

    .line 480
    :cond_0
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 481
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    .line 482
    return-void

    .line 485
    :cond_1
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/termux/app/TermuxService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 488
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 491
    nop

    .end local v0    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 489
    :catch_0
    move-exception v0

    .line 490
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "UxShellActivity"

    const-string v2, "Failed to bind TermuxService"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 492
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private reapSession(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
    .locals 3
    .param p1, "service"    # Lcom/termux/app/TermuxService;
    .param p2, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 434
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/termux/app/TermuxService;->getIndexOfSession(Lcom/termux/terminal/TerminalSession;)I

    move-result v0

    if-gez v0, :cond_0

    return-void

    .line 435
    :cond_0
    invoke-virtual {p2}, Lcom/termux/terminal/TerminalSession;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 436
    :cond_1
    invoke-virtual {p1, p2}, Lcom/termux/app/TermuxService;->removeTermuxSession(Lcom/termux/terminal/TerminalSession;)I

    .line 437
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->onSessionsChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 440
    :cond_2
    goto :goto_0

    .line 438
    :catch_0
    move-exception v0

    .line 439
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "UxShellActivity"

    const-string v2, "reapSession failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 441
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private refreshSessionsAfterClose()V
    .locals 4

    .line 444
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->onSessionsChanged()V

    .line 447
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mSessionRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 448
    new-instance v0, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda4;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mSessionRefresh:Ljava/lang/Runnable;

    .line 451
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mSessionRefresh:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 452
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mSessionRefresh:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 453
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mSessionRefresh:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 454
    return-void
.end method

.method private resolveService()Lcom/termux/app/TermuxService;
    .locals 2

    .line 390
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 391
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-eqz v0, :cond_0

    .line 392
    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    .line 393
    return-object v0

    .line 395
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    return-object v1

    .line 396
    :cond_1
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getCachedTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v1

    return-object v1
.end method

.method private showPage(I)V
    .locals 8
    .param p1, "page"    # I

    .line 139
    if-ltz p1, :cond_9

    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_6

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    iget v1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    if-eq v0, p1, :cond_1

    .line 142
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    iget v1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    aget-object v0, v0, v1

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->onHide()V

    .line 144
    :cond_1
    iput p1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    .line 146
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_4

    .line 147
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    aget-object v1, v1, v0

    invoke-interface {v1}, Lcom/termux/app/ux/UxPage;->getView()Landroid/view/View;

    move-result-object v1

    .line 148
    .local v1, "view":Landroid/view/View;
    if-eqz v1, :cond_3

    if-ne v0, p1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 146
    .end local v1    # "view":Landroid/view/View;
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 151
    .end local v0    # "i":I
    :cond_4
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    aget-object v0, v0, p1

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->onShow()V

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/termux/app/ux/UxPageAnim;->animateIn(Landroid/view/View;)V

    .line 153
    sget v0, Lcom/termux/R$color;->ux_accent:I

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 154
    .local v0, "active":I
    sget v1, Lcom/termux/R$attr;->uxTextSecondary:I

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->getColorFromAttr(I)I

    move-result v1

    .line 155
    .local v1, "inactive":I
    const/4 v3, 0x0

    .local v3, "i":I
    invoke-static {p1}, Lcom/termux/app/ux/UxTabNav;->pageToTab(I)I

    move-result v7

    :goto_2
    iget-object v4, p0, Lcom/termux/app/ux/UxShellActivity;->mTabs:[Landroid/widget/LinearLayout;

    array-length v4, v4

    if-ge v3, v4, :cond_8

    .line 156
    if-ne v3, v7, :cond_5

    const/4 v4, 0x1

    goto :goto_3

    :cond_5
    const/4 v4, 0x0

    .line 157
    .local v4, "isActive":Z
    :goto_3
    iget-object v5, p0, Lcom/termux/app/ux/UxShellActivity;->mTabIcons:[Landroid/widget/ImageView;

    aget-object v5, v5, v3

    if-eqz v4, :cond_6

    move v6, v0

    goto :goto_4

    :cond_6
    move v6, v1

    :goto_4
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 158
    iget-object v5, p0, Lcom/termux/app/ux/UxShellActivity;->mTabLabels:[Landroid/widget/TextView;

    aget-object v5, v5, v3

    if-eqz v4, :cond_7

    move v6, v0

    goto :goto_5

    :cond_7
    move v6, v1

    :goto_5
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    .end local v4    # "isActive":Z
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 160
    .end local v3    # "i":I
    :cond_8
    return-void

    .line 139
    .end local v0    # "active":I
    .end local v1    # "inactive":I
    :cond_9
    :goto_6
    return-void
.end method

.method private writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 4
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "attempt"    # I

    .line 351
    invoke-virtual {p1}, Lcom/termux/terminal/TerminalSession;->getPid()I

    move-result v0

    if-lez v0, :cond_0

    .line 352
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 353
    .local v0, "bytes":[B
    const/4 v1, 0x0

    array-length v2, v0

    invoke-virtual {p1, v0, v1, v2}, Lcom/termux/terminal/TerminalSession;->write([BII)V

    .line 354
    return-void

    .line 356
    .end local v0    # "bytes":[B
    :cond_0
    const/16 v0, 0x14

    if-lt p3, v0, :cond_1

    return-void

    .line 357
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/termux/app/ux/UxShellActivity$$ExternalSyntheticLambda0;-><init>(Lcom/termux/app/ux/UxShellActivity;Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 358
    return-void
.end method


# virtual methods
.method public applyTerminalAppearance()V
    .locals 4

    .line 523
    invoke-static {p0}, Lcom/termux/app/ux/UxPrefs;->get(Landroid/content/Context;)Lcom/termux/app/ux/UxPrefs;

    move-result-object v0

    .line 524
    .local v0, "prefs":Lcom/termux/app/ux/UxPrefs;
    invoke-static {p0, v0}, Lcom/termux/app/ux/UxTerminalStyle;->apply(Landroid/content/Context;Lcom/termux/app/ux/UxPrefs;)Z

    move-result v1

    .line 525
    .local v1, "ok":Z
    if-nez v1, :cond_0

    .line 526
    sget v2, Lcom/termux/R$string;->ux_settings_apply_failed:I

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 527
    return-void

    .line 529
    :cond_0
    invoke-static {}, Lcom/termux/app/TermuxActivity;->getLastInstance()Lcom/termux/app/TermuxActivity;

    move-result-object v2

    .line 530
    .local v2, "activity":Lcom/termux/app/TermuxActivity;
    if-eqz v2, :cond_1

    .line 532
    :try_start_0
    invoke-virtual {v2}, Lcom/termux/app/TermuxActivity;->onUxAppearanceChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 534
    goto :goto_0

    .line 533
    :catch_0
    move-exception v3

    .line 536
    :cond_1
    :goto_0
    return-void
.end method

.method public clearStorageRequest()V
    .locals 1

    .line 609
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mStorageRequestPending:Z

    .line 610
    return-void
.end method

.method public closeSession(Lcom/termux/terminal/TerminalSession;)V
    .locals 2
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 369
    if-nez p1, :cond_0

    return-void

    .line 371
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->resolveService()Lcom/termux/app/TermuxService;

    move-result-object v0

    .line 372
    .local v0, "service":Lcom/termux/app/TermuxService;
    if-nez v0, :cond_1

    .line 374
    iput-object p1, p0, Lcom/termux/app/ux/UxShellActivity;->mPendingClose:Lcom/termux/terminal/TerminalSession;

    .line 375
    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->ensureServiceConnected()V

    .line 376
    sget v1, Lcom/termux/R$string;->ux_session_closing:I

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 377
    return-void

    .line 379
    :cond_1
    invoke-direct {p0, v0, p1}, Lcom/termux/app/ux/UxShellActivity;->doCloseSession(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    .line 380
    return-void
.end method

.method public copyToClipboard(Ljava/lang/String;)V
    .locals 2
    .param p1, "text"    # Ljava/lang/String;

    .line 651
    nop

    .line 652
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 653
    .local v0, "manager":Landroid/content/ClipboardManager;
    if-eqz v0, :cond_0

    .line 654
    const-string v1, "termux"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 655
    sget v1, Lcom/termux/R$string;->ux_path_copied_hint:I

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 657
    :cond_0
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 205
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 206
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    iget v1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    aget-object v0, v0, v1

    .line 207
    .local v0, "current":Lcom/termux/app/ux/UxPage;
    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/termux/app/ux/UxPage;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    return v1

    .line 209
    .end local v0    # "current":Lcom/termux/app/ux/UxPage;
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public getAppVersionName()Ljava/lang/String;
    .locals 3

    .line 661
    :try_start_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 662
    :catch_0
    move-exception v0

    .line 663
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method public getColorFromAttr(I)I
    .locals 3
    .param p1, "attr"    # I

    .line 668
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 669
    .local v0, "value":Landroid/util/TypedValue;
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 670
    iget v1, v0, Landroid/util/TypedValue;->type:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->type:I

    const/16 v2, 0x1f

    if-gt v1, v2, :cond_0

    .line 672
    iget v1, v0, Landroid/util/TypedValue;->data:I

    return v1

    .line 673
    :cond_0
    const/high16 v1, -0x1000000

    return v1
.end method

.method public getDefaultTerminalFontSize()I
    .locals 1

    .line 543
    const/16 v0, 0xe

    return v0
.end method

.method public getPageContainer()Landroid/view/ViewGroup;
    .locals 1

    .line 617
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPageContainer:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getRunningSessions()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/termux/terminal/TerminalSession;",
            ">;"
        }
    .end annotation

    .line 458
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 459
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/termux/terminal/TerminalSession;>;"
    invoke-static {}, Lcom/termux/app/TermuxService;->getInstance()Lcom/termux/app/TermuxService;

    move-result-object v1

    .line 460
    .local v1, "service":Lcom/termux/app/TermuxService;
    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    .line 461
    :cond_0
    if-nez v1, :cond_1

    invoke-static {}, Lcom/termux/app/TermuxActivity;->getCachedTermuxService()Lcom/termux/app/TermuxService;

    move-result-object v1

    .line 462
    :cond_1
    if-nez v1, :cond_2

    return-object v0

    .line 463
    :cond_2
    invoke-virtual {v1}, Lcom/termux/app/TermuxService;->getTermuxSessions()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    .line 464
    .local v3, "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    invoke-virtual {v3}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    .end local v3    # "termuxSession":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    goto :goto_0

    .line 466
    :cond_3
    return-object v0
.end method

.method public getTermuxHomePath()Ljava/lang/String;
    .locals 1

    .line 551
    const-string v0, "/data/data/com.termux/files/home"

    return-object v0
.end method

.method public getUxPrefs()Lcom/termux/app/ux/UxPrefs;
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    return-object v0
.end method

.method public hasStorageAccess()Z
    .locals 2

    .line 566
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 567
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0

    .line 568
    :cond_0
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected inflater()Landroid/view/LayoutInflater;
    .locals 1

    .line 690
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    return-object v0
.end method

.method public isStorageRequestPending()Z
    .locals 1

    .line 605
    iget-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mStorageRequestPending:Z

    return v0
.end method

.method public isVncImmersive()Z
    .locals 1

    .line 183
    iget-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mVncImmersive:Z

    return v0
.end method

.method synthetic lambda$bindTabs$0$com-termux-app-ux-UxShellActivity(ILandroid/view/View;)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "v"    # Landroid/view/View;

    .line 134
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxTabNav;->onTabClick(Landroid/app/Activity;I)V

    return-void
.end method

.method synthetic lambda$doCloseSession$2$com-termux-app-ux-UxShellActivity(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
    .locals 0
    .param p1, "service"    # Lcom/termux/app/TermuxService;
    .param p2, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 418
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxShellActivity;->reapSession(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    return-void
.end method

.method synthetic lambda$doCloseSession$3$com-termux-app-ux-UxShellActivity(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
    .locals 0
    .param p1, "service"    # Lcom/termux/app/TermuxService;
    .param p2, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 419
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxShellActivity;->reapSession(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    return-void
.end method

.method synthetic lambda$doCloseSession$4$com-termux-app-ux-UxShellActivity(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V
    .locals 0
    .param p1, "service"    # Lcom/termux/app/TermuxService;
    .param p2, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 420
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxShellActivity;->reapSession(Lcom/termux/app/TermuxService;Lcom/termux/terminal/TerminalSession;)V

    return-void
.end method

.method synthetic lambda$refreshSessionsAfterClose$5$com-termux-app-ux-UxShellActivity()V
    .locals 2

    .line 449
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->onSessionsChanged()V

    .line 450
    :cond_0
    return-void
.end method

.method synthetic lambda$writeWhenReady$1$com-termux-app-ux-UxShellActivity(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V
    .locals 1
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "attempt"    # I

    .line 357
    add-int/lit8 v0, p3, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/termux/app/ux/UxShellActivity;->writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    iget v1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    aget-object v0, v0, v1

    .line 215
    .local v0, "current":Lcom/termux/app/ux/UxPage;
    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->onBackPressed()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 216
    :cond_0
    iget v1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    if-eqz v1, :cond_1

    .line 217
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->showPage(I)V

    .line 218
    return-void

    .line 220
    :cond_1
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->moveTaskToBack(Z)Z

    .line 221
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .line 266
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 268
    invoke-static {p0}, Lcom/termux/app/ux/UxPrefs;->get(Landroid/content/Context;)Lcom/termux/app/ux/UxPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/termux/app/ux/UxPrefs;->isFollowSystemDarkMode()Z

    move-result v0

    .line 269
    .local v0, "followSystem":Z
    if-nez v0, :cond_0

    return-void

    .line 271
    :cond_0
    iget v1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 273
    .local v1, "nowDark":Z
    :goto_0
    iget-boolean v2, p0, Lcom/termux/app/ux/UxShellActivity;->mLastUiModeDark:Z

    .line 274
    .local v2, "wasDark":Z
    iput-boolean v1, p0, Lcom/termux/app/ux/UxShellActivity;->mLastUiModeDark:Z

    .line 275
    if-eq v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->recreate()V

    .line 276
    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 77
    invoke-static {p0}, Lcom/termux/app/ux/UxShellActivity;->applyNightModePreference(Landroid/content/Context;)V

    .line 78
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    # Re-extract $PREFIX when it is missing or half unpacked (fresh install / 环境重建).
    invoke-static {p0}, Lcom/termux/app/ux/UxBootstrapGate;->ensure(Landroid/app/Activity;)V

    .line 80
    invoke-static {p0}, Lcom/termux/app/ux/UxPrefs;->get(Landroid/content/Context;)Lcom/termux/app/ux/UxPrefs;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPrefs:Lcom/termux/app/ux/UxPrefs;

    .line 81
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mLastUiModeDark:Z

    .line 84
    sget v0, Lcom/termux/R$layout;->activity_ux_shell:I

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->setContentView(I)V

    .line 86
    sget v0, Lcom/termux/R$id;->ux_page_container:I

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPageContainer:Landroid/view/ViewGroup;

    .line 87
    sget v0, Lcom/termux/R$id;->ux_bottom_bar:I

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mBottomBar:Landroid/view/View;

    .line 88
    sget v0, Lcom/termux/R$id;->ux_root:I

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mRootView:Landroid/view/View;

    .line 89
    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->bindTabs()V

    .line 91
    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->ensureServiceConnected()V

    .line 93
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/termux/app/ux/UxPage;

    new-instance v1, Lcom/termux/app/ux/UxHomePage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxHomePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxFilesView;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxFilesView;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxRemotePage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxRemotePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxServicesPage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxServicesPage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxToolPage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxToolPage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxSettingsPage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxSettingsPage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxMorePage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxMorePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/termux/app/ux/UxVpnPage;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxVpnPage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    .line 99
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .local v4, "page":Lcom/termux/app/ux/UxPage;
    iget-object v5, p0, Lcom/termux/app/ux/UxShellActivity;->mPageContainer:Landroid/view/ViewGroup;

    invoke-interface {v4, p0, v5}, Lcom/termux/app/ux/UxPage;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V

    .end local v4    # "page":Lcom/termux/app/ux/UxPage;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 101
    :cond_1
    const/4 v0, 0x0

    .line 102
    .local v0, "startPage":I
    if-eqz p1, :cond_2

    .line 103
    const-string v1, "ux_current_page"

    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_2

    .line 105
    :cond_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 106
    .local v1, "intent":Landroid/content/Intent;
    if-eqz v1, :cond_3

    const-string v2, "ux_start_page"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 109
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_3
    :goto_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->showPage(I)V

    .line 200
    invoke-static {p0}, Lcom/termux/app/ux/UxPermissionGuide;->maybeShow(Landroid/app/Activity;)V

    .line 110
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 280
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mSessionRefresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mSessionRefresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 281
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    if-eqz v0, :cond_1

    .line 283
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 285
    goto :goto_0

    .line 284
    :catch_0
    move-exception v0

    .line 286
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mBoundService:Lcom/termux/app/TermuxService;

    .line 288
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 289
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .line 247
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 248
    const/16 v0, 0x29

    if-eq p1, v0, :cond_0

    return-void

    .line 249
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mStorageRequestPending:Z

    .line 250
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 251
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    instance-of v0, v0, Lcom/termux/app/ux/UxFilesView;

    if-eqz v0, :cond_2

    .line 252
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    aget-object v0, v0, v1

    check-cast v0, Lcom/termux/app/ux/UxFilesView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView;->openStorageNow()V

    goto :goto_0

    .line 254
    :cond_1
    sget v0, Lcom/termux/R$string;->ux_storage_perm_denied:I

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(I)V

    .line 256
    :cond_2
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 231
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 232
    iget-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mStorageRequestPending:Z

    if-eqz v0, :cond_0

    .line 233
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 234
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mStorageRequestPending:Z

    .line 235
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    instance-of v0, v0, Lcom/termux/app/ux/UxFilesView;

    if-eqz v0, :cond_0

    .line 236
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    aget-object v0, v0, v1

    check-cast v0, Lcom/termux/app/ux/UxFilesView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView;->openStorageNow()V

    .line 239
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    if-eqz v0, :cond_1

    .line 240
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    iget v1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    aget-object v0, v0, v1

    .line 241
    .local v0, "current":Lcom/termux/app/ux/UxPage;
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/termux/app/ux/UxPage;->onSessionsChanged()V

    .line 243
    .end local v0    # "current":Lcom/termux/app/ux/UxPage;
    :cond_1
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "outState"    # Landroid/os/Bundle;

    .line 225
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 226
    const-string v0, "ux_current_page"

    iget v1, p0, Lcom/termux/app/ux/UxShellActivity;->mCurrentPage:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 227
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    .param p1, "hasFocus"    # Z

    .line 198
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onWindowFocusChanged(Z)V

    .line 199
    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/termux/app/ux/UxShellActivity;->mVncImmersive:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->applyImmersiveBars()V

    .line 200
    :cond_0
    return-void
.end method

.method public openNewTerminal()V
    .locals 3

    .line 297
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/termux/app/ux/UxShellActivity;->buildTerminalIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 298
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.termux.app.force_new_session"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 299
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V

    .line 300
    return-void
.end method

.method public openSession(Lcom/termux/terminal/TerminalSession;)V
    .locals 2
    .param p1, "session"    # Lcom/termux/terminal/TerminalSession;

    .line 304
    if-nez p1, :cond_0

    return-void

    .line 305
    :cond_0
    const/4 v0, 0x0

    iget-object v1, p1, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxShellActivity;->buildTerminalIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V

    .line 306
    return-void
.end method

.method public openTerminalAt(Ljava/io/File;)V
    .locals 2
    .param p1, "directory"    # Ljava/io/File;

    .line 310
    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 311
    .local v0, "cwd":Ljava/lang/String;
    :goto_0
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxShellActivity;->buildTerminalIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V

    .line 312
    return-void
.end method

.method public prettyPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "absolute"    # Ljava/lang/String;

    .line 633
    if-nez p1, :cond_0

    const-string v0, ""

    return-object v0

    .line 634
    :cond_0
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v0

    .line 635
    .local v0, "home":Ljava/lang/String;
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "~"

    if-eqz v1, :cond_1

    return-object v2

    .line 636
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 637
    :cond_2
    return-object p1
.end method

.method public refreshFilesPage()V
    .locals 5

    .line 622
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    if-nez v0, :cond_0

    return-void

    .line 623
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 624
    .local v3, "page":Lcom/termux/app/ux/UxPage;
    instance-of v4, v3, Lcom/termux/app/ux/UxFilesView;

    if-eqz v4, :cond_1

    .line 625
    move-object v0, v3

    check-cast v0, Lcom/termux/app/ux/UxFilesView;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxFilesView;->refresh()V

    .line 626
    return-void

    .line 623
    .end local v3    # "page":Lcom/termux/app/ux/UxPage;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 629
    :cond_2
    return-void
.end method

.method public requestStorageAccess()Z
    .locals 5

    .line 577
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->hasStorageAccess()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 578
    :cond_0
    iput-boolean v1, p0, Lcom/termux/app/ux/UxShellActivity;->mStorageRequestPending:Z

    .line 580
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-ge v0, v2, :cond_1

    .line 581
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x29

    invoke-virtual {p0, v0, v2}, Lcom/termux/app/ux/UxShellActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 584
    return v1

    .line 587
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 588
    .local v0, "allFiles":Landroid/content/Intent;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 590
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 591
    return v1

    .line 592
    :catch_0
    move-exception v2

    .line 594
    .local v2, "e":Landroid/content/ActivityNotFoundException;
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 595
    return v1

    .line 596
    :catch_1
    move-exception v1

    .line 597
    .local v1, "ignored":Landroid/content/ActivityNotFoundException;
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/termux/app/ux/UxShellActivity;->mStorageRequestPending:Z

    .line 598
    return v3
.end method

.method public runInTerminal(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "hint"    # Ljava/lang/String;

    .line 324
    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 326
    :cond_0
    if-nez p1, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 327
    .local v0, "text":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 328
    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->resolveService()Lcom/termux/app/TermuxService;

    move-result-object v3

    .line 329
    .local v3, "service":Lcom/termux/app/TermuxService;
    if-eqz v3, :cond_2

    .line 330
    nop

    .line 331
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v7

    .line 330
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/termux/app/TermuxService;->createTermuxSession(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;

    move-result-object v1

    .line 332
    .local v1, "created":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    if-eqz v1, :cond_2

    .line 333
    invoke-virtual {v1}, Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;->getTerminalSession()Lcom/termux/terminal/TerminalSession;

    move-result-object v4

    .line 334
    .local v4, "terminal":Lcom/termux/terminal/TerminalSession;
    iget-object v5, v4, Lcom/termux/terminal/TerminalSession;->mHandle:Ljava/lang/String;

    invoke-direct {p0, v2, v5}, Lcom/termux/app/ux/UxShellActivity;->buildTerminalIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V

    .line 335
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    invoke-direct {p0, v4, v2, v5}, Lcom/termux/app/ux/UxShellActivity;->writeWhenReady(Lcom/termux/terminal/TerminalSession;Ljava/lang/String;I)V

    .line 336
    return-void

    .line 340
    .end local v1    # "created":Lcom/termux/shared/termux/shell/command/runner/terminal/TermuxSession;
    .end local v3    # "service":Lcom/termux/app/TermuxService;
    .end local v4    # "terminal":Lcom/termux/terminal/TerminalSession;
    :cond_2
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getTermuxHomePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->buildTerminalIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V

    .line 341
    return-void
.end method

.method public setVncImmersive(Z)V
    .locals 3
    .param p1, "on"    # Z

    .line 168
    iput-boolean p1, p0, Lcom/termux/app/ux/UxShellActivity;->mVncImmersive:Z

    .line 169
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 170
    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->setRequestedOrientation(I)V

    .line 171
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mBottomBar:Landroid/view/View;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mBottomBar:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 172
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mRootView:Landroid/view/View;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mRootView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 173
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxShellActivity;->applyImmersiveBars()V

    goto :goto_0

    .line 175
    :cond_2
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Lcom/termux/app/ux/UxShellActivity;->setRequestedOrientation(I)V

    .line 176
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mBottomBar:Landroid/view/View;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mBottomBar:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 177
    :cond_3
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mRootView:Landroid/view/View;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mRootView:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 178
    :cond_4
    invoke-virtual {p0}, Lcom/termux/app/ux/UxShellActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 180
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxShellActivity;->mPages:[Lcom/termux/app/ux/UxPage;

    if-eqz v1, :goto_1

    const/4 v2, 0x2

    aget-object v1, v1, v2

    if-eqz v1, :goto_1

    check-cast v1, Lcom/termux/app/ux/UxRemotePage;

    invoke-virtual {v1, p1}, Lcom/termux/app/ux/UxRemotePage;->setVncFullscreen(Z)V

    :goto_1
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    # Document picker result (0x5650): handled by a static helper so it works even when
    # the UxVpnPage instance cannot be found. VPN permission (0x5651) needs no handling:
    # the service re-checks VpnService.prepare() whenever the page refreshes.
    const/16 v0, 0x5650
    if-ne p1, v0, :cond_done

    invoke-static {p0, p3}, Lcom/termux/app/ux/UxVpnPage;->handleFileResult(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_done
    return-void
.end method

.method public switchTo(I)V
    .locals 0
    .param p1, "page"    # I

    .line 163
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxShellActivity;->showPage(I)V

    .line 164
    return-void
.end method

.method public toast(I)V
    .locals 1
    .param p1, "stringResId"    # I

    .line 647
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxShellActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/termux/app/ux/UxShellActivity;->toast(Ljava/lang/String;)V

    .line 648
    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .line 641
    if-eqz p1, :cond_0

    .line 642
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 643
    :cond_0
    return-void
.end method
