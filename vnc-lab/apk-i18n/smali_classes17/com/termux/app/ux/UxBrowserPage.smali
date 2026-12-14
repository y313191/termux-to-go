.class public Lcom/termux/app/ux/UxBrowserPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxBrowserPage.java"


# static fields
.field private static final HOME_URL:Ljava/lang/String; = "https://www.bing.com/"

.field private static sPendingUrl:Ljava/lang/String;

.field private static sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;


# instance fields
.field private accent:I

.field private address:Landroid/widget/EditText;

.field private addressHadFocusOnDown:Z

.field private back:Landroid/widget/ImageView;

.field private barBg:I

.field private canGoBack:Z

.field private canGoForward:Z

.field private currentTitle:Ljava/lang/String;

.field private desktopUa:Z

.field private forward:Landroid/widget/ImageView;

.field private geckoView:Lorg/mozilla/geckoview/GeckoView;

.field private loadRequested:Z

.field private more:Landroid/widget/ImageView;

.field private noticeBar:Landroid/widget/LinearLayout;

.field private noticeText:Landroid/widget/TextView;

.field private pageBg:I

.field private pageLoading:Z

.field private progress:Landroid/widget/ProgressBar;

.field private reload:Landroid/widget/ImageView;

.field private rootLayout:Landroid/widget/LinearLayout;

.field private session:Lorg/mozilla/geckoview/GeckoSession;

.field private sessionReady:Z

.field private stroke:I

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 102
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 108
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxBrowserPage;Z)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->setLoading(Z)V

    return-void
.end method

.method static synthetic access$102(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->updateProgress(I)V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    return-void
.end method

.method static synthetic access$1300(Ljava/lang/String;)Z
    .locals 0

    .line 63
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->isDownloadUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showNotice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1502(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->verifyProxyPrefs()V

    return-void
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->copyCurrentUrl()V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleBookmark()V

    return-void
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBookmarks()V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->submitAddress()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showDownloads()V

    return-void
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->downloadCurrentLink()V

    return-void
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleUa()V

    return-void
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p0
.end method

.method static synthetic access$402(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p1
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p0
.end method

.method static synthetic access$502(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p1
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    return p0
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showMoreMenu(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->openInSystemBrowser(Ljava/lang/String;)V

    return-void
.end method

.method private applyProxyPrefs()V
    .locals 6

    .line 463
    const-string v0, "127.0.0.1"

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 465
    const-string v2, "network.proxy.type"

    .line 466
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 465
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 467
    const-string v2, "network.proxy.http"

    .line 468
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 467
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 469
    const-string v2, "network.proxy.http_port"

    .line 470
    const/16 v3, 0x46a0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 469
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 471
    const-string v2, "network.proxy.ssl"

    .line 472
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 471
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 473
    const-string v0, "network.proxy.ssl_port"

    .line 474
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 473
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 475
    const-string v0, "network.proxy.share_proxy_settings"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 476
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 475
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 477
    const-string v0, "network.proxy.no_proxies_on"

    const-string v2, ""

    .line 478
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 477
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$12;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$12;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 481
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 490
    goto :goto_0

    .line 488
    :catchall_0
    move-exception v0

    .line 489
    const-string v1, "UxProxyPrefs"

    const-string v2, "apply failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 491
    :goto_0
    return-void
.end method

.method private applyUaMode()V
    .locals 2

    .line 844
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 845
    return-void

    .line 847
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    .line 848
    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    .line 849
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 850
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    goto :goto_0

    .line 852
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 853
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 856
    :goto_0
    goto :goto_1

    .line 855
    :catchall_0
    move-exception v0

    .line 857
    :goto_1
    return-void
.end method

.method private barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;
    .locals 3

    .line 740
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 742
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 743
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 742
    invoke-virtual {p1, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 744
    if-eqz p1, :cond_0

    .line 745
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 748
    :cond_0
    goto :goto_0

    .line 747
    :catchall_0
    move-exception p1

    .line 750
    :goto_0
    :try_start_1
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 752
    goto :goto_1

    .line 751
    :catchall_1
    move-exception p1

    .line 753
    :goto_1
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 754
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rippleCircle()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 755
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 756
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 757
    return-object v0
.end method

.method private barIconLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 761
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 762
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 763
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 764
    return-object v0
.end method

.method private bmPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 879
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_bookmarks"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private copyCurrentUrl()V
    .locals 3

    .line 1081
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "clipboard"

    .line 1082
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1083
    if-eqz v0, :cond_0

    .line 1084
    const-string v1, "url"

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1085
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u590d\u5236\u7f51\u5740"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1088
    :cond_0
    goto :goto_0

    .line 1087
    :catchall_0
    move-exception v0

    .line 1089
    :goto_0
    return-void
.end method

.method private currentUrl()Ljava/lang/String;
    .locals 2

    .line 683
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_2

    .line 684
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 685
    :goto_0
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 686
    :cond_1
    return-object v0

    .line 690
    :cond_2
    goto :goto_1

    .line 689
    :catchall_0
    move-exception v0

    .line 691
    :goto_1
    const-string v0, "https://www.bing.com/"

    return-object v0
.end method

.method private static describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 3

    .line 1055
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    packed-switch v0, :pswitch_data_0

    .line 1065
    const-string p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 1061
    :pswitch_0
    const-string p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 1059
    :pswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5931\u8d25"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/termux/app/ux/UxDownloader$Task;->error:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ")"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1057
    :pswitch_2
    const-string p0, "\u5b8c\u6210"

    return-object p0

    .line 1063
    :pswitch_3
    invoke-virtual {p0}, Lcom/termux/app/ux/UxDownloader$Task;->percent()I

    move-result v0

    if-ltz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/termux/app/ux/UxDownloader$Task;->percent()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    iget-wide v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->received:J

    invoke-static {v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->humanSize(J)Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private downloadCurrentLink()V
    .locals 4

    .line 993
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 994
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 998
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 999
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v2, v1}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    move-result-object v0

    .line 1000
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5f00\u59cb\u4e0b\u8f7d\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->showNotice(Ljava/lang/String;)V

    .line 1001
    return-void

    .line 995
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u4e0b\u8f7d"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 996
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 1127
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private hideKeyboard()V
    .locals 3

    .line 728
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    .line 729
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 730
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 731
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 734
    :cond_0
    goto :goto_0

    .line 733
    :catchall_0
    move-exception v0

    .line 735
    :goto_0
    return-void
.end method

.method private hideNotice()V
    .locals 2

    .line 719
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 720
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 723
    :cond_0
    goto :goto_0

    .line 722
    :catchall_0
    move-exception v0

    .line 724
    :goto_0
    return-void
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 1070
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 1071
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1073
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 1074
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr p0, v0

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1076
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initGecko(Landroid/content/Context;)V
    .locals 7

    .line 302
    const-string v0, "-setPref"

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 307
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v2

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z

    move-result v2

    .line 314
    new-instance v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 315
    invoke-virtual {v4, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 316
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 317
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 318
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->creditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 319
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 320
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 321
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 326
    const-string v5, "dom.forms.autocomplete.formautofill=false"

    const-string v6, "extensions.formautofill.available=false"

    filled-new-array {v0, v5, v0, v6}, [Ljava/lang/String;

    move-result-object v0

    .line 327
    invoke-virtual {v4, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 331
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 332
    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v0}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 336
    if-eqz v2, :cond_0

    .line 337
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyProxyPrefs()V

    .line 340
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 341
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 342
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 345
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "desktop"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 346
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 348
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$8;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$8;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 365
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$9;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$9;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 408
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$10;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$10;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 430
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$11;

    invoke-direct {v2, p0}, Lcom/termux/app/ux/UxBrowserPage$11;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 433
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 434
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->sessionReady:Z

    .line 438
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxLocalProxy;->reload(Landroid/content/Context;)V

    .line 440
    iget-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    if-nez p1, :cond_1

    .line 441
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    .line 442
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v0, "https://www.bing.com/"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 451
    :cond_1
    goto :goto_0

    .line 444
    :catchall_0
    move-exception p1

    .line 446
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5185\u6838\u521d\u59cb\u5316\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 447
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 448
    const-string v0, "UxBrowser"

    const-string v1, "GeckoView init failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 450
    goto :goto_0

    .line 449
    :catchall_1
    move-exception p1

    .line 452
    :goto_0
    return-void
.end method

.method private isBookmarked(Ljava/lang/String;)Z
    .locals 6

    .line 912
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 913
    return v0

    .line 915
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 916
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 917
    if-ltz v5, :cond_1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 918
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 919
    const/4 p1, 0x1

    return p1

    .line 915
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 922
    :cond_3
    return v0
.end method

.method private static isDownloadUrl(Ljava/lang/String;)Z
    .locals 32

    .line 659
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 660
    return v1

    .line 662
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 663
    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 664
    if-lez v2, :cond_1

    .line 665
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 667
    :cond_1
    const-string v30, ".txt"

    const-string v31, ".bin"

    const-string v2, ".apk"

    const-string v3, ".zip"

    const-string v4, ".rar"

    const-string v5, ".7z"

    const-string v6, ".tar"

    const-string v7, ".gz"

    const-string v8, ".bz2"

    const-string v9, ".xz"

    const-string v10, ".exe"

    const-string v11, ".msi"

    const-string v12, ".dmg"

    const-string v13, ".iso"

    const-string v14, ".deb"

    const-string v15, ".rpm"

    const-string v16, ".mp3"

    const-string v17, ".mp4"

    const-string v18, ".mkv"

    const-string v19, ".avi"

    const-string v20, ".mov"

    const-string v21, ".flac"

    const-string v22, ".wav"

    const-string v23, ".pdf"

    const-string v24, ".doc"

    const-string v25, ".docx"

    const-string v26, ".xls"

    const-string v27, ".xlsx"

    const-string v28, ".ppt"

    const-string v29, ".pptx"

    filled-new-array/range {v2 .. v31}, [Ljava/lang/String;

    move-result-object v2

    .line 673
    move v3, v1

    :goto_0
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_3

    aget-object v4, v2, v3

    .line 674
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 675
    const/4 v0, 0x1

    return v0

    .line 673
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 678
    :cond_3
    return v1
.end method

.method private loadBookmarks()[Ljava/lang/String;
    .locals 4

    .line 885
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bmPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 886
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 889
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 887
    :cond_1
    :goto_0
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 890
    :catchall_0
    move-exception v1

    .line 891
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 642
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 643
    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "about:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 646
    :cond_0
    const/16 v1, 0x2e

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_1

    const/16 v1, 0x20

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 647
    :goto_0
    if-eqz v1, :cond_2

    .line 648
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 651
    :cond_2
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.bing.com/search?q="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 652
    :catchall_0
    move-exception v1

    .line 653
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 644
    :cond_3
    :goto_1
    return-object p1
.end method

.method private openInSystemBrowser(Ljava/lang/String;)V
    .locals 2

    .line 696
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 697
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 698
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 701
    goto :goto_0

    .line 699
    :catchall_0
    move-exception p1

    .line 700
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u7cfb\u7edf\u6d4f\u89c8\u5668"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 702
    :goto_0
    return-void
.end method

.method private pillBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 776
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 777
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 778
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 779
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 780
    return-object v0
.end method

.method private refreshNavButtons()V
    .locals 4

    .line 591
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1

    .line 592
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 594
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 595
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 598
    :cond_3
    goto :goto_2

    .line 597
    :catchall_0
    move-exception v0

    .line 599
    :goto_2
    return-void
.end method

.method public static requestOpenUrl(Ljava/lang/String;)V
    .locals 0

    .line 112
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 113
    return-void
.end method

.method private resolveTheme()V
    .locals 2

    .line 1096
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    .line 1097
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    .line 1098
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    .line 1099
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    .line 1100
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    .line 1101
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    .line 1102
    return-void
.end method

.method private rippleCircle()Landroid/graphics/drawable/RippleDrawable;
    .locals 4

    .line 768
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const/16 v1, 0x1a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->withAlpha(II)I

    move-result v0

    .line 769
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 770
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 771
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 772
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method private saveBookmarks([Ljava/lang/String;)V
    .locals 5

    .line 897
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 898
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 899
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 900
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 901
    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 903
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 898
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 906
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bmPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "items"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 908
    goto :goto_1

    .line 907
    :catchall_0
    move-exception p1

    .line 909
    :goto_1
    return-void
.end method

.method private setLoading(Z)V
    .locals 1

    .line 518
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    .line 520
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 521
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 524
    :cond_1
    goto :goto_1

    .line 523
    :catchall_0
    move-exception p1

    .line 525
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 526
    return-void
.end method

.method private setReloadIcon()V
    .locals 4

    .line 602
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 603
    return-void

    .line 606
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    if-eqz v0, :cond_1

    const-string v0, "ux_ic_close"

    goto :goto_0

    :cond_1
    const-string v0, "ux_ic_refresh"

    .line 607
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 608
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 607
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 609
    if-eqz v0, :cond_2

    .line 610
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 611
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 614
    :cond_2
    goto :goto_1

    .line 613
    :catchall_0
    move-exception v0

    .line 615
    :goto_1
    return-void
.end method

.method private showBookmarks()V
    .locals 10

    .line 953
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v0

    .line 954
    array-length v1, v0

    if-nez v1, :cond_0

    .line 955
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8fd8\u6ca1\u6709\u4e66\u7b7e\u3002\u6253\u5f00\u4e00\u4e2a\u7f51\u9875\u540e\uff0c\u5728 \u22ee \u83dc\u5355\u91cc\u70b9\u300c\u6dfb\u52a0\u4e66\u7b7e\u300d\u3002"

    const/4 v2, 0x0

    const-string v3, "\u4e66\u7b7e"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 956
    return-void

    .line 958
    :cond_0
    array-length v1, v0

    new-array v4, v1, [Ljava/lang/String;

    .line 959
    array-length v1, v0

    new-array v5, v1, [Ljava/lang/String;

    .line 960
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_4

    .line 961
    aget-object v3, v0, v2

    .line 962
    const/16 v6, 0x9

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 963
    if-ltz v6, :cond_1

    invoke-virtual {v3, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v3

    :goto_1
    aput-object v7, v4, v2

    .line 964
    if-ltz v6, :cond_2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    :cond_2
    aput-object v3, v5, v2

    .line 965
    aget-object v3, v4, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 966
    aget-object v3, v5, v2

    aput-object v3, v4, v2

    .line 960
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 969
    :cond_4
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$15;

    invoke-direct {v6, p0, v5}, Lcom/termux/app/ux/UxBrowserPage$15;-><init>(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$16;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$16;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v3, "\u4e66\u7b7e"

    const-string v7, "\u5173\u95ed"

    const-string v8, "\u6e05\u7a7a"

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 988
    return-void
.end method

.method private showDownloads()V
    .locals 10

    .line 1005
    new-instance v0, Ljava/util/ArrayList;

    .line 1006
    invoke-static {}, Lcom/termux/app/ux/UxDownloader;->tasks()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1007
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1008
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8fd8\u6ca1\u6709\u4e0b\u8f7d\u4efb\u52a1\u3002\u70b9\u7f51\u9875\u91cc\u7684\u6587\u4ef6\u94fe\u63a5\uff0c\u6216\u7528\u300c\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5\u300d\u5f00\u59cb\u3002"

    const/4 v2, 0x0

    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 1010
    return-void

    .line 1012
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v4, v1, [Ljava/lang/String;

    .line 1013
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v5, v1, [Ljava/lang/String;

    .line 1014
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1015
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v2, v2, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    aput-object v2, v4, v1

    .line 1016
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v1

    .line 1014
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1018
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$17;

    invoke-direct {v6, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$17;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/util/List;)V

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$18;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$18;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    const-string v7, "\u5173\u95ed"

    const-string v8, "\u6e05\u7a7a\u5df2\u5b8c\u6210"

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 1052
    return-void
.end method

.method private showMoreMenu(Landroid/view/View;)V
    .locals 9

    .line 785
    :try_start_0
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 786
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "\u4e3b\u9875"

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p1, v3, v2, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 788
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->isBookmarked(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u79fb\u9664\u4e66\u7b7e"

    goto :goto_0

    :cond_0
    const-string p1, "\u6dfb\u52a0\u4e66\u7b7e"

    .line 789
    :goto_0
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    const/4 v4, 0x4

    invoke-interface {v1, v3, v4, v2, p1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 790
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "\u4e66\u7b7e"

    const/4 v2, 0x2

    const/4 v5, 0x5

    invoke-interface {p1, v3, v5, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 791
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "\u4e0b\u8f7d\u7ba1\u7406"

    const/4 v6, 0x3

    const/4 v7, 0x6

    invoke-interface {p1, v3, v7, v6, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 792
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5"

    const/4 v8, 0x7

    invoke-interface {p1, v3, v8, v4, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 793
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    const-string v1, "\u5207\u5230\u624b\u673a\u7248 (UA)"

    goto :goto_1

    :cond_1
    const-string v1, "\u5207\u5230\u7535\u8111\u7248 (UA)"

    :goto_1
    const/16 v4, 0x8

    invoke-interface {p1, v3, v4, v5, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 794
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-interface {p1, v3, v2, v7, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 795
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "\u590d\u5236\u5f53\u524d\u7f51\u5740"

    invoke-interface {p1, v3, v6, v8, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 796
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$14;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$14;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 830
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 832
    goto :goto_2

    .line 831
    :catchall_0
    move-exception p1

    .line 833
    :goto_2
    return-void
.end method

.method private showNotice(Ljava/lang/String;)V
    .locals 1

    .line 706
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 707
    return-void

    .line 709
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 710
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 712
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 714
    goto :goto_0

    .line 713
    :catchall_0
    move-exception p1

    .line 715
    :goto_0
    return-void
.end method

.method private submitAddress()V
    .locals 2

    .line 620
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 621
    return-void

    .line 623
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 624
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 625
    return-void

    .line 627
    :cond_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 628
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 633
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 635
    goto :goto_1

    .line 634
    :catchall_0
    move-exception v1

    .line 636
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_3

    .line 637
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 639
    :cond_3
    return-void
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 1106
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1107
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1106
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1108
    if-nez p1, :cond_0

    .line 1109
    return p2

    .line 1111
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 1112
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1113
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 1115
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 1117
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1118
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1122
    :cond_2
    goto :goto_0

    .line 1121
    :catchall_0
    move-exception p1

    .line 1123
    :goto_0
    return p2
.end method

.method private toggleBookmark()V
    .locals 8

    .line 926
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 927
    const/4 v1, 0x0

    if-eqz v0, :cond_7

    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 931
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v2

    .line 932
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 933
    array-length v4, v2

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    .line 934
    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 935
    if-ltz v7, :cond_1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v6

    .line 936
    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 937
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 933
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 940
    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    array-length v2, v2

    if-ne v4, v2, :cond_6

    .line 942
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    goto :goto_3

    :cond_5
    :goto_2
    move-object v2, v0

    .line 943
    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\t"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 944
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 945
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u6dfb\u52a0\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 946
    goto :goto_4

    .line 947
    :cond_6
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 948
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u79fb\u9664\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 950
    :goto_4
    return-void

    .line 928
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u6536\u85cf"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 929
    return-void
.end method

.method private toggleUa()V
    .locals 3

    .line 861
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 863
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "desktop"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 865
    goto :goto_0

    .line 864
    :catchall_0
    move-exception v0

    .line 866
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 868
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 869
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 872
    :cond_0
    goto :goto_1

    .line 871
    :catchall_1
    move-exception v0

    .line 873
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    const-string v1, "\u5df2\u5207\u6362\u4e3a\u7535\u8111\u7248"

    goto :goto_2

    :cond_1
    const-string v1, "\u5df2\u5207\u6362\u4e3a\u624b\u673a\u7248"

    :goto_2
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 874
    return-void
.end method

.method private uaPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 838
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private updateProgress(I)V
    .locals 2

    .line 530
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    .line 531
    return-void

    .line 533
    :cond_0
    const/16 v0, 0x64

    if-lt p1, v0, :cond_1

    .line 534
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 536
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 537
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 540
    :goto_0
    goto :goto_1

    .line 539
    :catchall_0
    move-exception p1

    .line 541
    :goto_1
    return-void
.end method

.method private verifyProxyPrefs()V
    .locals 4

    .line 496
    :try_start_0
    const-string v0, "network.proxy.type"

    const-string v1, "network.proxy.http"

    const-string v2, "network.proxy.http_port"

    const-string v3, "network.proxy.ssl_port"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 497
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$13;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$13;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 499
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 514
    goto :goto_0

    .line 512
    :catchall_0
    move-exception v0

    .line 513
    const-string v1, "UxProxyPrefs"

    const-string v2, "verify failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 515
    :goto_0
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 1092
    const v0, 0xffffff

    and-int/2addr p1, v0

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 586
    const/4 p1, 0x0

    return p1
.end method

.method public onBackPressed()Z
    .locals 1

    .line 577
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v0, :cond_0

    .line 578
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    .line 579
    const/4 v0, 0x1

    return v0

    .line 581
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 117
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 119
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    .line 120
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget v5, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 122
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 129
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 130
    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-virtual {v0, v9, v11, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 132
    const-string v8, "ux_ic_back"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    .line 133
    const-string v8, "ux_ic_forward"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    .line 134
    const-string v8, "ux_ic_refresh"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    .line 135
    const-string v8, "ux_ic_more"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    .line 137
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    .line 141
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 142
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 143
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/4 v10, 0x2

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 144
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/high16 v10, 0x41580000    # 13.5f

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 145
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 146
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v10, "\u8f93\u5165\u7f51\u5740\u6216\u641c\u7d22"

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 147
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 148
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    const/high16 v12, 0x41100000    # 9.0f

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    invoke-virtual {v8, v11, v13, v14, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 149
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 150
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 152
    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 153
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 154
    iget-object v14, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 162
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$1;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$1;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 181
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$2;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$2;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 193
    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v8, 0x1010078

    invoke-direct {v0, v2, v4, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    .line 194
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 195
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 196
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 197
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v14, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 196
    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$3;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$3;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$4;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$4;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$5;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$5;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$6;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$6;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 233
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    .line 234
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 235
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 236
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-virtual {v0, v8, v14, v15, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 237
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 238
    const/high16 v8, 0x1f000000

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 239
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 240
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 242
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    .line 243
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 244
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 245
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    const-string v8, "\u6b64\u7ad9\u663e\u793a\u4e0d\u5168\uff0c\u5efa\u8bae\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 250
    const-string v8, "\u7528\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 251
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 252
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 253
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 254
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 255
    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {v1, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {v1, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {v1, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v0, v8, v10, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 256
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 257
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 258
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 259
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 262
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 263
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    new-instance v7, Lcom/termux/app/ux/UxBrowserPage$7;

    invoke-direct {v7, v1}, Lcom/termux/app/ux/UxBrowserPage$7;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 269
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 273
    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 274
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 275
    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 274
    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    .line 278
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7}, Lorg/mozilla/geckoview/GeckoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    :try_start_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/GeckoView;->setImportantForAutofill(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    goto :goto_0

    .line 286
    :catchall_0
    move-exception v0

    .line 288
    :goto_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->initGecko(Landroid/content/Context;)V

    .line 292
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->root:Landroid/view/View;

    .line 293
    if-eqz v3, :cond_0

    .line 294
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 296
    :cond_0
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 566
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 568
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 569
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 572
    :cond_0
    goto :goto_0

    .line 571
    :catchall_0
    move-exception v0

    .line 573
    :goto_0
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 545
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 546
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 548
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 549
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 552
    :cond_0
    goto :goto_0

    .line 551
    :catchall_0
    move-exception v0

    .line 554
    :goto_0
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 555
    const/4 v1, 0x0

    sput-object v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 556
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_1

    .line 558
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 560
    goto :goto_1

    .line 559
    :catchall_1
    move-exception v0

    .line 562
    :cond_1
    :goto_1
    return-void
.end method
