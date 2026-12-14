.class public Lcom/termux/app/ux/UxBrowserPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxBrowserPage.java"


# static fields
.field private static final HOME_URL:Ljava/lang/String; = "https://www.bing.com/"

.field private static sPendingUrl:Ljava/lang/String;

.field private static sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;


# instance fields
.field private accent:I

.field private activeTab:I

.field private address:Landroid/widget/EditText;

.field private addressHadFocusOnDown:Z

.field private back:Landroid/widget/ImageView;

.field private barBg:I

.field private bottomBar:Landroid/widget/LinearLayout;

.field private canGoBack:Z

.field private canGoForward:Z

.field private contentWrap:Landroid/widget/FrameLayout;

.field private currentTitle:Ljava/lang/String;

.field private desktopUa:Z

.field private forward:Landroid/widget/ImageView;

.field private geckoView:Lorg/mozilla/geckoview/GeckoView;

.field private incognito:Z

.field private loadRequested:Z

.field private more:Landroid/widget/ImageView;

.field private navBack:Landroid/widget/ImageView;

.field private navForward:Landroid/widget/ImageView;

.field private newTabView:Landroid/view/View;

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

.field private tabCounterView:Landroid/widget/TextView;

.field private final tabSessions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field private final tabTitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private textDim:I

.field private textMain:I


# direct methods
.method public constructor <init>(Lcom/termux/app/ux/UxShellActivity;)V
    .locals 0

    .line 127
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 95
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    .line 96
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    .line 122
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 128
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showMorePanel()V

    return-void
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showTabs()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxBrowserPage;Z)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->setLoading(Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->updateProgress(I)V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->recordHistory(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    return-void
.end method

.method static synthetic access$1900(Ljava/lang/String;)Z
    .locals 0

    .line 70
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->isDownloadUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showNotice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->newTab(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->verifyProxyPrefs()V

    return-void
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleBookmark()V

    return-void
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBookmarks()V

    return-void
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showDownloads()V

    return-void
.end method

.method static synthetic access$2900(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->downloadCurrentLink()V

    return-void
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p0
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleUa()V

    return-void
.end method

.method static synthetic access$302(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p1
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->copyCurrentUrl()V

    return-void
.end method

.method static synthetic access$3200(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->activateTab(I)V

    return-void
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showHistory()V

    return-void
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleIncognito()V

    return-void
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->shareCurrentUrl()V

    return-void
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBrowserSettings()V

    return-void
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxBrowserPage;)Landroid/content/SharedPreferences;
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->historyPrefs()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->submitAddress()V

    return-void
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p0
.end method

.method static synthetic access$602(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p1
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    return p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showMoreMenu(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->openInSystemBrowser(Ljava/lang/String;)V

    return-void
.end method

.method private activateTab(I)V
    .locals 2

    .line 1358
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne p1, v0, :cond_0

    goto :goto_2

    .line 1361
    :cond_0
    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1362
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1364
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1365
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1367
    goto :goto_0

    .line 1366
    :catchall_0
    move-exception v0

    .line 1368
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1369
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, p1, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string p1, ""

    :goto_1
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 1370
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1371
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 1372
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 1373
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 1374
    return-void

    .line 1359
    :cond_2
    :goto_2
    return-void
.end method

.method private applyProxyPrefs()V
    .locals 6

    .line 839
    const-string v0, "127.0.0.1"

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 841
    const-string v2, "network.proxy.type"

    .line 842
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 841
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 843
    const-string v2, "network.proxy.http"

    .line 844
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 843
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 845
    const-string v2, "network.proxy.http_port"

    .line 846
    const/16 v3, 0x46a0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 845
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 847
    const-string v2, "network.proxy.ssl"

    .line 848
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 847
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 849
    const-string v0, "network.proxy.ssl_port"

    .line 850
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 849
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 851
    const-string v0, "network.proxy.share_proxy_settings"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 852
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 851
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 853
    const-string v0, "network.proxy.no_proxies_on"

    const-string v2, ""

    .line 854
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 853
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 856
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$21;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$21;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 857
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 866
    goto :goto_0

    .line 864
    :catchall_0
    move-exception v0

    .line 865
    const-string v1, "UxProxyPrefs"

    const-string v2, "apply failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 867
    :goto_0
    return-void
.end method

.method private applyUaMode()V
    .locals 2

    .line 1749
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 1750
    return-void

    .line 1752
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    .line 1753
    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    .line 1754
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 1755
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    goto :goto_0

    .line 1757
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 1758
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1761
    :goto_0
    goto :goto_1

    .line 1760
    :catchall_0
    move-exception v0

    .line 1762
    :goto_1
    return-void
.end method

.method private barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .line 453
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method private barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;
    .locals 3

    .line 1149
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1151
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1152
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1151
    invoke-virtual {p1, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1153
    if-eqz p1, :cond_0

    .line 1154
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1157
    :cond_0
    goto :goto_0

    .line 1156
    :catchall_0
    move-exception p1

    .line 1159
    :goto_0
    :try_start_1
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1161
    goto :goto_1

    .line 1160
    :catchall_1
    move-exception p1

    .line 1162
    :goto_1
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1163
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rippleCircle()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1164
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 1165
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 1166
    return-object v0
.end method

.method private barIconLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1179
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1180
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1181
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1182
    return-object v0
.end method

.method private bindDelegates()V
    .locals 2

    .line 725
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 726
    return-void

    .line 728
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$16;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$16;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 741
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$17;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$17;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 788
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$18;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$18;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 805
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$19;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$19;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 832
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$20;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$20;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 834
    return-void
.end method

.method private bmPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 1784
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_bookmarks"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 549
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 550
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 551
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 552
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 553
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 554
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 555
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$15;

    invoke-direct {v2, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$15;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 563
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 564
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    const-string p1, "?"

    .line 565
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 567
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 568
    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 569
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 570
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 571
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 572
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 573
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 574
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42580000    # 54.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 577
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 579
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 580
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 581
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 582
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 583
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 585
    const/high16 p2, 0x40a00000    # 5.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 586
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    return-object v0
.end method

.method private buildBottomBar(Landroid/content/Context;)V
    .locals 5

    .line 358
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 359
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 360
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 361
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 360
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    .line 364
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 365
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 366
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 367
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 368
    const/high16 v2, 0x42500000    # 52.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 367
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$9;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$9;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_back"

    const-string v1, "\u7f51\u9875\u540e\u9000"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    .line 377
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$10;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$10;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_forward"

    const-string v1, "\u7f51\u9875\u524d\u8fdb"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    .line 386
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$11;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$11;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_home"

    const-string v2, "\u4e3b\u9875"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 394
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 388
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 396
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCounter()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$12;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$12;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_more"

    const-string v2, "\u83dc\u5355"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 402
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 398
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    return-void
.end method

.method private buildNewTabPage(Landroid/content/Context;)Landroid/view/View;
    .locals 14

    .line 458
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 459
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 460
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 462
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 463
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 464
    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x42380000    # 46.0f

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 465
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 469
    const-string v7, "\u6d4f\u89c8"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 471
    const-string v7, "sans-serif-medium"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 472
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 473
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 475
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 476
    const-string v7, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740\uff0c\u6216\u4ece\u4e0b\u65b9\u4e66\u7b7e\u5f00\u59cb"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 478
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 479
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v3, v8, v9, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 480
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 482
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 483
    const-string v9, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 484
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 485
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 486
    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    invoke-virtual {v3, v10, v11, v9, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 487
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 488
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 489
    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$14;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$14;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 498
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 499
    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v3

    .line 502
    array-length v9, v3

    if-lez v9, :cond_5

    .line 503
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 504
    const-string v10, "\u4e66\u7b7e"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 506
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 507
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 509
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 510
    invoke-virtual {v2, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 513
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 514
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 516
    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 517
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    nop

    .line 520
    array-length v2, v3

    const/16 v7, 0x8

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 521
    const/4 v7, 0x0

    move v9, v8

    :goto_0
    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v9, v2, :cond_4

    .line 522
    rem-int/lit8 v11, v9, 0x4

    if-nez v11, :cond_1

    .line 523
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 524
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 525
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 527
    if-nez v9, :cond_0

    move v12, v8

    goto :goto_1

    :cond_0
    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    :goto_1
    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 528
    invoke-virtual {v6, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    :cond_1
    aget-object v11, v3, v9

    .line 531
    const/16 v12, 0x9

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 532
    if-ltz v12, :cond_2

    invoke-virtual {v11, v8, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_2
    move-object v13, v11

    .line 533
    :goto_2
    if-ltz v12, :cond_3

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 534
    :cond_3
    invoke-direct {p0, v13, v11}, Lcom/termux/app/ux/UxBrowserPage;->bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 538
    :cond_4
    const/4 v3, 0x4

    rem-int/2addr v2, v3

    .line 539
    if-eqz v2, :cond_5

    .line 540
    nop

    :goto_3
    if-ge v2, v3, :cond_5

    .line 541
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 540
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 545
    :cond_5
    return-object v0
.end method

.method private closeTab(I)V
    .locals 3

    .line 1377
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    .line 1378
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u81f3\u5c11\u4fdd\u7559\u4e00\u4e2a\u6807\u7b7e"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1379
    return-void

    .line 1382
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1383
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1385
    :try_start_1
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1387
    goto :goto_0

    .line 1386
    :catchall_0
    move-exception p1

    .line 1388
    :goto_0
    :try_start_2
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    .line 1389
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1391
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1392
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1393
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1394
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 1395
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1396
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1398
    goto :goto_1

    .line 1397
    :catchall_1
    move-exception p1

    .line 1399
    :goto_1
    return-void
.end method

.method private copyCurrentUrl()V
    .locals 3

    .line 1986
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "clipboard"

    .line 1987
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1988
    if-eqz v0, :cond_0

    .line 1989
    const-string v1, "url"

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1990
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u590d\u5236\u7f51\u5740"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1993
    :cond_0
    goto :goto_0

    .line 1992
    :catchall_0
    move-exception v0

    .line 1994
    :goto_0
    return-void
.end method

.method private currentUrl()Ljava/lang/String;
    .locals 2

    .line 1092
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_2

    .line 1093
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

    .line 1094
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

    .line 1095
    :cond_1
    return-object v0

    .line 1099
    :cond_2
    goto :goto_1

    .line 1098
    :catchall_0
    move-exception v0

    .line 1100
    :goto_1
    const-string v0, "https://www.bing.com/"

    return-object v0
.end method

.method private static describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 3

    .line 1960
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    packed-switch v0, :pswitch_data_0

    .line 1970
    const-string p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 1966
    :pswitch_0
    const-string p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 1964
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

    .line 1962
    :pswitch_2
    const-string p0, "\u5b8c\u6210"

    return-object p0

    .line 1968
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

    .line 1898
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 1899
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

    .line 1903
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1904
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v2, v1}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    move-result-object v0

    .line 1905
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

    .line 1906
    return-void

    .line 1900
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u4e0b\u8f7d"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1901
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 2032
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

    .line 1137
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    .line 1138
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1139
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 1140
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1143
    :cond_0
    goto :goto_0

    .line 1142
    :catchall_0
    move-exception v0

    .line 1144
    :goto_0
    return-void
.end method

.method private hideNotice()V
    .locals 2

    .line 1128
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1129
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1132
    :cond_0
    goto :goto_0

    .line 1131
    :catchall_0
    move-exception v0

    .line 1133
    :goto_0
    return-void
.end method

.method private historyPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 1615
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_history"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 592
    nop

    .line 593
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 594
    if-ltz v0, :cond_0

    .line 595
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 594
    :cond_0
    move-object v0, p0

    .line 597
    :goto_0
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 598
    if-ltz v1, :cond_1

    .line 599
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 601
    :cond_1
    const-string v1, "www."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 602
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 604
    :cond_2
    return-object v0

    .line 605
    :catchall_0
    move-exception v0

    .line 606
    return-object p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 1975
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 1976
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

    .line 1978
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 1979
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

    .line 1981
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

    .line 639
    const-string v0, "-setPref"

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 644
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v2

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z

    move-result v2

    .line 651
    new-instance v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 652
    invoke-virtual {v4, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 653
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 654
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 655
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->creditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 656
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 657
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 658
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 663
    const-string v5, "dom.forms.autocomplete.formautofill=false"

    const-string v6, "extensions.formautofill.available=false"

    filled-new-array {v0, v5, v0, v6}, [Ljava/lang/String;

    move-result-object v0

    .line 664
    invoke-virtual {v4, v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v0

    .line 668
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 669
    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v0}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    sput-object v0, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 673
    if-eqz v2, :cond_0

    .line 674
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyProxyPrefs()V

    .line 677
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 678
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 679
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 680
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 681
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 682
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 683
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v2, "\u65b0\u6807\u7b7e"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 684
    iput v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 687
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "desktop"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 688
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 690
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 692
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 693
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->sessionReady:Z

    .line 697
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxLocalProxy;->reload(Landroid/content/Context;)V

    .line 699
    iget-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    if-nez p1, :cond_1

    .line 700
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    .line 701
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v0, "https://www.bing.com/"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 710
    :cond_1
    goto :goto_0

    .line 703
    :catchall_0
    move-exception p1

    .line 705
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

    .line 706
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 707
    const-string v0, "UxBrowser"

    const-string v1, "GeckoView init failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 709
    goto :goto_0

    .line 708
    :catchall_1
    move-exception p1

    .line 711
    :goto_0
    return-void
.end method

.method private isBookmarked(Ljava/lang/String;)Z
    .locals 6

    .line 1817
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1818
    return v0

    .line 1820
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 1821
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 1822
    if-ltz v5, :cond_1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 1823
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1824
    const/4 p1, 0x1

    return p1

    .line 1820
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1827
    :cond_3
    return v0
.end method

.method private static isDownloadUrl(Ljava/lang/String;)Z
    .locals 32

    .line 1068
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1069
    return v1

    .line 1071
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1072
    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 1073
    if-lez v2, :cond_1

    .line 1074
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1076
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

    .line 1082
    move v3, v1

    :goto_0
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_3

    aget-object v4, v2, v3

    .line 1083
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1084
    const/4 v0, 0x1

    return v0

    .line 1082
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1087
    :cond_3
    return v1
.end method

.method private loadBookmarks()[Ljava/lang/String;
    .locals 4

    .line 1790
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bmPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1791
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1794
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1792
    :cond_1
    :goto_0
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1795
    :catchall_0
    move-exception v1

    .line 1796
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private loadHistory()[Ljava/lang/String;
    .locals 7

    .line 1646
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->historyPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1647
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 1650
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1651
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 1652
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 1653
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1651
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1656
    :cond_2
    new-array v1, v0, [Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1

    .line 1648
    :cond_3
    :goto_1
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1657
    :catchall_0
    move-exception v1

    .line 1658
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private menuDivider(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 1317
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1318
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1319
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 1320
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1321
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1322
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1323
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1324
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1325
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1326
    return-void
.end method

.method private menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1291
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1292
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1293
    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1294
    sget p3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1295
    const/high16 p3, 0x41900000    # 18.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1296
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1297
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1298
    new-instance p3, Lcom/termux/app/ux/UxBrowserPage$31;

    invoke-direct {p3, p0, p2, p4}, Lcom/termux/app/ux/UxBrowserPage$31;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/PopupWindow;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1312
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1314
    return-void
.end method

.method private navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 4

    .line 406
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 407
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p1

    .line 408
    if-eqz p1, :cond_0

    .line 409
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 411
    :cond_0
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 412
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 413
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 414
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 415
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 416
    return-object v0
.end method

.method private newTab(Ljava/lang/String;)V
    .locals 4

    .line 1337
    :try_start_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 1338
    sget-object v1, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1339
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1340
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1341
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v3, "\u65b0\u6807\u7b7e"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1342
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1343
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1344
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1345
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1346
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1347
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    goto :goto_0

    .line 1349
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 1351
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1354
    goto :goto_1

    .line 1352
    :catchall_0
    move-exception p1

    .line 1353
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u65b0\u5efa\u6807\u7b7e\u5931\u8d25"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1355
    :goto_1
    return-void
.end method

.method private normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1051
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1052
    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "about:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1055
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

    .line 1056
    :goto_0
    if-eqz v1, :cond_2

    .line 1057
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1060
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

    .line 1061
    :catchall_0
    move-exception v1

    .line 1062
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1053
    :cond_3
    :goto_1
    return-object p1
.end method

.method private openInSystemBrowser(Ljava/lang/String;)V
    .locals 2

    .line 1105
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1106
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1107
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1110
    goto :goto_0

    .line 1108
    :catchall_0
    move-exception p1

    .line 1109
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u7cfb\u7edf\u6d4f\u89c8\u5668"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1111
    :goto_0
    return-void
.end method

.method private panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 1568
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1569
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1570
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1571
    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1572
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1573
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1574
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1575
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$43;

    invoke-direct {v2, p0, p1, p4}, Lcom/termux/app/ux/UxBrowserPage$43;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1588
    new-instance p1, Landroid/widget/ImageView;

    iget-object p4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1589
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p2

    .line 1590
    if-eqz p2, :cond_0

    .line 1591
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1593
    :cond_0
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1594
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x41b80000    # 23.0f

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p4

    invoke-direct {p2, v2, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1596
    new-instance p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1597
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1598
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1599
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1600
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1601
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1602
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1604
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1605
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1607
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1609
    return-object v0
.end method

.method private panelRow()Landroid/widget/LinearLayout;
    .locals 2

    .line 1553
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1554
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1555
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1556
    return-object v0
.end method

.method private pillBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1194
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1195
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1196
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1197
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1198
    return-object v0
.end method

.method private recordHistory(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1619
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    if-nez v0, :cond_7

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "about:blank"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 1620
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 1624
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    :goto_0
    move-object p2, p1

    :goto_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\t"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1626
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadHistory()[Ljava/lang/String;

    move-result-object p2

    .line 1627
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1628
    nop

    .line 1629
    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_2
    if-ge v3, v2, :cond_6

    aget-object v5, p2, v3

    .line 1630
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1631
    goto :goto_3

    .line 1633
    :cond_3
    const/16 v6, 0xc7

    if-lt v4, v6, :cond_4

    .line 1634
    goto :goto_4

    .line 1636
    :cond_4
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1637
    add-int/lit8 v4, v4, 0x1

    .line 1629
    :cond_5
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1639
    :cond_6
    :goto_4
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->historyPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "items"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1641
    goto :goto_5

    .line 1640
    :catchall_0
    move-exception p1

    .line 1642
    :goto_5
    return-void

    .line 1621
    :cond_7
    :goto_6
    return-void
.end method

.method private refreshAddressDisplay()V
    .locals 2

    .line 625
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 628
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 629
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 633
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 634
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 635
    return-void

    .line 630
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 631
    return-void

    .line 626
    :cond_5
    :goto_2
    return-void
.end method

.method private refreshNavButtons()V
    .locals 4

    .line 1000
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1

    .line 1001
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1003
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 1004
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

    .line 1007
    :cond_3
    goto :goto_2

    .line 1006
    :catchall_0
    move-exception v0

    .line 1008
    :goto_2
    return-void
.end method

.method private refreshTabCounter()V
    .locals 3

    .line 447
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 448
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    :cond_0
    return-void
.end method

.method public static requestOpenUrl(Ljava/lang/String;)V
    .locals 0

    .line 132
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 133
    return-void
.end method

.method private resDrawable(Ljava/lang/String;)I
    .locals 3

    .line 1171
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1172
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1171
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1173
    :catchall_0
    move-exception p1

    .line 1174
    const/4 p1, 0x0

    return p1
.end method

.method private resolveTheme()V
    .locals 2

    .line 2001
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    .line 2002
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    .line 2003
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    .line 2004
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    .line 2005
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    .line 2006
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    .line 2007
    return-void
.end method

.method private rippleCircle()Landroid/graphics/drawable/RippleDrawable;
    .locals 4

    .line 1186
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const/16 v1, 0x1a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->withAlpha(II)I

    move-result v0

    .line 1187
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1188
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1189
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1190
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method private rowLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1560
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1562
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1563
    return-object v0
.end method

.method private saveBookmarks([Ljava/lang/String;)V
    .locals 5

    .line 1802
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1803
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 1804
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 1805
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 1806
    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1808
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1803
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1811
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

    .line 1813
    goto :goto_1

    .line 1812
    :catchall_0
    move-exception p1

    .line 1814
    :goto_1
    return-void
.end method

.method private selectableBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 1730
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 1731
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_0

    .line 1733
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1736
    :cond_0
    goto :goto_0

    .line 1735
    :catchall_0
    move-exception v0

    .line 1737
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private setBottomBarVisible(Z)V
    .locals 4

    .line 969
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_bottom_bar"

    const-string v2, "id"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 970
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 969
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 971
    if-nez v0, :cond_0

    .line 972
    return-void

    .line 974
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 975
    if-nez v0, :cond_1

    .line 976
    return-void

    .line 978
    :cond_1
    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 979
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 980
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 981
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 982
    if-lez v0, :cond_4

    .line 983
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 984
    if-eqz v0, :cond_4

    .line 985
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 990
    :cond_4
    goto :goto_2

    .line 989
    :catchall_0
    move-exception p1

    .line 991
    :goto_2
    return-void
.end method

.method private setLoading(Z)V
    .locals 1

    .line 894
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    .line 896
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 897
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

    .line 900
    :cond_1
    goto :goto_1

    .line 899
    :catchall_0
    move-exception p1

    .line 901
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 902
    return-void
.end method

.method private setReloadIcon()V
    .locals 4

    .line 1011
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 1012
    return-void

    .line 1015
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    if-eqz v0, :cond_1

    const-string v0, "ux_ic_close"

    goto :goto_0

    :cond_1
    const-string v0, "ux_ic_refresh"

    .line 1016
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1017
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1016
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1018
    if-eqz v0, :cond_2

    .line 1019
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1020
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1023
    :cond_2
    goto :goto_1

    .line 1022
    :catchall_0
    move-exception v0

    .line 1024
    :goto_1
    return-void
.end method

.method private shareCurrentUrl()V
    .locals 6

    .line 1695
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 1696
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "about:blank"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_3

    .line 1701
    :cond_0
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1702
    const-string v3, "text/plain"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1703
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    move-object v3, v0

    .line 1704
    :goto_1
    const-string v4, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1705
    const-string v4, "android.intent.extra.TEXT"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1706
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v3, "\u5206\u4eab\u7f51\u9875"

    invoke-static {v2, v3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1709
    goto :goto_2

    .line 1707
    :catchall_0
    move-exception v0

    .line 1708
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u6ca1\u6709\u53ef\u7528\u7684\u5206\u4eab\u5e94\u7528"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1710
    :goto_2
    return-void

    .line 1697
    :cond_3
    :goto_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u6ca1\u6709\u53ef\u5206\u4eab\u7684\u7f51\u9875"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1698
    return-void
.end method

.method private showBookmarks()V
    .locals 10

    .line 1858
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v0

    .line 1859
    array-length v1, v0

    if-nez v1, :cond_0

    .line 1860
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8fd8\u6ca1\u6709\u4e66\u7b7e\u3002\u6253\u5f00\u4e00\u4e2a\u7f51\u9875\u540e\uff0c\u5728 \u22ee \u83dc\u5355\u91cc\u70b9\u300c\u6dfb\u52a0\u4e66\u7b7e\u300d\u3002"

    const/4 v2, 0x0

    const-string v3, "\u4e66\u7b7e"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 1861
    return-void

    .line 1863
    :cond_0
    array-length v1, v0

    new-array v4, v1, [Ljava/lang/String;

    .line 1864
    array-length v1, v0

    new-array v5, v1, [Ljava/lang/String;

    .line 1865
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_4

    .line 1866
    aget-object v3, v0, v2

    .line 1867
    const/16 v6, 0x9

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 1868
    if-ltz v6, :cond_1

    invoke-virtual {v3, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v3

    :goto_1
    aput-object v7, v4, v2

    .line 1869
    if-ltz v6, :cond_2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    :cond_2
    aput-object v3, v5, v2

    .line 1870
    aget-object v3, v4, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1871
    aget-object v3, v5, v2

    aput-object v3, v4, v2

    .line 1865
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1874
    :cond_4
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$47;

    invoke-direct {v6, p0, v5}, Lcom/termux/app/ux/UxBrowserPage$47;-><init>(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$48;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$48;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v3, "\u4e66\u7b7e"

    const-string v7, "\u5173\u95ed"

    const-string v8, "\u6e05\u7a7a"

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 1893
    return-void
.end method

.method private showBrowserSettings()V
    .locals 4

    .line 1713
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 1714
    const-string v1, "\u6e05\u9664\u6570\u636e"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 1715
    const-string v1, "\u5173\u95ed"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 1716
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$46;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$46;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 1722
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f53\u524d UA\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1723
    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v3, :cond_0

    const-string v3, "\u7535\u8111\u7248"

    goto :goto_0

    :cond_0
    const-string v3, "\u624b\u673a\u7248"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff08\u7528\u83dc\u5355\u91cc\u7684\u300c\u7535\u8111\u6a21\u5f0f\u300d\u5207\u6362\uff09\n\u6e05\u9664\u6570\u636e\u4f1a\u5220\u9664\u6d4f\u89c8\u5386\u53f2\uff0c\u4e0d\u5f71\u54cd\u4e66\u7b7e\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1722
    const-string v3, "\u6d4f\u89c8\u5668\u8bbe\u7f6e"

    invoke-static {v1, v3, v2, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 1725
    return-void
.end method

.method private showDownloads()V
    .locals 10

    .line 1910
    new-instance v0, Ljava/util/ArrayList;

    .line 1911
    invoke-static {}, Lcom/termux/app/ux/UxDownloader;->tasks()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1912
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1913
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8fd8\u6ca1\u6709\u4e0b\u8f7d\u4efb\u52a1\u3002\u70b9\u7f51\u9875\u91cc\u7684\u6587\u4ef6\u94fe\u63a5\uff0c\u6216\u7528\u300c\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5\u300d\u5f00\u59cb\u3002"

    const/4 v2, 0x0

    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 1915
    return-void

    .line 1917
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v4, v1, [Ljava/lang/String;

    .line 1918
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v5, v1, [Ljava/lang/String;

    .line 1919
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1920
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxDownloader$Task;

    iget-object v2, v2, Lcom/termux/app/ux/UxDownloader$Task;->name:Ljava/lang/String;

    aput-object v2, v4, v1

    .line 1921
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/termux/app/ux/UxDownloader$Task;

    invoke-static {v2}, Lcom/termux/app/ux/UxBrowserPage;->describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v1

    .line 1919
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1923
    :cond_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$49;

    invoke-direct {v6, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$49;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/util/List;)V

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$50;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$50;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    const-string v7, "\u5173\u95ed"

    const-string v8, "\u6e05\u7a7a\u5df2\u5b8c\u6210"

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 1957
    return-void
.end method

.method private showHistory()V
    .locals 10

    .line 1663
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadHistory()[Ljava/lang/String;

    move-result-object v0

    .line 1664
    array-length v1, v0

    if-nez v1, :cond_0

    .line 1665
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8fd8\u6ca1\u6709\u6d4f\u89c8\u8bb0\u5f55\u3002\n\u5f00\u542f\u65e0\u75d5\u540e\u4e0d\u4f1a\u8bb0\u5f55\u5386\u53f2\u3002"

    const/4 v2, 0x0

    const-string v3, "\u5386\u53f2"

    invoke-static {v0, v3, v1, v2}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;

    .line 1666
    return-void

    .line 1668
    :cond_0
    array-length v1, v0

    new-array v4, v1, [Ljava/lang/String;

    .line 1669
    array-length v1, v0

    new-array v5, v1, [Ljava/lang/String;

    .line 1670
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_3

    .line 1671
    aget-object v3, v0, v2

    const/16 v6, 0x9

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 1672
    if-ltz v3, :cond_1

    aget-object v6, v0, v2

    invoke-virtual {v6, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_1
    aget-object v6, v0, v2

    :goto_1
    aput-object v6, v4, v2

    .line 1673
    if-ltz v3, :cond_2

    aget-object v6, v0, v2

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v6, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    aget-object v3, v0, v2

    :goto_2
    aput-object v3, v5, v2

    .line 1670
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1675
    :cond_3
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$44;

    invoke-direct {v6, p0, v5}, Lcom/termux/app/ux/UxBrowserPage$44;-><init>(Lcom/termux/app/ux/UxBrowserPage;[Ljava/lang/String;)V

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$45;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$45;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v3, "\u5386\u53f2"

    const-string v7, "\u5173\u95ed"

    const-string v8, "\u6e05\u7a7a"

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 1686
    return-void
.end method

.method private showMoreMenu(Landroid/view/View;)V
    .locals 9

    .line 1207
    :try_start_0
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 1208
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1209
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1210
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1211
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1212
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1213
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1214
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1215
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1217
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->isBookmarked(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u79fb\u9664\u4e66\u7b7e"

    goto :goto_0

    :cond_0
    const-string v3, "\u6dfb\u52a0\u4e66\u7b7e"

    .line 1219
    :goto_0
    const-string v4, "\u4e3b\u9875"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$23;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxBrowserPage$23;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v4, v6}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1226
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$24;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$24;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1231
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1232
    const-string v3, "\u4e66\u7b7e"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$25;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$25;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1237
    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$26;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$26;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1242
    const-string v3, "\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$27;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$27;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1247
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1248
    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v3, :cond_1

    const-string v3, "\u5207\u5230\u624b\u673a\u7248"

    goto :goto_1

    :cond_1
    const-string v3, "\u5207\u5230\u7535\u8111\u7248"

    :goto_1
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$28;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$28;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1253
    const-string v3, "\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$29;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$29;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1258
    const-string v3, "\u590d\u5236\u5f53\u524d\u7f51\u5740"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$30;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$30;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1264
    const/high16 v3, 0x43460000    # 198.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    .line 1265
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 1266
    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 1267
    const/4 v4, -0x2

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 1268
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1269
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1270
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1271
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1272
    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 1276
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1277
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 1276
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1278
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v1

    .line 1279
    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 1280
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1281
    iget-object v6, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v6}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1282
    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    sub-int/2addr v6, v3

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    sub-int/2addr v6, v3

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1283
    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    aget v2, v4, v2

    sub-int/2addr v2, v1

    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1284
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1, v5, v3, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1286
    goto :goto_2

    .line 1285
    :catchall_0
    move-exception p1

    .line 1287
    :goto_2
    return-void
.end method

.method private showMorePanel()V
    .locals 15

    .line 1448
    :try_start_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1449
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1451
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1452
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1453
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1454
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1455
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 1456
    const/16 v5, 0x8

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v4, v5, v6

    aput v4, v5, v1

    const/4 v7, 0x2

    aput v4, v5, v7

    const/4 v7, 0x3

    aput v4, v5, v7

    const/4 v4, 0x4

    const/4 v7, 0x0

    aput v7, v5, v4

    const/4 v4, 0x5

    aput v7, v5, v4

    const/4 v4, 0x6

    aput v7, v5, v4

    const/4 v8, 0x7

    aput v7, v5, v8

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1457
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1458
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-virtual {v2, v5, v7, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1460
    new-instance v3, Landroid/view/View;

    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1461
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1462
    sget v7, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1463
    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1464
    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1465
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42100000    # 36.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-direct {v5, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1466
    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1467
    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1469
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1470
    const-string v5, "ux_ic_bm_bookmark"

    const-string v7, "\u4e66\u7b7e"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$34;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$34;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1473
    const-string v5, "ux_ic_bm_history"

    const-string v7, "\u5386\u53f2"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$35;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$35;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1476
    const-string v5, "ux_ic_bm_download"

    const-string v7, "\u4e0b\u8f7d"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$36;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$36;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1479
    const-string v5, "ux_ic_bm_incognito"

    const-string v7, "\u65e0\u75d5"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$37;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$37;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1482
    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1484
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1485
    const-string v5, "ux_ic_bm_share"

    const-string v7, "\u5206\u4eab"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$38;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$38;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1488
    const-string v5, "ux_ic_bm_bookmark_add"

    const-string v7, "\u6dfb\u52a0\u4e66\u7b7e"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$39;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$39;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1491
    const-string v5, "ux_ic_bm_desktop"

    const-string v7, "\u7535\u8111\u6a21\u5f0f"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$40;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$40;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1494
    const-string v5, "ux_ic_bm_settings"

    const-string v7, "\u8bbe\u7f6e"

    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$41;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$41;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v0, v5, v7, v9}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1497
    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1500
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1501
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1502
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1503
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1505
    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1506
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1508
    new-instance v4, Landroid/view/View;

    iget-object v10, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1509
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v6, v1, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1511
    new-instance v4, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1512
    const-string v10, "\u2022"

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1513
    const/high16 v10, 0x41900000    # 18.0f

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1514
    iget v10, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1515
    const/16 v10, 0x11

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1516
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-direct {p0, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    invoke-direct {p0, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1518
    new-instance v4, Landroid/view/View;

    iget-object v12, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1519
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v6, v1, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1521
    new-instance v4, Landroid/widget/TextView;

    iget-object v11, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1522
    const-string v11, "\u25be"

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1523
    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1524
    iget v11, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1525
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1526
    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-virtual {v4, v9, v6, v8, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1527
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1528
    const-string v1, "\u6536\u8d77"

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1529
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$42;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$42;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1537
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41e00000    # 28.0f

    invoke-direct {p0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-direct {v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1539
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1540
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1541
    if-eqz v1, :cond_0

    .line 1542
    const/16 v2, 0x50

    invoke-virtual {v1, v2}, Landroid/view/Window;->setGravity(I)V

    .line 1543
    invoke-virtual {v1, v5, v7}, Landroid/view/Window;->setLayout(II)V

    .line 1545
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1547
    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1549
    goto :goto_0

    .line 1548
    :catchall_0
    move-exception v0

    .line 1550
    :goto_0
    return-void
.end method

.method private showNewTabPage()V
    .locals 2

    .line 1433
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1434
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1437
    :cond_0
    goto :goto_0

    .line 1436
    :catchall_0
    move-exception v0

    .line 1438
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 1439
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1441
    :cond_1
    return-void
.end method

.method private showNotice(Ljava/lang/String;)V
    .locals 1

    .line 1115
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1116
    return-void

    .line 1118
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 1119
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1121
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1123
    goto :goto_0

    .line 1122
    :catchall_0
    move-exception p1

    .line 1124
    :goto_0
    return-void
.end method

.method private showTabs()V
    .locals 15

    .line 1403
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 1404
    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v3, v2, [Ljava/lang/String;

    .line 1405
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const-string v6, "\u65b0\u6807\u7b7e"

    if-ge v5, v0, :cond_3

    .line 1406
    iget-object v7, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1407
    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_1

    :cond_0
    move-object v6, v7

    goto :goto_2

    .line 1408
    :cond_1
    :goto_1
    nop

    .line 1410
    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget v8, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne v5, v8, :cond_2

    const-string v8, "\u25cf "

    goto :goto_3

    :cond_2
    const-string v8, ""

    :goto_3
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    .line 1405
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1412
    :cond_3
    if-nez v2, :cond_4

    .line 1413
    new-array v3, v1, [Ljava/lang/String;

    aput-object v6, v3, v4

    move-object v9, v3

    goto :goto_4

    .line 1412
    :cond_4
    move-object v9, v3

    .line 1417
    :goto_4
    iget-object v7, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-array v10, v4, [Ljava/lang/String;

    new-instance v11, Lcom/termux/app/ux/UxBrowserPage$32;

    invoke-direct {v11, p0}, Lcom/termux/app/ux/UxBrowserPage$32;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    new-instance v14, Lcom/termux/app/ux/UxBrowserPage$33;

    invoke-direct {v14, p0}, Lcom/termux/app/ux/UxBrowserPage$33;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v8, "\u6807\u7b7e"

    const-string v12, "\u5173\u95ed"

    const-string v13, "\u65b0\u5efa\u6807\u7b7e"

    invoke-static/range {v7 .. v14}, Lcom/termux/app/ux/UxDialog;->list(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/termux/app/ux/UxDialog$RowClick;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    .line 1428
    return-void
.end method

.method private submitAddress()V
    .locals 2

    .line 1029
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 1030
    return-void

    .line 1032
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

    .line 1033
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1034
    return-void

    .line 1036
    :cond_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1037
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1042
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1044
    goto :goto_1

    .line 1043
    :catchall_0
    move-exception v1

    .line 1045
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_3

    .line 1046
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 1048
    :cond_3
    return-void
.end method

.method private tabCount()I
    .locals 1

    .line 1331
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method private tabCounter()Landroid/view/View;
    .locals 5

    .line 421
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 422
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 423
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 424
    const-string v3, "\u6807\u7b7e"

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 425
    new-instance v3, Lcom/termux/app/ux/UxBrowserPage$13;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxBrowserPage$13;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 431
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    .line 432
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 433
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 434
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 435
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 436
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 437
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 438
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 439
    const v3, 0x3fb33333    # 1.4f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 440
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 441
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 443
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 2011
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 2012
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 2011
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 2013
    if-nez p1, :cond_0

    .line 2014
    return p2

    .line 2016
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2017
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2018
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 2020
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 2022
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 2023
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 2027
    :cond_2
    goto :goto_0

    .line 2026
    :catchall_0
    move-exception p1

    .line 2028
    :goto_0
    return p2
.end method

.method private toggleBookmark()V
    .locals 8

    .line 1831
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 1832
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

    .line 1836
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v2

    .line 1837
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1838
    array-length v4, v2

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    .line 1839
    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 1840
    if-ltz v7, :cond_1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v6

    .line 1841
    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 1842
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1838
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1845
    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    array-length v2, v2

    if-ne v4, v2, :cond_6

    .line 1847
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

    .line 1848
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

    .line 1849
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 1850
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u6dfb\u52a0\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1851
    goto :goto_4

    .line 1852
    :cond_6
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 1853
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u79fb\u9664\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1855
    :goto_4
    return-void

    .line 1833
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u6536\u85cf"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1834
    return-void
.end method

.method private toggleIncognito()V
    .locals 3

    .line 1689
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 1690
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    if-eqz v1, :cond_0

    const-string v1, "\u5df2\u5f00\u542f\u65e0\u75d5\uff1a\u4e0d\u8bb0\u5f55\u6d4f\u89c8\u5386\u53f2"

    goto :goto_0

    :cond_0
    const-string v1, "\u5df2\u5173\u95ed\u65e0\u75d5"

    :goto_0
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1691
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1692
    return-void
.end method

.method private toggleUa()V
    .locals 3

    .line 1766
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 1768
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

    .line 1770
    goto :goto_0

    .line 1769
    :catchall_0
    move-exception v0

    .line 1771
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 1773
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1774
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1777
    :cond_0
    goto :goto_1

    .line 1776
    :catchall_1
    move-exception v0

    .line 1778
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

    .line 1779
    return-void
.end method

.method private uaPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 1743
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private updateNewTabVisibility()V
    .locals 3

    .line 612
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 613
    return-void

    .line 615
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 616
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "about:blank"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 617
    :goto_1
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 618
    return-void
.end method

.method private updateProgress(I)V
    .locals 2

    .line 906
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    .line 907
    return-void

    .line 909
    :cond_0
    const/16 v0, 0x64

    if-lt p1, v0, :cond_1

    .line 910
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 912
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 913
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 916
    :goto_0
    goto :goto_1

    .line 915
    :catchall_0
    move-exception p1

    .line 917
    :goto_1
    return-void
.end method

.method private verifyProxyPrefs()V
    .locals 4

    .line 872
    :try_start_0
    const-string v0, "network.proxy.type"

    const-string v1, "network.proxy.http"

    const-string v2, "network.proxy.http_port"

    const-string v3, "network.proxy.ssl_port"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 873
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$22;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$22;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 875
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 890
    goto :goto_0

    .line 888
    :catchall_0
    move-exception v0

    .line 889
    const-string v1, "UxProxyPrefs"

    const-string v2, "verify failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 891
    :goto_0
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 1997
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

    .line 995
    const/4 p1, 0x0

    return p1
.end method

.method public onBackPressed()Z
    .locals 3

    .line 955
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v0, :cond_0

    .line 956
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    .line 957
    return v1

    .line 959
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 960
    return v1
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 137
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 139
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    .line 140
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget v5, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 142
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 147
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 148
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 149
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 150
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

    .line 152
    const-string v8, "ux_ic_back"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    .line 153
    const-string v8, "ux_ic_forward"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    .line 154
    const-string v8, "ux_ic_refresh"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    .line 155
    const-string v8, "ux_ic_more"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    .line 157
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    .line 160
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 161
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 162
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/4 v10, 0x2

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 163
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/high16 v10, 0x41580000    # 13.5f

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 164
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 165
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v10, "\u8f93\u5165\u7f51\u5740\u6216\u641c\u7d22"

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 166
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 167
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

    .line 168
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 169
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 171
    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 172
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 173
    iget-object v14, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 180
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$1;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$1;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 193
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$2;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$2;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 218
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$3;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$3;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 230
    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v8, 0x1010078

    invoke-direct {v0, v2, v4, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    .line 231
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 232
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 233
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 234
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v14, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 233
    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$4;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$4;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$5;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$5;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$6;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$6;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 263
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$7;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$7;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    .line 271
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 273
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

    .line 274
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 275
    const/high16 v8, 0x1f000000

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 276
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 277
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 279
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    .line 280
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 281
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 282
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    const-string v8, "\u6b64\u7ad9\u663e\u793a\u4e0d\u5168\uff0c\u5efa\u8bae\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 287
    const-string v8, "\u7528\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 289
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 290
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 291
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 292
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

    .line 293
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 294
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 295
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 296
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 297
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 300
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    new-instance v7, Lcom/termux/app/ux/UxBrowserPage$8;

    invoke-direct {v7, v1}, Lcom/termux/app/ux/UxBrowserPage$8;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 306
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 310
    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 311
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 312
    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 311
    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    .line 315
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    .line 319
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Lorg/mozilla/geckoview/GeckoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    :try_start_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/GeckoView;->setImportantForAutofill(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    goto :goto_0

    .line 327
    :catchall_0
    move-exception v0

    .line 329
    :goto_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 331
    :try_start_1
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget v4, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/GeckoView;->setBackgroundColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 333
    goto :goto_1

    .line 332
    :catchall_1
    move-exception v0

    .line 335
    :goto_1
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->initGecko(Landroid/content/Context;)V

    .line 339
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildNewTabPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    .line 340
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 342
    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v5, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v4, v5, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildBottomBar(Landroid/content/Context;)V

    .line 346
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->root:Landroid/view/View;

    .line 347
    if-eqz v3, :cond_0

    .line 348
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 350
    :cond_0
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 943
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 944
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 946
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 947
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 950
    :cond_0
    goto :goto_0

    .line 949
    :catchall_0
    move-exception v0

    .line 951
    :goto_0
    return-void
.end method

.method public onShow()V
    .locals 2

    .line 921
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 922
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 924
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 925
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 928
    :cond_0
    goto :goto_0

    .line 927
    :catchall_0
    move-exception v0

    .line 930
    :goto_0
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 931
    const/4 v1, 0x0

    sput-object v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 932
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_1

    .line 934
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 936
    goto :goto_1

    .line 935
    :catchall_1
    move-exception v0

    .line 938
    :cond_1
    :goto_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 939
    return-void
.end method
