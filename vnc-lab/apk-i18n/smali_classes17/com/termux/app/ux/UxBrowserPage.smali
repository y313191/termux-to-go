.class public Lcom/termux/app/ux/UxBrowserPage;
.super Lcom/termux/app/ux/UxBasePage;
.source "UxBrowserPage.java"

# interfaces
.implements Lcom/termux/app/ux/UxBrowserPages$Host;


# static fields
.field private static final HOME_URL:Ljava/lang/String; = "https://www.bing.com/"

.field private static volatile sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

.field private static volatile sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;"
        }
    .end annotation
.end field

.field private static sPendingUaReload:Z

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

.field private devPanel:Landroid/view/View;

.field private floatHost:Landroid/widget/FrameLayout;

.field private forward:Landroid/widget/ImageView;

.field private geckoView:Lorg/mozilla/geckoview/GeckoView;

.field private incognito:Z

.field private lastUrl:Ljava/lang/String;

.field private loadRequested:Z

.field private more:Landroid/widget/ImageView;

.field private navBack:Landroid/widget/ImageView;

.field private navForward:Landroid/widget/ImageView;

.field private newTabView:Landroid/view/View;

.field private noticeBar:Landroid/widget/LinearLayout;

.field private noticeText:Landroid/widget/TextView;

.field private overlayHost:Landroid/widget/FrameLayout;

.field private pageBg:I

.field private pageLoading:Z

.field private progress:Landroid/widget/ProgressBar;

.field private reload:Landroid/widget/ImageView;

.field private rootLayout:Landroid/widget/LinearLayout;

.field private session:Lorg/mozilla/geckoview/GeckoSession;

.field private sessionReady:Z

.field private stroke:I

.field private tabCounterView:Landroid/widget/TextView;

.field private tabRows:Landroid/widget/LinearLayout;

.field private tabScrim:Landroid/view/View;

.field private tabScroll:Landroid/widget/ScrollView;

.field private final tabSessions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field private tabSheet:Landroid/widget/LinearLayout;

.field private tabSheetHost:Landroid/widget/FrameLayout;

.field private tabSheetShown:Z

.field private final tabTitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final tabUrls:Ljava/util/List;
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

    .line 148
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBasePage;-><init>(Lcom/termux/app/ux/UxShellActivity;)V

    .line 97
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    .line 98
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    .line 99
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    .line 141
    const-string p1, ""

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 143
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 149
    return-void
.end method

.method static synthetic access$000(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/EditText;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p0
.end method

.method static synthetic access$1102(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showMorePanel()V

    return-void
.end method

.method static synthetic access$1300(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    return-void
.end method

.method static synthetic access$1500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showTabSheet()V

    return-void
.end method

.method static synthetic access$1600(Lcom/termux/app/ux/UxBrowserPage;)Landroid/view/View;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/termux/app/ux/UxBrowserPage;Z)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->setLoading(Z)V

    return-void
.end method

.method static synthetic access$1900(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->updateProgress(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    return-void
.end method

.method static synthetic access$2000(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/termux/app/ux/UxBrowserPage;)Ljava/util/List;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2300(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 72
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lcom/termux/app/ux/UxBrowserPage;)Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2402(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    return-void
.end method

.method static synthetic access$2600(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->recordHistory(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    return-void
.end method

.method static synthetic access$2800(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    return-void
.end method

.method static synthetic access$2900(Ljava/lang/String;)Z
    .locals 0

    .line 72
    invoke-static {p0}, Lcom/termux/app/ux/UxBrowserPage;->isDownloadUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p0
.end method

.method static synthetic access$3000(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage;->showDownloadConfirm(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$302(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->addressHadFocusOnDown:Z

    return p1
.end method

.method static synthetic access$3100(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoView;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->newTab(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->verifyProxyPrefs()V

    return-void
.end method

.method static synthetic access$3400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleBookmark()V

    return-void
.end method

.method static synthetic access$3500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBookmarks()V

    return-void
.end method

.method static synthetic access$3600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showDownloads()V

    return-void
.end method

.method static synthetic access$3700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->downloadCurrentLink()V

    return-void
.end method

.method static synthetic access$3800(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleUa()V

    return-void
.end method

.method static synthetic access$3900(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->copyCurrentUrl()V

    return-void
.end method

.method static synthetic access$400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->submitAddress()V

    return-void
.end method

.method static synthetic access$4000(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showDevTools()V

    return-void
.end method

.method static synthetic access$4100(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$4200(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->activateTab(I)V

    return-void
.end method

.method static synthetic access$4300(Lcom/termux/app/ux/UxBrowserPage;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->closeTabFromSheet(I)V

    return-void
.end method

.method static synthetic access$4400(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showHistory()V

    return-void
.end method

.method static synthetic access$4500(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->toggleIncognito()V

    return-void
.end method

.method static synthetic access$4600(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->shareCurrentUrl()V

    return-void
.end method

.method static synthetic access$4700(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showBrowserSettings()V

    return-void
.end method

.method static synthetic access$4800(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    .locals 0

    .line 72
    invoke-static {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    return-void
.end method

.method static synthetic access$4900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->promptTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/termux/app/ux/UxBrowserPage;)Lorg/mozilla/geckoview/GeckoSession;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-object p0
.end method

.method static synthetic access$5000()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1

    .line 72
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    return-object v0
.end method

.method static synthetic access$5002(Lorg/mozilla/geckoview/GeckoResult;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    .line 72
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    return-object p0
.end method

.method static synthetic access$5100()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;
    .locals 1

    .line 72
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    return-object v0
.end method

.method static synthetic access$5102(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;
    .locals 0

    .line 72
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    return-object p0
.end method

.method static synthetic access$5200(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showNotice(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5300(Lcom/termux/app/ux/UxBrowserPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    return-void
.end method

.method static synthetic access$5400(Lcom/termux/app/ux/UxBrowserPage;)Landroid/widget/FrameLayout;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$600(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p0
.end method

.method static synthetic access$602(Lcom/termux/app/ux/UxBrowserPage;Z)Z
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoForward:Z

    return p1
.end method

.method static synthetic access$700(Lcom/termux/app/ux/UxBrowserPage;)Z
    .locals 0

    .line 72
    iget-boolean p0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    return p0
.end method

.method static synthetic access$800(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showMoreMenu(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$900(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->openInSystemBrowser(Ljava/lang/String;)V

    return-void
.end method

.method private activateTab(I)V
    .locals 2

    .line 1691
    if-ltz p1, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne p1, v0, :cond_0

    goto :goto_2

    .line 1694
    :cond_0
    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1695
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1696
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, ""

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 1697
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    :cond_2
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 1698
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1700
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1701
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1703
    goto :goto_1

    .line 1702
    :catchall_0
    move-exception p1

    .line 1704
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 1705
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1706
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1707
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 1708
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 1709
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 1710
    return-void

    .line 1692
    :cond_3
    :goto_2
    return-void
.end method

.method private animateTabSwap()V
    .locals 3

    .line 775
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    if-nez v0, :cond_0

    .line 776
    return-void

    .line 778
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 779
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setAlpha(F)V

    .line 780
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 781
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 782
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 783
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 784
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 786
    goto :goto_0

    .line 785
    :catchall_0
    move-exception v0

    .line 787
    :goto_0
    return-void
.end method

.method private applyProxyPrefs()V
    .locals 6

    .line 1095
    const-string v0, "127.0.0.1"

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1097
    const-string v2, "network.proxy.type"

    .line 1098
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1097
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1099
    const-string v2, "network.proxy.http"

    .line 1100
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1099
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1101
    const-string v2, "network.proxy.http_port"

    .line 1102
    const/16 v3, 0x46a0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1101
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1103
    const-string v2, "network.proxy.ssl"

    .line 1104
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1103
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1105
    const-string v0, "network.proxy.ssl_port"

    .line 1106
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1105
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1107
    const-string v0, "network.proxy.share_proxy_settings"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1108
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1107
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1109
    const-string v0, "network.proxy.no_proxies_on"

    const-string v2, ""

    .line 1110
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1109
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1112
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$22;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$22;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1113
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1122
    goto :goto_0

    .line 1120
    :catchall_0
    move-exception v0

    .line 1121
    const-string v1, "UxProxyPrefs"

    const-string v2, "apply failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1123
    :goto_0
    return-void
.end method

.method private applyUaMode()V
    .locals 2

    .line 2939
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 2940
    return-void

    .line 2942
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    .line 2943
    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    .line 2944
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 2945
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    goto :goto_0

    .line 2947
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 2948
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2951
    :goto_0
    goto :goto_1

    .line 2950
    :catchall_0
    move-exception v0

    .line 2952
    :goto_1
    return-void
.end method

.method private barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .line 581
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method private barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;
    .locals 3

    .line 1470
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1472
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1473
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1472
    invoke-virtual {p1, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1474
    if-eqz p1, :cond_0

    .line 1475
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1478
    :cond_0
    goto :goto_0

    .line 1477
    :catchall_0
    move-exception p1

    .line 1480
    :goto_0
    :try_start_1
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1482
    goto :goto_1

    .line 1481
    :catchall_1
    move-exception p1

    .line 1483
    :goto_1
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1484
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rippleCircle()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1485
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 1486
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 1487
    return-object v0
.end method

.method private barIconLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1500
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1501
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1502
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1503
    return-object v0
.end method

.method private bindDelegates()V
    .locals 2

    .line 914
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 915
    return-void

    .line 917
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$18;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$18;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 948
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$19;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$19;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 1043
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$20;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$20;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 1079
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$21;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$21;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 1085
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindPromptDelegate()V

    .line 1089
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->bindSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1090
    return-void
.end method

.method private bindPromptDelegate()V
    .locals 2

    .line 2405
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 2406
    return-void

    .line 2408
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V

    .line 2762
    return-void
.end method

.method private bmPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 2974
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_bookmarks"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 677
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 678
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 679
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 680
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 681
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 682
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 683
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$16;

    invoke-direct {v2, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$16;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 691
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 692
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

    .line 693
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 694
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 695
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 696
    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 697
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 698
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 699
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 700
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 701
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 702
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42580000    # 54.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 704
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 705
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 706
    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 707
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 708
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 709
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 710
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 711
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 713
    const/high16 p2, 0x40a00000    # 5.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 714
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 715
    return-object v0
.end method

.method private browserSettings()Landroid/content/SharedPreferences;
    .locals 3

    .line 2336
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private buildBottomBar(Landroid/content/Context;)V
    .locals 5

    .line 482
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 483
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 484
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 485
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 484
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    .line 488
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 489
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 490
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 491
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 492
    const/high16 v2, 0x42500000    # 52.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 491
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$10;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$10;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_back"

    const-string v1, "\u7f51\u9875\u540e\u9000"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    .line 501
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$11;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$11;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_forward"

    const-string v1, "\u7f51\u9875\u524d\u8fdb"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    .line 510
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$12;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$12;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_home"

    const-string v2, "\u4e3b\u9875"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 518
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 512
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCounter()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$13;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$13;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_more"

    const-string v2, "\u83dc\u5355"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 526
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 522
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 527
    return-void
.end method

.method private buildNewTabPage(Landroid/content/Context;)Landroid/view/View;
    .locals 14

    .line 586
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 587
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 588
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 590
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 591
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 592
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

    .line 593
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 597
    const-string v7, "\u6d4f\u89c8"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 599
    const-string v7, "sans-serif-medium"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 600
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 601
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 603
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 604
    const-string v7, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740\uff0c\u6216\u4ece\u4e0b\u65b9\u4e66\u7b7e\u5f00\u59cb"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 605
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 606
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 607
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v3, v8, v9, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 608
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 610
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 611
    const-string v9, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 612
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 613
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 614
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

    .line 615
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 616
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 617
    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$15;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$15;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 624
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 626
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 627
    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 629
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v3

    .line 630
    array-length v9, v3

    if-lez v9, :cond_5

    .line 631
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 632
    const-string v10, "\u4e66\u7b7e"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 633
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 634
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 635
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 637
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 638
    invoke-virtual {v2, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 640
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 641
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 642
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 644
    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 645
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 647
    nop

    .line 648
    array-length v2, v3

    const/16 v7, 0x8

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 649
    const/4 v7, 0x0

    move v9, v8

    :goto_0
    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v9, v2, :cond_4

    .line 650
    rem-int/lit8 v11, v9, 0x4

    if-nez v11, :cond_1

    .line 651
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 652
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 653
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 655
    if-nez v9, :cond_0

    move v12, v8

    goto :goto_1

    :cond_0
    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    :goto_1
    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 656
    invoke-virtual {v6, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 658
    :cond_1
    aget-object v11, v3, v9

    .line 659
    const/16 v12, 0x9

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 660
    if-ltz v12, :cond_2

    invoke-virtual {v11, v8, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_2
    move-object v13, v11

    .line 661
    :goto_2
    if-ltz v12, :cond_3

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 662
    :cond_3
    invoke-direct {p0, v13, v11}, Lcom/termux/app/ux/UxBrowserPage;->bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 666
    :cond_4
    const/4 v3, 0x4

    rem-int/2addr v2, v3

    .line 667
    if-eqz v2, :cond_5

    .line 668
    nop

    :goto_3
    if-ge v2, v3, :cond_5

    .line 669
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 668
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 673
    :cond_5
    return-object v0
.end method

.method private buildTabSheet(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 7

    .line 1755
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1756
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1758
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    .line 1759
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/high16 v3, 0x73000000

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1760
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    .line 1761
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$34;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$34;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1766
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1769
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    .line 1770
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1771
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1772
    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1773
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 1774
    new-array v1, v1, [F

    const/4 v6, 0x0

    aput v4, v1, v6

    aput v4, v1, v3

    const/4 v6, 0x2

    aput v4, v1, v6

    const/4 v6, 0x3

    aput v4, v1, v6

    const/4 v4, 0x4

    const/4 v6, 0x0

    aput v6, v1, v4

    const/4 v4, 0x5

    aput v6, v1, v4

    const/4 v4, 0x6

    aput v6, v1, v4

    const/4 v4, 0x7

    aput v6, v1, v4

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1775
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1776
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1778
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    .line 1779
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1780
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    .line 1781
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1782
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1784
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1787
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1788
    const-string p1, "+"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1789
    const/high16 p1, 0x41d00000    # 26.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1790
    const/16 p1, 0x11

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1791
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1792
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1793
    const-string p1, "\u65b0\u5efa\u6807\u7b7e"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1794
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$35;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$35;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1800
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1801
    const/high16 v3, 0x42580000    # 54.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1800
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1803
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1805
    const/16 v1, 0x50

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1806
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1807
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 1808
    return-object v0
.end method

.method private closeTab(I)V
    .locals 4

    .line 1713
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    .line 1714
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u81f3\u5c11\u4fdd\u7559\u4e00\u4e2a\u6807\u7b7e"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1715
    return-void

    .line 1718
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1719
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne p1, v0, :cond_1

    move v1, v2

    .line 1720
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1721
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_2

    .line 1722
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1724
    :cond_2
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_3

    .line 1725
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1728
    :cond_3
    :try_start_1
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1730
    goto :goto_0

    .line 1729
    :catchall_0
    move-exception v0

    .line 1731
    :goto_0
    :try_start_2
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ge p1, v0, :cond_4

    .line 1732
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    goto :goto_1

    .line 1733
    :cond_4
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_5

    .line 1734
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1736
    :cond_5
    :goto_1
    if-eqz v1, :cond_8

    .line 1737
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1738
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v1, ""

    if-ge p1, v0, :cond_6

    :try_start_3
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_2

    :cond_6
    move-object p1, v1

    :goto_2
    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 1739
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_7

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    :cond_7
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 1740
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1741
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 1742
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1743
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1744
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 1745
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 1747
    :cond_8
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1749
    goto :goto_3

    .line 1748
    :catchall_1
    move-exception p1

    .line 1750
    :goto_3
    return-void
.end method

.method private closeTabFromSheet(I)V
    .locals 2

    .line 1982
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 1985
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    .line 1986
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    .line 1987
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resetToFreshTab()V

    .line 1988
    return-void

    .line 1990
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->closeTab(I)V

    .line 1991
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    .line 1992
    return-void

    .line 1983
    :cond_2
    :goto_0
    return-void
.end method

.method private static completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ">;",
            "Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;",
            ")V"
        }
    .end annotation

    .line 2378
    if-nez p0, :cond_0

    .line 2379
    return-void

    .line 2382
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2384
    goto :goto_0

    .line 2383
    :catchall_0
    move-exception p0

    .line 2385
    :goto_0
    return-void
.end method

.method private consumePendingUrl()V
    .locals 3

    .line 459
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 460
    const/4 v1, 0x0

    sput-object v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 461
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v1, :cond_0

    goto :goto_1

    .line 465
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 466
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 467
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 468
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 470
    :cond_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 471
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 473
    goto :goto_0

    .line 472
    :catchall_0
    move-exception v0

    .line 474
    :goto_0
    return-void

    .line 462
    :cond_2
    :goto_1
    return-void
.end method

.method private copyCurrentUrl()V
    .locals 3

    .line 3097
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "clipboard"

    .line 3098
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 3099
    if-eqz v0, :cond_0

    .line 3100
    const-string v1, "url"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 3101
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u590d\u5236\u7f51\u5740"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3104
    :cond_0
    goto :goto_0

    .line 3103
    :catchall_0
    move-exception v0

    .line 3105
    :goto_0
    return-void
.end method

.method private static describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 3

    .line 3071
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    packed-switch v0, :pswitch_data_0

    .line 3081
    const-string p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 3077
    :pswitch_0
    const-string p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 3075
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

    .line 3073
    :pswitch_2
    const-string p0, "\u5b8c\u6210"

    return-object p0

    .line 3079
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

.method private dismissTabSheetNow()V
    .locals 2

    .line 1858
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 1859
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 1860
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1861
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1862
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1864
    :cond_0
    return-void
.end method

.method private downloadCurrentLink()V
    .locals 4

    .line 3054
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 3055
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

    .line 3059
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3060
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v2, v1}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    move-result-object v0

    .line 3061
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

    .line 3062
    return-void

    .line 3056
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u4e0b\u8f7d"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3057
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 3143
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

.method public static handlePickerResult(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 7

    .line 2771
    const-class v0, Lcom/termux/app/ux/UxBrowserPage;

    monitor-enter v0

    .line 2772
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 2773
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 2774
    const/4 v3, 0x0

    sput-object v3, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 2775
    sput-object v3, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 2776
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2777
    const/4 v0, 0x0

    if-eqz v1, :cond_a

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 2781
    :cond_0
    const/4 v4, 0x1

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 2782
    :goto_0
    if-eqz p1, :cond_9

    if-nez v3, :cond_2

    goto/16 :goto_4

    .line 2786
    :cond_2
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p0

    .line 2787
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 2788
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-le v5, v4, :cond_6

    .line 2789
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 2790
    move v5, v0

    :goto_1
    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 2791
    invoke-virtual {p0, v5}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v6

    .line 2792
    if-eqz v6, :cond_3

    .line 2793
    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2790
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 2796
    :cond_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 2797
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_2

    .line 2799
    :cond_5
    new-array p0, v0, [Landroid/net/Uri;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/Uri;

    invoke-virtual {v2, v3, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;[Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2801
    :goto_2
    goto :goto_3

    :cond_6
    if-eqz p1, :cond_7

    .line 2802
    invoke-virtual {v2, v3, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_3

    .line 2803
    :cond_7
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result p1

    if-ne p1, v4, :cond_8

    .line 2804
    invoke-virtual {p0, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 2805
    invoke-virtual {p0, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_3

    .line 2807
    :cond_8
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2811
    :goto_3
    goto :goto_5

    .line 2783
    :cond_9
    :goto_4
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2784
    return v4

    .line 2809
    :catchall_0
    move-exception p0

    .line 2810
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2812
    :goto_5
    return v4

    .line 2778
    :cond_a
    :goto_6
    return v0

    .line 2776
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private hideDevTools()V
    .locals 4

    .line 2896
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    if-nez v0, :cond_0

    .line 2897
    return-void

    .line 2899
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2900
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2902
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2903
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2904
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2905
    const v2, 0x3f75c28f    # 0.96f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2906
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2907
    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v2, v3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 2908
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$55;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$55;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 2909
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2919
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2927
    goto :goto_0

    .line 2920
    :catchall_0
    move-exception v1

    .line 2922
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    .line 2923
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2926
    :cond_1
    goto :goto_0

    .line 2925
    :catchall_1
    move-exception v0

    .line 2928
    :goto_0
    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    .line 1458
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    .line 1459
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1460
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 1461
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1464
    :cond_0
    goto :goto_0

    .line 1463
    :catchall_0
    move-exception v0

    .line 1465
    :goto_0
    return-void
.end method

.method private hideNotice()V
    .locals 2

    .line 1449
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1450
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1453
    :cond_0
    goto :goto_0

    .line 1452
    :catchall_0
    move-exception v0

    .line 1454
    :goto_0
    return-void
.end method

.method private hideTabSheet()V
    .locals 4

    .line 1835
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 1838
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 1839
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1840
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1841
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x8c

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1842
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1843
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1844
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1845
    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    const v2, 0x3fb33333    # 1.4f

    invoke-direct {v1, v2}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 1846
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$36;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$36;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1847
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1853
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1854
    return-void

    .line 1836
    :cond_1
    :goto_0
    return-void
.end method

.method private historyPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 2258
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_history"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 720
    nop

    .line 721
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 722
    if-ltz v0, :cond_0

    .line 723
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 722
    :cond_0
    move-object v0, p0

    .line 725
    :goto_0
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 726
    if-ltz v1, :cond_1

    .line 727
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 729
    :cond_1
    const-string v1, "www."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 730
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 732
    :cond_2
    return-object v0

    .line 733
    :catchall_0
    move-exception v0

    .line 734
    return-object p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 3086
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 3087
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

    .line 3089
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 3090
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

    .line 3092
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
    .locals 13

    .line 808
    const-string v0, ""

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 813
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v2

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z

    move-result v2

    .line 820
    new-instance v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 821
    invoke-virtual {v4, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 822
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 823
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 824
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->creditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 825
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 826
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 827
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 845
    const-string v5, "-setPref"

    const-string v6, "dom.forms.autocomplete.formautofill=false"

    const-string v7, "-setPref"

    const-string v8, "extensions.formautofill.available=false"

    const-string v9, "-setPref"

    const-string v10, "security.webauth.webauthn=false"

    const-string v11, "-setPref"

    const-string v12, "security.webauthn.webauthn_enable_android_fido2=false"

    filled-new-array/range {v5 .. v12}, [Ljava/lang/String;

    move-result-object v5

    .line 846
    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 852
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 853
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v5}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v4

    sput-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 854
    sget-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {v4}, Lcom/termux/app/ux/UxWebDebug;->install(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 858
    if-eqz v2, :cond_0

    .line 859
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyProxyPrefs()V

    .line 862
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 863
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    sget-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v2, v4}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 864
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 865
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 866
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 867
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 868
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 869
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v4, "\u65b0\u6807\u7b7e"

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 870
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 871
    iput v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 872
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 873
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 876
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "desktop"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 877
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 879
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 881
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 882
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->sessionReady:Z

    .line 886
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxLocalProxy;->reload(Landroid/content/Context;)V

    .line 888
    iget-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    if-nez p1, :cond_1

    .line 889
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    .line 890
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v0, "https://www.bing.com/"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 899
    :cond_1
    goto :goto_0

    .line 892
    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 894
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

    .line 895
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 896
    const-string v0, "UxBrowser"

    const-string v1, "GeckoView init failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 898
    goto :goto_0

    .line 897
    :catchall_1
    move-exception v0

    .line 900
    :goto_0
    return-void
.end method

.method private isBookmarked(Ljava/lang/String;)Z
    .locals 6

    .line 3007
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 3008
    return v0

    .line 3010
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 3011
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 3012
    if-ltz v5, :cond_1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 3013
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 3014
    const/4 p1, 0x1

    return p1

    .line 3010
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 3017
    :cond_3
    return v0
.end method

.method private static isDownloadUrl(Ljava/lang/String;)Z
    .locals 32

    .line 1346
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1347
    return v1

    .line 1349
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1350
    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 1351
    if-lez v2, :cond_1

    .line 1352
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1354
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

    .line 1360
    move v3, v1

    :goto_0
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_3

    aget-object v4, v2, v3

    .line 1361
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1362
    const/4 v0, 0x1

    return v0

    .line 1360
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1365
    :cond_3
    return v1
.end method

.method private loadBookmarks()[Ljava/lang/String;
    .locals 4

    .line 2980
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bmPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2981
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2984
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2982
    :cond_1
    :goto_0
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 2985
    :catchall_0
    move-exception v1

    .line 2986
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private loadHistory()[Ljava/lang/String;
    .locals 7

    .line 2307
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->historyPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2308
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 2311
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2312
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 2313
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 2314
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2312
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2317
    :cond_2
    new-array v1, v0, [Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1

    .line 2309
    :cond_3
    :goto_1
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 2318
    :catchall_0
    move-exception v1

    .line 2319
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private menuDivider(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 1643
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1644
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1645
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 1646
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1647
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1648
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1649
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1650
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1651
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1652
    return-void
.end method

.method private menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1617
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1618
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1619
    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1620
    sget p3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1621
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

    .line 1622
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1623
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1624
    new-instance p3, Lcom/termux/app/ux/UxBrowserPage$33;

    invoke-direct {p3, p0, p2, p4}, Lcom/termux/app/ux/UxBrowserPage$33;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/PopupWindow;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1638
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1640
    return-void
.end method

.method private navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 4

    .line 530
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 531
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p1

    .line 532
    if-eqz p1, :cond_0

    .line 533
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 535
    :cond_0
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 536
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

    .line 537
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 538
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 539
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 540
    return-object v0
.end method

.method private newTab(Ljava/lang/String;)V
    .locals 5

    .line 1663
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1664
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 1665
    sget-object v1, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1666
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1667
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1668
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v3, "\u65b0\u6807\u7b7e"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1669
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    if-eqz p1, :cond_0

    move-object v4, p1

    goto :goto_0

    :cond_0
    move-object v4, v3

    :goto_0
    :try_start_1
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1670
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1671
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1672
    if-eqz p1, :cond_1

    move-object v1, p1

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 1673
    iput-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 1674
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1675
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1676
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 1677
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1678
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1679
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    goto :goto_2

    .line 1681
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 1683
    :goto_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 1684
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1687
    goto :goto_3

    .line 1685
    :catchall_0
    move-exception p1

    .line 1686
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u65b0\u5efa\u6807\u7b7e\u5931\u8d25"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1688
    :goto_3
    return-void
.end method

.method private normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1329
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1330
    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "about:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1333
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

    .line 1334
    :goto_0
    if-eqz v1, :cond_2

    .line 1335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1338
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

    .line 1339
    :catchall_0
    move-exception v1

    .line 1340
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1331
    :cond_3
    :goto_1
    return-object p1
.end method

.method private openInSystemBrowser(Ljava/lang/String;)V
    .locals 2

    .line 1426
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1427
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1428
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1431
    goto :goto_0

    .line 1429
    :catchall_0
    move-exception p1

    .line 1430
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u7cfb\u7edf\u6d4f\u89c8\u5668"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1432
    :goto_0
    return-void
.end method

.method private panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 2211
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2212
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2213
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2214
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

    .line 2215
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2216
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2217
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2218
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$50;

    invoke-direct {v2, p0, p1, p5}, Lcom/termux/app/ux/UxBrowserPage$50;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2231
    new-instance p1, Landroid/widget/ImageView;

    iget-object p5, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2232
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p2

    .line 2233
    if-eqz p2, :cond_0

    .line 2234
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2236
    :cond_0
    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 2237
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x41b80000    # 23.0f

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p5

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p4

    invoke-direct {p2, p5, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2239
    new-instance p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2240
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2241
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2242
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2243
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 2244
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2245
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2247
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2248
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2250
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2252
    return-object v0
.end method

.method private panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 2206
    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private panelRow()Landroid/widget/LinearLayout;
    .locals 2

    .line 2191
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2192
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2193
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2194
    return-object v0
.end method

.method private pillBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1515
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1516
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1517
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1518
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1519
    return-object v0
.end method

.method private promptTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2389
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2390
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2392
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 2393
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2395
    :cond_1
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2396
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const-string p1, "\u7f51\u9875\u63d0\u793a"

    :cond_3
    return-object p1
.end method

.method private rawUrl()Ljava/lang/String;
    .locals 1

    .line 1370
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method private recordHistory(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 2262
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    if-nez v0, :cond_c

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "about:blank"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 2263
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_9

    .line 2267
    :cond_0
    if-nez p2, :cond_1

    :try_start_0
    const-string p2, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2268
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadHistory()[Ljava/lang/String;

    move-result-object v0

    .line 2270
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/16 v2, 0x9

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    .line 2271
    array-length v1, v0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_4

    aget-object v5, v0, v4

    .line 2272
    if-nez v5, :cond_2

    .line 2273
    goto :goto_2

    .line 2275
    :cond_2
    invoke-virtual {v5, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 2276
    if-ltz v6, :cond_3

    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2277
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2278
    goto :goto_3

    .line 2271
    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 2282
    :cond_4
    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    move-object p2, p1

    :cond_5
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\t"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2283
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p2, 0xa

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2284
    nop

    .line 2285
    array-length v4, v0

    move v5, v3

    :goto_4
    if-ge v3, v4, :cond_b

    aget-object v6, v0, v3

    .line 2286
    if-eqz v6, :cond_a

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 2287
    goto :goto_6

    .line 2289
    :cond_6
    invoke-virtual {v6, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 2290
    if-ltz v7, :cond_7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_7
    move-object v7, v6

    .line 2291
    :goto_5
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 2292
    goto :goto_6

    .line 2294
    :cond_8
    const/16 v7, 0xc7

    if-lt v5, v7, :cond_9

    .line 2295
    goto :goto_7

    .line 2297
    :cond_9
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2298
    add-int/lit8 v5, v5, 0x1

    .line 2285
    :cond_a
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 2300
    :cond_b
    :goto_7
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->historyPrefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "items"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2302
    goto :goto_8

    .line 2301
    :catchall_0
    move-exception p1

    .line 2303
    :goto_8
    return-void

    .line 2264
    :cond_c
    :goto_9
    return-void
.end method

.method private refreshAddressDisplay()V
    .locals 2

    .line 794
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 797
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v0

    .line 798
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 802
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

    .line 803
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 804
    return-void

    .line 799
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 800
    return-void

    .line 795
    :cond_5
    :goto_2
    return-void
.end method

.method private refreshNavButtons()V
    .locals 4

    .line 1278
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1

    .line 1279
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1281
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 1282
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

    .line 1285
    :cond_3
    goto :goto_2

    .line 1284
    :catchall_0
    move-exception v0

    .line 1286
    :goto_2
    return-void
.end method

.method private refreshTabCounter()V
    .locals 3

    .line 575
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 576
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    :cond_0
    return-void
.end method

.method private refreshTabSheet()V
    .locals 16

    .line 1868
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    .line 1869
    return-void

    .line 1871
    :cond_0
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1872
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 1873
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_e

    .line 1874
    nop

    .line 1875
    iget-object v5, v0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const-string v6, ""

    if-ge v3, v5, :cond_1

    iget-object v5, v0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v5, v6

    .line 1876
    :goto_1
    iget-object v7, v0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v3, v7, :cond_2

    iget-object v7, v0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v7, v6

    .line 1877
    :goto_2
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1878
    :cond_3
    const-string v7, "\u65b0\u6807\u7b7e"

    .line 1880
    :cond_4
    iget v8, v0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    const/4 v9, 0x1

    if-ne v3, v8, :cond_5

    move v8, v9

    goto :goto_3

    :cond_5
    move v8, v2

    .line 1882
    :goto_3
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1883
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1884
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1885
    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    invoke-virtual {v10, v11, v2, v12, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1886
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1887
    invoke-direct {v0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1888
    const/high16 v11, 0x41400000    # 12.0f

    if-eqz v8, :cond_6

    .line 1890
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1891
    iget v13, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const v14, 0xffffff

    and-int/2addr v13, v14

    const/high16 v14, 0x14000000

    or-int/2addr v13, v14

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1892
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1893
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1895
    :cond_6
    new-instance v12, Lcom/termux/app/ux/UxBrowserPage$37;

    invoke-direct {v12, v0, v3}, Lcom/termux/app/ux/UxBrowserPage$37;-><init>(Lcom/termux/app/ux/UxBrowserPage;I)V

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1902
    new-instance v12, Landroid/widget/FrameLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1903
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1904
    iget v14, v0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1905
    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1906
    invoke-virtual {v12, v13}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1908
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1909
    if-eqz v5, :cond_8

    const-string v14, "http://"

    invoke-virtual {v5, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_7

    const-string v14, "https://"

    invoke-virtual {v5, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_8

    :cond_7
    move v14, v9

    goto :goto_4

    :cond_8
    move v14, v2

    .line 1910
    :goto_4
    if-nez v5, :cond_9

    goto :goto_5

    :cond_9
    move-object v6, v5

    :goto_5
    invoke-static {v6}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1911
    if-eqz v14, :cond_a

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_a

    .line 1912
    invoke-virtual {v6, v2, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v15}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_6

    :cond_a
    const-string v6, "\u65b0"

    .line 1911
    :goto_6
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1913
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1914
    const/16 v6, 0x11

    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1915
    iget v11, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1916
    const-string v11, "sans-serif-medium"

    invoke-static {v11, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1917
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v15, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1920
    new-instance v15, Landroid/widget/ImageView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v15, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1921
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1922
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    .line 1923
    invoke-virtual {v15, v6, v6, v6, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1924
    const/4 v6, 0x4

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1925
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v15, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1927
    if-eqz v14, :cond_b

    .line 1928
    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v14, Lcom/termux/app/ux/UxBrowserPage$38;

    invoke-direct {v14, v0, v15, v13}, Lcom/termux/app/ux/UxBrowserPage$38;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {v6, v5, v14}, Lcom/termux/app/ux/UxSiteIcon;->load(Landroid/content/Context;Ljava/lang/String;Lcom/termux/app/ux/UxSiteIcon$Callback;)V

    .line 1939
    :cond_b
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-direct {v5, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1940
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1941
    invoke-virtual {v10, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1943
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1944
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1945
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1946
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1947
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1948
    if-eqz v8, :cond_c

    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    goto :goto_7

    :cond_c
    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    :goto_7
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1949
    if-eqz v8, :cond_d

    .line 1950
    invoke-static {v11, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    goto :goto_8

    :cond_d
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 1949
    :goto_8
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1951
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1954
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1955
    const-string v6, "\u00d7"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1956
    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1957
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1958
    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1959
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1960
    const-string v6, "\u5173\u95ed\u6807\u7b7e"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1961
    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$39;

    invoke-direct {v6, v0, v3}, Lcom/termux/app/ux/UxBrowserPage$39;-><init>(Lcom/termux/app/ux/UxBrowserPage;I)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1966
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42300000    # 44.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1968
    iget-object v5, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 1969
    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {v6, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1968
    invoke-virtual {v5, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1873
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1972
    :cond_e
    iget-object v2, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    if-eqz v2, :cond_f

    .line 1973
    iget-object v2, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 1974
    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    mul-int/2addr v1, v4

    const/high16 v4, 0x43a80000    # 336.0f

    invoke-direct {v0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1975
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1977
    :cond_f
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 1978
    return-void
.end method

.method public static requestOpenUrl(Ljava/lang/String;)V
    .locals 0

    .line 153
    sput-object p0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 154
    return-void
.end method

.method public static requestUaReload()V
    .locals 1

    .line 161
    const/4 v0, 0x1

    sput-boolean v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    .line 162
    return-void
.end method

.method private resDrawable(Ljava/lang/String;)I
    .locals 3

    .line 1492
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1493
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1492
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1494
    :catchall_0
    move-exception p1

    .line 1495
    const/4 p1, 0x0

    return p1
.end method

.method private resetToFreshTab()V
    .locals 5

    .line 1996
    const-string v0, ""

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1998
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v2, v3, :cond_0

    .line 2000
    :try_start_1
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2002
    goto :goto_1

    .line 2001
    :catchall_0
    move-exception v3

    .line 1998
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2005
    :cond_0
    goto :goto_2

    .line 2004
    :catchall_1
    move-exception v2

    .line 2006
    :goto_2
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2007
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2008
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 2010
    :try_start_2
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 2011
    sget-object v3, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 2012
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 2013
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2014
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v4, "\u65b0\u6807\u7b7e"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2015
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2016
    iput v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 2017
    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2018
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 2019
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 2020
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 2021
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 2022
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 2023
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 2024
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 2025
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 2026
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 2027
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2029
    goto :goto_3

    .line 2028
    :catchall_2
    move-exception v0

    .line 2030
    :goto_3
    return-void
.end method

.method private resolveTheme()V
    .locals 2

    .line 3112
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    .line 3113
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    .line 3114
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    .line 3115
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    .line 3116
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    .line 3117
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    .line 3118
    return-void
.end method

.method private rippleCircle()Landroid/graphics/drawable/RippleDrawable;
    .locals 4

    .line 1507
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const/16 v1, 0x1a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->withAlpha(II)I

    move-result v0

    .line 1508
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1509
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1510
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1511
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method private rowLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 2198
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2200
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2201
    return-object v0
.end method

.method private saveBookmarks([Ljava/lang/String;)V
    .locals 5

    .line 2992
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2993
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 2994
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 2995
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 2996
    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2998
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2993
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3001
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

    .line 3003
    goto :goto_1

    .line 3002
    :catchall_0
    move-exception p1

    .line 3004
    :goto_1
    return-void
.end method

.method private selectableBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 2364
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2365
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

    .line 2367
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

    .line 2370
    :cond_0
    goto :goto_0

    .line 2369
    :catchall_0
    move-exception v0

    .line 2371
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private setBottomBarVisible(Z)V
    .locals 4

    .line 1247
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_bottom_bar"

    const-string v2, "id"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1248
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1247
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1249
    if-nez v0, :cond_0

    .line 1250
    return-void

    .line 1252
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1253
    if-nez v0, :cond_1

    .line 1254
    return-void

    .line 1256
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

    .line 1257
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 1258
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 1259
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 1260
    if-lez v0, :cond_4

    .line 1261
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1262
    if-eqz v0, :cond_4

    .line 1263
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1268
    :cond_4
    goto :goto_2

    .line 1267
    :catchall_0
    move-exception p1

    .line 1269
    :goto_2
    return-void
.end method

.method private setLoading(Z)V
    .locals 1

    .line 1150
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    .line 1152
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 1153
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

    .line 1156
    :cond_1
    goto :goto_1

    .line 1155
    :catchall_0
    move-exception p1

    .line 1157
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 1158
    return-void
.end method

.method private setReloadIcon()V
    .locals 4

    .line 1289
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 1290
    return-void

    .line 1293
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    if-eqz v0, :cond_1

    const-string v0, "ux_ic_close"

    goto :goto_0

    :cond_1
    const-string v0, "ux_ic_refresh"

    .line 1294
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1295
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1294
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1296
    if-eqz v0, :cond_2

    .line 1297
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1298
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1301
    :cond_2
    goto :goto_1

    .line 1300
    :catchall_0
    move-exception v0

    .line 1302
    :goto_1
    return-void
.end method

.method private shareCurrentUrl()V
    .locals 6

    .line 2340
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 2341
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

    .line 2346
    :cond_0
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2347
    const-string v3, "text/plain"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2348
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

    .line 2349
    :goto_1
    const-string v4, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2350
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

    .line 2351
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v3, "\u5206\u4eab\u7f51\u9875"

    invoke-static {v2, v3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2354
    goto :goto_2

    .line 2352
    :catchall_0
    move-exception v0

    .line 2353
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u6ca1\u6709\u53ef\u7528\u7684\u5206\u4eab\u5e94\u7528"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2355
    :goto_2
    return-void

    .line 2342
    :cond_3
    :goto_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u6ca1\u6709\u53ef\u5206\u4eab\u7684\u7f51\u9875"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2343
    return-void
.end method

.method private showBookmarks()V
    .locals 1

    .line 3048
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 3049
    return-void
.end method

.method private showBrowserSettings()V
    .locals 1

    .line 2358
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showSettings(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 2359
    return-void
.end method

.method private showDevTools()V
    .locals 10

    .line 2848
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 2851
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    .line 2854
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2855
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 2856
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2857
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 2858
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 2859
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2861
    goto :goto_0

    .line 2860
    :catchall_0
    move-exception v0

    .line 2862
    :goto_0
    return-void

    .line 2865
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2866
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v3, Lcom/termux/app/ux/UxBrowserPage$54;

    invoke-direct {v3, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$54;-><init>(Lcom/termux/app/ux/UxBrowserPage;Lorg/mozilla/geckoview/GeckoSession;)V

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    iget v5, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    iget v6, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    iget v8, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    invoke-static/range {v2 .. v9}, Lcom/termux/app/ux/UxWebDebug;->buildPanel(Landroid/app/Activity;Lcom/termux/app/ux/UxWebDebug$Host;IIIIII)Landroid/view/View;

    move-result-object v0

    .line 2875
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2876
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2878
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 2879
    const v2, 0x3f75c28f    # 0.96f

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 2880
    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleY(F)V

    .line 2881
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2882
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2883
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2884
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2885
    const-wide/16 v1, 0xbe

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 2886
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2887
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2891
    goto :goto_1

    .line 2888
    :catchall_1
    move-exception v0

    .line 2889
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2890
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8c03\u8bd5\u7a97\u53e3\u6253\u5f00\u5931\u8d25"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2892
    :goto_1
    return-void

    .line 2849
    :cond_2
    :goto_2
    return-void
.end method

.method private showDownloadConfirm(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 2818
    :try_start_0
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 2819
    const-string v1, "\u76f4\u63a5\u4e0b\u8f7d"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 2820
    const-string v1, "\u590d\u5236\u94fe\u63a5"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 2821
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$52;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$52;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 2827
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$53;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxBrowserPage$53;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onNegative:Landroid/content/DialogInterface$OnClickListener;

    .line 2840
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u4e0b\u8f7d\u6587\u4ef6"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6587\u4ef6\u540d\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "\n\u94fe\u63a5\uff1a"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1, v0}, Lcom/termux/app/ux/UxDialog;->message(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/termux/app/ux/UxDialog$Opts;)Landroid/app/Dialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2843
    goto :goto_0

    .line 2842
    :catchall_0
    move-exception p1

    .line 2844
    :goto_0
    return-void
.end method

.method private showDownloads()V
    .locals 1

    .line 3066
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showDownloads(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 3067
    return-void
.end method

.method private showHistory()V
    .locals 2

    .line 2324
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;I)V

    .line 2325
    return-void
.end method

.method private showMoreMenu(Landroid/view/View;)V
    .locals 9

    .line 1528
    :try_start_0
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 1529
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1530
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1531
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1532
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1533
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1534
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1535
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1536
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1538
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->isBookmarked(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u79fb\u9664\u4e66\u7b7e"

    goto :goto_0

    :cond_0
    const-string v3, "\u6dfb\u52a0\u4e66\u7b7e"

    .line 1540
    :goto_0
    const-string v4, "\u4e3b\u9875"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$24;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxBrowserPage$24;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v4, v6}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1547
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$25;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$25;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1552
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1553
    const-string v3, "\u4e66\u7b7e"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$26;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$26;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1558
    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$27;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$27;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1563
    const-string v3, "\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$28;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$28;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1568
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1569
    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v3, :cond_1

    const-string v3, "\u5207\u5230\u624b\u673a\u7248"

    goto :goto_1

    :cond_1
    const-string v3, "\u5207\u5230\u7535\u8111\u7248"

    :goto_1
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$29;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$29;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1574
    const-string v3, "\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$30;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$30;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1579
    const-string v3, "\u590d\u5236\u5f53\u524d\u7f51\u5740"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$31;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$31;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1584
    const-string v3, "\u7f51\u9875\u8c03\u8bd5 (F12)"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$32;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$32;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1590
    const/high16 v3, 0x43460000    # 198.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    .line 1591
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 1592
    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 1593
    const/4 v4, -0x2

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 1594
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1595
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1596
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1597
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1598
    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 1602
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1603
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 1602
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1604
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v1

    .line 1605
    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 1606
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1607
    iget-object v6, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v6}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1608
    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    sub-int/2addr v6, v3

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    sub-int/2addr v6, v3

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1609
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

    .line 1610
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1, v5, v3, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1612
    goto :goto_2

    .line 1611
    :catchall_0
    move-exception p1

    .line 1613
    :goto_2
    return-void
.end method

.method private showMorePanel()V
    .locals 17

    .line 2057
    move-object/from16 v1, p0

    :try_start_0
    new-instance v2, Landroid/app/Dialog;

    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 2058
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 2060
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2061
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2062
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2063
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2064
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v1, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 2067
    const/16 v5, 0x8

    new-array v5, v5, [F

    const/4 v8, 0x0

    aput v4, v5, v8

    aput v4, v5, v0

    const/4 v6, 0x2

    aput v4, v5, v6

    const/4 v9, 0x3

    aput v4, v5, v9

    const/4 v6, 0x4

    aput v4, v5, v6

    const/4 v6, 0x5

    aput v4, v5, v6

    const/4 v10, 0x6

    aput v4, v5, v10

    const/4 v6, 0x7

    aput v4, v5, v6

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 2068
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2069
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-direct {v1, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-virtual {v7, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2071
    new-instance v3, Landroid/view/View;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2072
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2073
    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2074
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2075
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2076
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2077
    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2078
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2080
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v12

    .line 2081
    const-string v3, "ux_ic_bm_bookmark"

    const-string v4, "\u4e66\u7b7e"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$40;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$40;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2084
    const-string v3, "ux_ic_bm_history"

    const-string v4, "\u5386\u53f2"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$41;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$41;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2087
    const-string v3, "ux_ic_bm_download"

    const-string v4, "\u4e0b\u8f7d"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$42;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$42;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2090
    iget-boolean v3, v1, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 2091
    nop

    .line 2092
    if-eqz v3, :cond_0

    const-string v4, "ux_ic_bm_incognito"

    goto :goto_0

    :cond_0
    const-string v4, "ux_ic_bm_incognito_off"

    .line 2093
    :goto_0
    if-eqz v3, :cond_1

    const-string v5, "\u65e0\u75d5\u00b7\u5f00"

    goto :goto_1

    :cond_1
    const-string v5, "\u65e0\u75d5\u00b7\u5173"

    .line 2094
    :goto_1
    if-eqz v3, :cond_2

    iget v3, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    goto :goto_2

    :cond_2
    iget v3, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    :goto_2
    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$43;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$43;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 2091
    move-object/from16 v16, v5

    move v5, v3

    move-object v3, v4

    move-object/from16 v4, v16

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2098
    const/16 v3, 0xe

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2100
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2101
    const-string v4, "ux_ic_bm_share"

    const-string v5, "\u5206\u4eab"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$44;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$44;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2104
    const-string v4, "ux_ic_bm_bookmark_add"

    const-string v5, "\u6dfb\u52a0\u4e66\u7b7e"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$45;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$45;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2107
    const-string v4, "ux_ic_bm_desktop"

    const-string v5, "\u7535\u8111\u6a21\u5f0f"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$46;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$46;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2110
    const-string v4, "ux_ic_bm_settings"

    const-string v5, "\u8bbe\u7f6e"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$47;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$47;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2113
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2116
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2117
    const-string v4, "ux_ic_bm_debug"

    const-string v5, "\u7f51\u9875\u8c03\u8bd5"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$48;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$48;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2120
    move v4, v8

    :goto_3
    const/high16 v5, 0x3f800000    # 1.0f

    if-ge v4, v9, :cond_3

    .line 2121
    new-instance v6, Landroid/view/View;

    iget-object v12, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2120
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 2123
    :cond_3
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2126
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2127
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2128
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2129
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v9, -0x2

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2131
    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2132
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2134
    new-instance v4, Landroid/view/View;

    iget-object v12, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2135
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2137
    new-instance v4, Landroid/widget/TextView;

    iget-object v12, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2138
    const-string v12, "\u2022"

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2139
    const/high16 v12, 0x41900000    # 18.0f

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2140
    iget v12, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2141
    const/16 v12, 0x11

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2142
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-direct {v1, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-direct {v1, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2144
    new-instance v4, Landroid/view/View;

    iget-object v13, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2145
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2147
    new-instance v4, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2148
    const-string v13, "\u25be"

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2149
    const/high16 v13, 0x41800000    # 16.0f

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2150
    iget v13, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2151
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2152
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    invoke-virtual {v4, v10, v8, v11, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2153
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2154
    const-string v0, "\u6536\u8d77"

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2155
    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$49;

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxBrowserPage$49;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2163
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41e00000    # 28.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2165
    invoke-virtual {v2, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2166
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2167
    if-eqz v0, :cond_4

    .line 2168
    const/16 v3, 0x50

    invoke-virtual {v0, v3}, Landroid/view/Window;->setGravity(I)V

    .line 2169
    invoke-virtual {v0, v6, v9}, Landroid/view/Window;->setLayout(II)V

    .line 2171
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2173
    :cond_4
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2176
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2177
    const/high16 v2, 0x42900000    # 72.0f

    invoke-direct {v1, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 2178
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 2179
    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 2180
    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2181
    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const v3, 0x3fcccccd    # 1.6f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 2182
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2183
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2185
    goto :goto_4

    .line 2184
    :catchall_0
    move-exception v0

    .line 2187
    :goto_4
    goto :goto_5

    .line 2186
    :catchall_1
    move-exception v0

    .line 2188
    :goto_5
    return-void
.end method

.method private showNewTabPage()V
    .locals 3

    .line 2034
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 2035
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 2037
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_0

    .line 2038
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2041
    :cond_0
    goto :goto_0

    .line 2040
    :catchall_0
    move-exception v1

    .line 2042
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 2043
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2044
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2045
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 2047
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_2

    .line 2048
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2050
    :cond_2
    return-void
.end method

.method private showNotice(Ljava/lang/String;)V
    .locals 1

    .line 1436
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1437
    return-void

    .line 1439
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 1440
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1442
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1444
    goto :goto_0

    .line 1443
    :catchall_0
    move-exception p1

    .line 1445
    :goto_0
    return-void
.end method

.method private showTabSheet()V
    .locals 5

    .line 1812
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 1813
    return-void

    .line 1815
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1816
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1817
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    .line 1818
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 1819
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1820
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1821
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1822
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1823
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1824
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 1825
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0xb4

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1826
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1827
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1828
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1829
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 1830
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1831
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1832
    return-void
.end method

.method private submitAddress()V
    .locals 2

    .line 1307
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 1308
    return-void

    .line 1310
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

    .line 1311
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1312
    return-void

    .line 1314
    :cond_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1315
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1320
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1322
    goto :goto_1

    .line 1321
    :catchall_0
    move-exception v1

    .line 1323
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_3

    .line 1324
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 1326
    :cond_3
    return-void
.end method

.method private tabCount()I
    .locals 1

    .line 1657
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

    .line 545
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 546
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 547
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 548
    const-string v3, "\u6807\u7b7e"

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 549
    new-instance v3, Lcom/termux/app/ux/UxBrowserPage$14;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxBrowserPage$14;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 559
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    .line 560
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 561
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 562
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 563
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 564
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 565
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 566
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 567
    const v3, 0x3fb33333    # 1.4f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 568
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 569
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 570
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 3122
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 3123
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 3122
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 3124
    if-nez p1, :cond_0

    .line 3125
    return p2

    .line 3127
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 3128
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3129
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 3131
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 3133
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 3134
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 3138
    :cond_2
    goto :goto_0

    .line 3137
    :catchall_0
    move-exception p1

    .line 3139
    :goto_0
    return p2
.end method

.method private toggleBookmark()V
    .locals 8

    .line 3021
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 3022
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

    .line 3026
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v2

    .line 3027
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3028
    array-length v4, v2

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    .line 3029
    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 3030
    if-ltz v7, :cond_1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v6

    .line 3031
    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 3032
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3028
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 3035
    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    array-length v2, v2

    if-ne v4, v2, :cond_6

    .line 3037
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

    .line 3038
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

    .line 3039
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 3040
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u6dfb\u52a0\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3041
    goto :goto_4

    .line 3042
    :cond_6
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 3043
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u79fb\u9664\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3045
    :goto_4
    return-void

    .line 3023
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u6536\u85cf"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3024
    return-void
.end method

.method private toggleIncognito()V
    .locals 3

    .line 2328
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 2329
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "incognito"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2330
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

    .line 2331
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2332
    return-void
.end method

.method private toggleUa()V
    .locals 3

    .line 2956
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 2958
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

    .line 2960
    goto :goto_0

    .line 2959
    :catchall_0
    move-exception v0

    .line 2961
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 2963
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 2964
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2967
    :cond_0
    goto :goto_1

    .line 2966
    :catchall_1
    move-exception v0

    .line 2968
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

    .line 2969
    return-void
.end method

.method private uaPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 2933
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private updateNewTabVisibility()V
    .locals 4

    .line 740
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 741
    return-void

    .line 743
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    .line 744
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v1

    .line 745
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "about:blank"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 746
    :goto_1
    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 747
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_4

    .line 748
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 749
    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 750
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 751
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 752
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 753
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_2

    .line 755
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    .line 756
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 757
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xa0

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v2, v3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 758
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$17;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$17;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 759
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 768
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 770
    :cond_4
    :goto_2
    return-void
.end method

.method private updateProgress(I)V
    .locals 2

    .line 1162
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    .line 1163
    return-void

    .line 1165
    :cond_0
    const/16 v0, 0x64

    if-lt p1, v0, :cond_1

    .line 1166
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 1168
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1169
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1172
    :goto_0
    goto :goto_1

    .line 1171
    :catchall_0
    move-exception p1

    .line 1173
    :goto_1
    return-void
.end method

.method private verifyProxyPrefs()V
    .locals 4

    .line 1128
    :try_start_0
    const-string v0, "network.proxy.type"

    const-string v1, "network.proxy.http"

    const-string v2, "network.proxy.http_port"

    const-string v3, "network.proxy.ssl_port"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 1129
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$23;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$23;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1131
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1146
    goto :goto_0

    .line 1144
    :catchall_0
    move-exception v0

    .line 1145
    const-string v1, "UxProxyPrefs"

    const-string v2, "verify failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1147
    :goto_0
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 3108
    const v0, 0xffffff

    and-int/2addr p1, v0

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method public closePage()V
    .locals 0

    .line 1412
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V

    .line 1413
    return-void
.end method

.method public currentTitle()Ljava/lang/String;
    .locals 1

    .line 1402
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object v0
.end method

.method public currentUrl()Ljava/lang/String;
    .locals 2

    .line 1375
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v0

    .line 1376
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1377
    return-object v0

    .line 1380
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    .line 1381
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

    .line 1382
    :goto_0
    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_3

    .line 1383
    :cond_2
    return-object v0

    .line 1387
    :cond_3
    goto :goto_1

    .line 1386
    :catchall_0
    move-exception v0

    .line 1388
    :goto_1
    const-string v0, "https://www.bing.com/"

    return-object v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 1273
    const/4 p1, 0x0

    return p1
.end method

.method public download(Ljava/lang/String;)V
    .locals 3

    .line 1417
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1420
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1421
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, p1, v0, v2}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    .line 1422
    return-void

    .line 1418
    :cond_1
    :goto_0
    return-void
.end method

.method public hideOverlay()V
    .locals 4

    .line 429
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 432
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 433
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    .line 434
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 435
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$9;

    invoke-direct {v1, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$9;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 444
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 445
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 446
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 447
    const-wide/16 v2, 0xaa

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v2, v3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 448
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 449
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 450
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 454
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->consumePendingUrl()V

    .line 455
    return-void

    .line 430
    :cond_2
    :goto_1
    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .line 1219
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1220
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    .line 1221
    return v1

    .line 1224
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 1225
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1226
    return v1

    .line 1229
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 1230
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V

    .line 1231
    return v1

    .line 1233
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v0, :cond_3

    .line 1234
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    .line 1235
    return v1

    .line 1237
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 1238
    return v1
.end method

.method public onCreate(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 16

    .line 166
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 168
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    .line 169
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 170
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget v5, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 171
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 176
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 177
    const/16 v7, 0x10

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 178
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 179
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

    .line 181
    const-string v8, "ux_ic_back"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    .line 182
    const-string v8, "ux_ic_forward"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    .line 183
    const-string v8, "ux_ic_refresh"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    .line 184
    const-string v8, "ux_ic_more"

    invoke-direct {v1, v2, v8}, Lcom/termux/app/ux/UxBrowserPage;->barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v8

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    .line 186
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    .line 189
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 190
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 191
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/4 v10, 0x2

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 192
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const/high16 v10, 0x41580000    # 13.5f

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 193
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 194
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v10, "\u8f93\u5165\u7f51\u5740\u6216\u641c\u7d22"

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 195
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    iget v10, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 196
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

    .line 197
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 198
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 200
    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 201
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 202
    iget-object v14, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->barIconLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 209
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$1;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$1;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 224
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$2;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$2;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 249
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$3;

    invoke-direct {v4, v1}, Lcom/termux/app/ux/UxBrowserPage$3;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 261
    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v8, 0x1010078

    invoke-direct {v0, v2, v4, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    .line 262
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 263
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 264
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 265
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v14, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 264
    invoke-virtual {v0, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$4;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$4;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$5;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$5;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 282
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$6;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$6;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->more:Landroid/widget/ImageView;

    new-instance v8, Lcom/termux/app/ux/UxBrowserPage$7;

    invoke-direct {v8, v1}, Lcom/termux/app/ux/UxBrowserPage$7;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    .line 302
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 303
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 304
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

    .line 305
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 306
    const/high16 v8, 0x1f000000

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 307
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 308
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 310
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    .line 311
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 312
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 313
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    const-string v8, "\u6b64\u7ad9\u663e\u793a\u4e0d\u5168\uff0c\u5efa\u8bae\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 318
    const-string v8, "\u7528\u6d4f\u89c8\u5668\u6253\u5f00"

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 320
    const-string v8, "sans-serif-medium"

    invoke-static {v8, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 321
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 322
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 323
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

    .line 324
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 325
    iget v8, v1, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 326
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v1, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 327
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 328
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 330
    invoke-direct {v1, v13}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 331
    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    new-instance v7, Lcom/termux/app/ux/UxBrowserPage$8;

    invoke-direct {v7, v1}, Lcom/termux/app/ux/UxBrowserPage$8;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 337
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 340
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 341
    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 342
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 343
    invoke-direct {v1, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 342
    invoke-virtual {v7, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    .line 346
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    new-instance v0, Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    .line 350
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7}, Lorg/mozilla/geckoview/GeckoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    :try_start_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/GeckoView;->setImportantForAutofill(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 359
    goto :goto_0

    .line 358
    :catchall_0
    move-exception v0

    .line 360
    :goto_0
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 362
    :try_start_1
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v7}, Lorg/mozilla/geckoview/GeckoView;->setBackgroundColor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 364
    goto :goto_1

    .line 363
    :catchall_1
    move-exception v0

    .line 366
    :goto_1
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->initGecko(Landroid/content/Context;)V

    .line 370
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildNewTabPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    .line 371
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 373
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v7, v8, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildTabSheet(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    .line 378
    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->contentWrap:Landroid/widget/FrameLayout;

    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 381
    invoke-direct/range {p0 .. p1}, Lcom/termux/app/ux/UxBrowserPage;->buildBottomBar(Landroid/content/Context;)V

    .line 383
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 384
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    .line 390
    iget-object v7, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 391
    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    iget v7, v1, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 392
    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    .line 398
    iget-object v2, v1, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 399
    iget-object v2, v1, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    iput-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->root:Landroid/view/View;

    .line 403
    if-eqz v3, :cond_0

    .line 404
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 406
    :cond_0
    return-void
.end method

.method public onHide()V
    .locals 2

    .line 1204
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1205
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->dismissTabSheetNow()V

    .line 1206
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 1207
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1209
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1210
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1213
    :cond_0
    goto :goto_0

    .line 1212
    :catchall_0
    move-exception v0

    .line 1214
    :goto_0
    return-void
.end method

.method public onShow()V
    .locals 3

    .line 1177
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 1178
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "incognito"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 1179
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 1181
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1182
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1185
    :cond_0
    goto :goto_0

    .line 1184
    :catchall_0
    move-exception v0

    .line 1186
    :goto_0
    sget-boolean v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    if-eqz v0, :cond_1

    .line 1187
    sput-boolean v2, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    .line 1188
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "desktop"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 1189
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 1190
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    .line 1192
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1194
    goto :goto_1

    .line 1193
    :catchall_1
    move-exception v0

    .line 1198
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->consumePendingUrl()V

    .line 1199
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 1200
    return-void
.end method

.method public openUrl(Ljava/lang/String;)V
    .locals 1

    .line 1395
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1396
    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->requestOpenUrl(Ljava/lang/String;)V

    .line 1398
    :cond_0
    return-void
.end method

.method public showOverlay(Landroid/view/View;)V
    .locals 4

    .line 410
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 413
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 414
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    .line 415
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 416
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 415
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 418
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 419
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 422
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 424
    invoke-static {p1}, Lcom/termux/app/ux/UxPageAnim;->animateIn(Landroid/view/View;)V

    .line 425
    return-void

    .line 411
    :cond_2
    :goto_1
    return-void
.end method

.method public showPage(Landroid/view/View;)V
    .locals 0

    .line 1407
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showOverlay(Landroid/view/View;)V

    .line 1408
    return-void
.end method
