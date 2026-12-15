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

    .line 1675
    if-ltz p1, :cond_3

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne p1, v0, :cond_0

    goto :goto_2

    .line 1678
    :cond_0
    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1679
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1680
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

    .line 1681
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

    .line 1682
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1684
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1685
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1687
    goto :goto_1

    .line 1686
    :catchall_0
    move-exception p1

    .line 1688
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 1689
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1690
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1691
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 1692
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 1693
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 1694
    return-void

    .line 1676
    :cond_3
    :goto_2
    return-void
.end method

.method private animateTabSwap()V
    .locals 3

    .line 752
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    if-nez v0, :cond_0

    .line 753
    return-void

    .line 755
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 756
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView;->setAlpha(F)V

    .line 757
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 758
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 759
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 760
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 761
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 763
    goto :goto_0

    .line 762
    :catchall_0
    move-exception v0

    .line 764
    :goto_0
    return-void
.end method

.method private applyProxyPrefs()V
    .locals 6

    .line 1072
    const-string v0, "127.0.0.1"

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1074
    const-string v2, "network.proxy.type"

    .line 1075
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1074
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1076
    const-string v2, "network.proxy.http"

    .line 1077
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1076
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1078
    const-string v2, "network.proxy.http_port"

    .line 1079
    const/16 v3, 0x46a0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v2

    .line 1078
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1080
    const-string v2, "network.proxy.ssl"

    .line 1081
    invoke-static {v2, v0, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1080
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1082
    const-string v0, "network.proxy.ssl_port"

    .line 1083
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setIntPref(Ljava/lang/String;Ljava/lang/Integer;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1082
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1084
    const-string v0, "network.proxy.share_proxy_settings"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1085
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setBoolPref(Ljava/lang/String;Ljava/lang/Boolean;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1084
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1086
    const-string v0, "network.proxy.no_proxies_on"

    const-string v2, ""

    .line 1087
    invoke-static {v0, v2, v4}, Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;->setStringPref(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoPreferenceController$SetGeckoPreference;

    move-result-object v0

    .line 1086
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1089
    invoke-static {v1}, Lorg/mozilla/geckoview/GeckoPreferenceController;->setGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$22;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$22;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1090
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1099
    goto :goto_0

    .line 1097
    :catchall_0
    move-exception v0

    .line 1098
    const-string v1, "UxProxyPrefs"

    const-string v2, "apply failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1100
    :goto_0
    return-void
.end method

.method private applyUaMode()V
    .locals 2

    .line 2923
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 2924
    return-void

    .line 2926
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-result-object v0

    .line 2927
    iget-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    if-eqz v1, :cond_1

    .line 2928
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 2929
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V

    goto :goto_0

    .line 2931
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setUserAgentMode(I)V

    .line 2932
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->setViewportMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2935
    :goto_0
    goto :goto_1

    .line 2934
    :catchall_0
    move-exception v0

    .line 2936
    :goto_1
    return-void
.end method

.method private barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .line 558
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method private barIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/ImageView;
    .locals 3

    .line 1454
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1456
    :try_start_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1457
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1456
    invoke-virtual {p1, p2, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1458
    if-eqz p1, :cond_0

    .line 1459
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1462
    :cond_0
    goto :goto_0

    .line 1461
    :catchall_0
    move-exception p1

    .line 1464
    :goto_0
    :try_start_1
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1466
    goto :goto_1

    .line 1465
    :catchall_1
    move-exception p1

    .line 1467
    :goto_1
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1468
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rippleCircle()Landroid/graphics/drawable/RippleDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1469
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 1470
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 1471
    return-object v0
.end method

.method private barIconLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1484
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1485
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1486
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1487
    return-object v0
.end method

.method private bindDelegates()V
    .locals 2

    .line 891
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 892
    return-void

    .line 894
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$18;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$18;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V

    .line 925
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$19;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$19;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V

    .line 1020
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$20;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$20;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    .line 1056
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$21;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$21;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 1062
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindPromptDelegate()V

    .line 1066
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v0}, Lcom/termux/app/ux/UxWebDebug;->bindSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1067
    return-void
.end method

.method private bindPromptDelegate()V
    .locals 2

    .line 2389
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 2390
    return-void

    .line 2392
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$51;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$51;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V

    .line 2746
    return-void
.end method

.method private bmPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 2958
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_bookmarks"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 654
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 655
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 656
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 657
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 658
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 659
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 660
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$16;

    invoke-direct {v2, p0, p2}, Lcom/termux/app/ux/UxBrowserPage$16;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 668
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 669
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

    .line 670
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 671
    const/high16 p1, 0x41880000    # 17.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 672
    const/16 p1, 0x11

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 673
    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 674
    const-string v3, "sans-serif-medium"

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 675
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 676
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE_2:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 677
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 678
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 679
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42580000    # 54.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 681
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 682
    invoke-static {p2}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 683
    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 684
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 685
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 686
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 687
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 688
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 690
    const/high16 p2, 0x40a00000    # 5.0f

    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 691
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 692
    return-object v0
.end method

.method private browserSettings()Landroid/content/SharedPreferences;
    .locals 3

    .line 2320
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private buildBottomBar(Landroid/content/Context;)V
    .locals 5

    .line 459
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 460
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 461
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 462
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 461
    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    .line 465
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 466
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 467
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 468
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 469
    const/high16 v2, 0x42500000    # 52.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 468
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$10;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$10;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_back"

    const-string v1, "\u7f51\u9875\u540e\u9000"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    .line 478
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navBack:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$11;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$11;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v0, "ux_ic_forward"

    const-string v1, "\u7f51\u9875\u524d\u8fdb"

    invoke-direct {p0, v0, v1, p1}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    .line 487
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->navForward:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$12;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$12;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_home"

    const-string v2, "\u4e3b\u9875"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 495
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 489
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCounter()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$13;

    invoke-direct {v0, p0}, Lcom/termux/app/ux/UxBrowserPage$13;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    const-string v1, "ux_ic_more"

    const-string v2, "\u83dc\u5355"

    invoke-direct {p0, v1, v2, v0}, Lcom/termux/app/ux/UxBrowserPage;->navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    .line 503
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->barGlyphLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 499
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    return-void
.end method

.method private buildNewTabPage(Landroid/content/Context;)Landroid/view/View;
    .locals 14

    .line 563
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 564
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 565
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 567
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 568
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 569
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

    .line 570
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 573
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 574
    const-string v7, "\u6d4f\u89c8"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 575
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 576
    const-string v7, "sans-serif-medium"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 577
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 578
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 580
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 581
    const-string v7, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740\uff0c\u6216\u4ece\u4e0b\u65b9\u4e66\u7b7e\u5f00\u59cb"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 582
    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 583
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 584
    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    invoke-virtual {v3, v8, v9, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 585
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 587
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 588
    const-string v9, "\u641c\u7d22\u6216\u8f93\u5165\u7f51\u5740"

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 589
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 590
    iget v9, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 591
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

    .line 592
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 593
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 594
    new-instance v9, Lcom/termux/app/ux/UxBrowserPage$15;

    invoke-direct {v9, p0}, Lcom/termux/app/ux/UxBrowserPage$15;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 601
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 603
    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {p0, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 604
    invoke-virtual {v2, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 606
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v3

    .line 607
    array-length v9, v3

    if-lez v9, :cond_5

    .line 608
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 609
    const-string v10, "\u4e66\u7b7e"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 610
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 611
    iget v7, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 612
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 614
    invoke-direct {p0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 615
    invoke-virtual {v2, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 618
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 619
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 621
    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v9}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 622
    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 624
    nop

    .line 625
    array-length v2, v3

    const/16 v7, 0x8

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 626
    const/4 v7, 0x0

    move v9, v8

    :goto_0
    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v9, v2, :cond_4

    .line 627
    rem-int/lit8 v11, v9, 0x4

    if-nez v11, :cond_1

    .line 628
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 629
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 630
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 632
    if-nez v9, :cond_0

    move v12, v8

    goto :goto_1

    :cond_0
    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {p0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    :goto_1
    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 633
    invoke-virtual {v6, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    :cond_1
    aget-object v11, v3, v9

    .line 636
    const/16 v12, 0x9

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    .line 637
    if-ltz v12, :cond_2

    invoke-virtual {v11, v8, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_2
    move-object v13, v11

    .line 638
    :goto_2
    if-ltz v12, :cond_3

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 639
    :cond_3
    invoke-direct {p0, v13, v11}, Lcom/termux/app/ux/UxBrowserPage;->bookmarkTile(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 626
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 643
    :cond_4
    const/4 v3, 0x4

    rem-int/2addr v2, v3

    .line 644
    if-eqz v2, :cond_5

    .line 645
    nop

    :goto_3
    if-ge v2, v3, :cond_5

    .line 646
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v1, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 650
    :cond_5
    return-object v0
.end method

.method private buildTabSheet(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 7

    .line 1739
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1740
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1742
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    .line 1743
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/high16 v3, 0x73000000

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1744
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    .line 1745
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$34;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$34;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1750
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1753
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    .line 1754
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1755
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1756
    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1757
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 1758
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

    .line 1759
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1760
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1762
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    .line 1763
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1764
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    .line 1765
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1766
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1768
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1771
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1772
    const-string p1, "+"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1773
    const/high16 p1, 0x41d00000    # 26.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1774
    const/16 p1, 0x11

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1775
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1776
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1777
    const-string p1, "\u65b0\u5efa\u6807\u7b7e"

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1778
    new-instance p1, Lcom/termux/app/ux/UxBrowserPage$35;

    invoke-direct {p1, p0}, Lcom/termux/app/ux/UxBrowserPage$35;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1784
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1785
    const/high16 v3, 0x42580000    # 54.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1784
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1787
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1789
    const/16 v1, 0x50

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1790
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1791
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 1792
    return-object v0
.end method

.method private closeTab(I)V
    .locals 4

    .line 1697
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    .line 1698
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u81f3\u5c11\u4fdd\u7559\u4e00\u4e2a\u6807\u7b7e"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1699
    return-void

    .line 1702
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1703
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ne p1, v0, :cond_1

    move v1, v2

    .line 1704
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession;

    .line 1705
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_2

    .line 1706
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1708
    :cond_2
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_3

    .line 1709
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1712
    :cond_3
    :try_start_1
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1714
    goto :goto_0

    .line 1713
    :catchall_0
    move-exception v0

    .line 1715
    :goto_0
    :try_start_2
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    if-ge p1, v0, :cond_4

    .line 1716
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    goto :goto_1

    .line 1717
    :cond_4
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_5

    .line 1718
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1720
    :cond_5
    :goto_1
    if-eqz v1, :cond_8

    .line 1721
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession;

    iput-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1722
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

    .line 1723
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

    .line 1724
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1725
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 1726
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1727
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1728
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 1729
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 1731
    :cond_8
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1733
    goto :goto_3

    .line 1732
    :catchall_1
    move-exception p1

    .line 1734
    :goto_3
    return-void
.end method

.method private closeTabFromSheet(I)V
    .locals 2

    .line 1966
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 1969
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    .line 1970
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    .line 1971
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resetToFreshTab()V

    .line 1972
    return-void

    .line 1974
    :cond_1
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->closeTab(I)V

    .line 1975
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    .line 1976
    return-void

    .line 1967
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

    .line 2362
    if-nez p0, :cond_0

    .line 2363
    return-void

    .line 2366
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2368
    goto :goto_0

    .line 2367
    :catchall_0
    move-exception p0

    .line 2369
    :goto_0
    return-void
.end method

.method private copyCurrentUrl()V
    .locals 3

    .line 3081
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "clipboard"

    .line 3082
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 3083
    if-eqz v0, :cond_0

    .line 3084
    const-string v1, "url"

    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 3085
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u5df2\u590d\u5236\u7f51\u5740"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3088
    :cond_0
    goto :goto_0

    .line 3087
    :catchall_0
    move-exception v0

    .line 3089
    :goto_0
    return-void
.end method

.method private static describeTaskState(Lcom/termux/app/ux/UxDownloader$Task;)Ljava/lang/String;
    .locals 3

    .line 3055
    iget v0, p0, Lcom/termux/app/ux/UxDownloader$Task;->state:I

    packed-switch v0, :pswitch_data_0

    .line 3065
    const-string p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 3061
    :pswitch_0
    const-string p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 3059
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

    .line 3057
    :pswitch_2
    const-string p0, "\u5b8c\u6210"

    return-object p0

    .line 3063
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

    .line 1842
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 1843
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 1844
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1845
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1846
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1848
    :cond_0
    return-void
.end method

.method private downloadCurrentLink()V
    .locals 4

    .line 3038
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 3039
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

    .line 3043
    :cond_0
    invoke-static {v0}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3044
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v2, v1}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    move-result-object v0

    .line 3045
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

    .line 3046
    return-void

    .line 3040
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u4e0b\u8f7d"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3041
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 3127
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

    .line 2755
    const-class v0, Lcom/termux/app/ux/UxBrowserPage;

    monitor-enter v0

    .line 2756
    :try_start_0
    sget-object v1, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 2757
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 2758
    const/4 v3, 0x0

    sput-object v3, Lcom/termux/app/ux/UxBrowserPage;->sFilePromptResult:Lorg/mozilla/geckoview/GeckoResult;

    .line 2759
    sput-object v3, Lcom/termux/app/ux/UxBrowserPage;->sFilePrompt:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;

    .line 2760
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2761
    const/4 v0, 0x0

    if-eqz v1, :cond_a

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 2765
    :cond_0
    const/4 v4, 0x1

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 2766
    :goto_0
    if-eqz p1, :cond_9

    if-nez v3, :cond_2

    goto/16 :goto_4

    .line 2770
    :cond_2
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p0

    .line 2771
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 2772
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-le v5, v4, :cond_6

    .line 2773
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 2774
    move v5, v0

    :goto_1
    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 2775
    invoke-virtual {p0, v5}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v6

    .line 2776
    if-eqz v6, :cond_3

    .line 2777
    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2774
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 2780
    :cond_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 2781
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_2

    .line 2783
    :cond_5
    new-array p0, v0, [Landroid/net/Uri;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/Uri;

    invoke-virtual {v2, v3, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;[Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2785
    :goto_2
    goto :goto_3

    :cond_6
    if-eqz p1, :cond_7

    .line 2786
    invoke-virtual {v2, v3, p1}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_3

    .line 2787
    :cond_7
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/content/ClipData;->getItemCount()I

    move-result p1

    if-ne p1, v4, :cond_8

    .line 2788
    invoke-virtual {p0, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 2789
    invoke-virtual {p0, v0}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->confirm(Landroid/content/Context;Landroid/net/Uri;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    goto :goto_3

    .line 2791
    :cond_8
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2795
    :goto_3
    goto :goto_5

    .line 2767
    :cond_9
    :goto_4
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2768
    return v4

    .line 2793
    :catchall_0
    move-exception p0

    .line 2794
    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$FilePrompt;->dismiss()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/termux/app/ux/UxBrowserPage;->completePrompt(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;)V

    .line 2796
    :goto_5
    return v4

    .line 2762
    :cond_a
    :goto_6
    return v0

    .line 2760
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

    .line 2880
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    if-nez v0, :cond_0

    .line 2881
    return-void

    .line 2883
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2884
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2886
    :try_start_0
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2887
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2888
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2889
    const v2, 0x3f75c28f    # 0.96f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2890
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2891
    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v2, v3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 2892
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$55;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$55;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 2893
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 2903
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2911
    goto :goto_0

    .line 2904
    :catchall_0
    move-exception v1

    .line 2906
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    .line 2907
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2910
    :cond_1
    goto :goto_0

    .line 2909
    :catchall_1
    move-exception v0

    .line 2912
    :goto_0
    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    .line 1442
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "input_method"

    .line 1443
    invoke-virtual {v0, v1}, Lcom/termux/app/ux/UxShellActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1444
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 1445
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1448
    :cond_0
    goto :goto_0

    .line 1447
    :catchall_0
    move-exception v0

    .line 1449
    :goto_0
    return-void
.end method

.method private hideNotice()V
    .locals 2

    .line 1433
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1434
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V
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
    return-void
.end method

.method private hideTabSheet()V
    .locals 4

    .line 1819
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 1822
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 1823
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1824
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1825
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

    .line 1826
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1827
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1828
    const/high16 v1, 0x41d00000    # 26.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1829
    const-wide/16 v1, 0xa0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    const v2, 0x3fb33333    # 1.4f

    invoke-direct {v1, v2}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    .line 1830
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$36;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$36;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1831
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1837
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1838
    return-void

    .line 1820
    :cond_1
    :goto_0
    return-void
.end method

.method private historyPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 2242
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_history"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 697
    nop

    .line 698
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 699
    if-ltz v0, :cond_0

    .line 700
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 699
    :cond_0
    move-object v0, p0

    .line 702
    :goto_0
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 703
    if-ltz v1, :cond_1

    .line 704
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 706
    :cond_1
    const-string v1, "www."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 707
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 709
    :cond_2
    return-object v0

    .line 710
    :catchall_0
    move-exception v0

    .line 711
    return-object p0
.end method

.method private static humanSize(J)Ljava/lang/String;
    .locals 4

    .line 3070
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 3071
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

    .line 3073
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v2, p0, v2

    if-gez v2, :cond_1

    .line 3074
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

    .line 3076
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

    .line 785
    const-string v0, ""

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 790
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v2

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v4}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/termux/app/ux/UxLocalProxy;->start(Landroid/content/Context;)Z

    move-result v2

    .line 797
    new-instance v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    invoke-direct {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;-><init>()V

    .line 798
    invoke-virtual {v4, v1}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->javaScriptEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 799
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->remoteDebuggingEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 800
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->loginAutofillEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 801
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->creditCardSecurityCodeEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 802
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->isolatedProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 803
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->appZygoteProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 804
    invoke-virtual {v4, v3}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->extensionsProcessEnabled(Z)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 822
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

    .line 823
    invoke-virtual {v4, v5}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->arguments([Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;

    move-result-object v4

    .line 829
    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoRuntimeSettings$Builder;->build()Lorg/mozilla/geckoview/RuntimeSettings;

    move-result-object v4

    check-cast v4, Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    .line 830
    iget-object v5, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v5}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lorg/mozilla/geckoview/GeckoRuntime;->create(Landroid/content/Context;Lorg/mozilla/geckoview/GeckoRuntimeSettings;)Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v4

    sput-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    .line 831
    sget-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-static {v4}, Lcom/termux/app/ux/UxWebDebug;->install(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 835
    if-eqz v2, :cond_0

    .line 836
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyProxyPrefs()V

    .line 839
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 840
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    sget-object v4, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v2, v4}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 841
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 842
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 843
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 844
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 845
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 846
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v4, "\u65b0\u6807\u7b7e"

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 847
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 848
    iput v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 849
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 850
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 853
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "desktop"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 854
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 856
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 858
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 859
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->sessionReady:Z

    .line 863
    invoke-static {}, Lcom/termux/app/ux/UxLocalProxy;->get()Lcom/termux/app/ux/UxLocalProxy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/termux/app/ux/UxLocalProxy;->reload(Landroid/content/Context;)V

    .line 865
    iget-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    if-nez p1, :cond_1

    .line 866
    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->loadRequested:Z

    .line 867
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v0, "https://www.bing.com/"

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 876
    :cond_1
    goto :goto_0

    .line 869
    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 871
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

    .line 872
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 873
    const-string v0, "UxBrowser"

    const-string v1, "GeckoView init failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 875
    goto :goto_0

    .line 874
    :catchall_1
    move-exception v0

    .line 877
    :goto_0
    return-void
.end method

.method private isBookmarked(Ljava/lang/String;)Z
    .locals 6

    .line 2991
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 2992
    return v0

    .line 2994
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 2995
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 2996
    if-ltz v5, :cond_1

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 2997
    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2998
    const/4 p1, 0x1

    return p1

    .line 2994
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 3001
    :cond_3
    return v0
.end method

.method private static isDownloadUrl(Ljava/lang/String;)Z
    .locals 32

    .line 1330
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1331
    return v1

    .line 1333
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 1334
    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 1335
    if-lez v2, :cond_1

    .line 1336
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1338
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

    .line 1344
    move v3, v1

    :goto_0
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_3

    aget-object v4, v2, v3

    .line 1345
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1346
    const/4 v0, 0x1

    return v0

    .line 1344
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1349
    :cond_3
    return v1
.end method

.method private loadBookmarks()[Ljava/lang/String;
    .locals 4

    .line 2964
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bmPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2965
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2968
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2966
    :cond_1
    :goto_0
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 2969
    :catchall_0
    move-exception v1

    .line 2970
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private loadHistory()[Ljava/lang/String;
    .locals 7

    .line 2291
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->historyPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "items"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2292
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 2295
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2296
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 2297
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 2298
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2296
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2301
    :cond_2
    new-array v1, v0, [Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1

    .line 2293
    :cond_3
    :goto_1
    new-array v0, v0, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 2302
    :catchall_0
    move-exception v1

    .line 2303
    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private menuDivider(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 1627
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1628
    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1629
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 1630
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1631
    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1632
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1633
    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1634
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1635
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1636
    return-void
.end method

.method private menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1601
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1602
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1603
    const/high16 p3, 0x41600000    # 14.0f

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1604
    sget p3, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1605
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

    .line 1606
    const/4 p3, 0x1

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1607
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1608
    new-instance p3, Lcom/termux/app/ux/UxBrowserPage$33;

    invoke-direct {p3, p0, p2, p4}, Lcom/termux/app/ux/UxBrowserPage$33;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/PopupWindow;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1622
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1624
    return-void
.end method

.method private navIcon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 4

    .line 507
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 508
    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p1

    .line 509
    if-eqz p1, :cond_0

    .line 510
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 512
    :cond_0
    iget p1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 513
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

    .line 514
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 515
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 516
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 517
    return-object v0
.end method

.method private newTab(Ljava/lang/String;)V
    .locals 5

    .line 1647
    :try_start_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1648
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 1649
    sget-object v1, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1650
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1651
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1652
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v3, "\u65b0\u6807\u7b7e"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1653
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

    .line 1654
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 1655
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1656
    if-eqz p1, :cond_1

    move-object v1, p1

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    iput-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 1657
    iput-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 1658
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 1659
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1660
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 1661
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 1662
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1663
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    goto :goto_2

    .line 1665
    :cond_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 1667
    :goto_2
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V

    .line 1668
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1671
    goto :goto_3

    .line 1669
    :catchall_0
    move-exception p1

    .line 1670
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u65b0\u5efa\u6807\u7b7e\u5931\u8d25"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1672
    :goto_3
    return-void
.end method

.method private normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1313
    const-string v0, "http://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1314
    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "about:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1317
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

    .line 1318
    :goto_0
    if-eqz v1, :cond_2

    .line 1319
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1322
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

    .line 1323
    :catchall_0
    move-exception v1

    .line 1324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1315
    :cond_3
    :goto_1
    return-object p1
.end method

.method private openInSystemBrowser(Ljava/lang/String;)V
    .locals 2

    .line 1410
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1411
    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1412
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1, v0}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1415
    goto :goto_0

    .line 1413
    :catchall_0
    move-exception p1

    .line 1414
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u7cfb\u7edf\u6d4f\u89c8\u5668"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1416
    :goto_0
    return-void
.end method

.method private panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 2195
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2196
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2197
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2198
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

    .line 2199
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2200
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2201
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2202
    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$50;

    invoke-direct {v2, p0, p1, p5}, Lcom/termux/app/ux/UxBrowserPage$50;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2215
    new-instance p1, Landroid/widget/ImageView;

    iget-object p5, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2216
    invoke-direct {p0, p2}, Lcom/termux/app/ux/UxBrowserPage;->resDrawable(Ljava/lang/String;)I

    move-result p2

    .line 2217
    if-eqz p2, :cond_0

    .line 2218
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 2220
    :cond_0
    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 2221
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x41b80000    # 23.0f

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p5

    invoke-direct {p0, p4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p4

    invoke-direct {p2, p5, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2223
    new-instance p1, Landroid/widget/TextView;

    iget-object p2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2224
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2225
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2226
    iget p2, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2227
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 2228
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2229
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2231
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2232
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2234
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2236
    return-object v0
.end method

.method private panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 6

    .line 2190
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

    .line 2175
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2176
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2177
    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2178
    return-object v0
.end method

.method private pillBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1499
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1500
    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1501
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1502
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v1

    iget v2, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1503
    return-object v0
.end method

.method private promptTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2373
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2374
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2376
    :cond_0
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 2377
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2379
    :cond_1
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2380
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

    .line 1354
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

    .line 2246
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

    .line 2247
    const-string v0, "http"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_9

    .line 2251
    :cond_0
    if-nez p2, :cond_1

    :try_start_0
    const-string p2, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2252
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadHistory()[Ljava/lang/String;

    move-result-object v0

    .line 2254
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/16 v2, 0x9

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    .line 2255
    array-length v1, v0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_4

    aget-object v5, v0, v4

    .line 2256
    if-nez v5, :cond_2

    .line 2257
    goto :goto_2

    .line 2259
    :cond_2
    invoke-virtual {v5, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 2260
    if-ltz v6, :cond_3

    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2261
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 2262
    goto :goto_3

    .line 2255
    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 2266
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

    .line 2267
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p2, 0xa

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2268
    nop

    .line 2269
    array-length v4, v0

    move v5, v3

    :goto_4
    if-ge v3, v4, :cond_b

    aget-object v6, v0, v3

    .line 2270
    if-eqz v6, :cond_a

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 2271
    goto :goto_6

    .line 2273
    :cond_6
    invoke-virtual {v6, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 2274
    if-ltz v7, :cond_7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_7
    move-object v7, v6

    .line 2275
    :goto_5
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 2276
    goto :goto_6

    .line 2278
    :cond_8
    const/16 v7, 0xc7

    if-lt v5, v7, :cond_9

    .line 2279
    goto :goto_7

    .line 2281
    :cond_9
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2282
    add-int/lit8 v5, v5, 0x1

    .line 2269
    :cond_a
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 2284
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

    .line 2286
    goto :goto_8

    .line 2285
    :catchall_0
    move-exception p1

    .line 2287
    :goto_8
    return-void

    .line 2248
    :cond_c
    :goto_9
    return-void
.end method

.method private refreshAddressDisplay()V
    .locals 2

    .line 771
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 774
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v0

    .line 775
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 779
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

    .line 780
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 781
    return-void

    .line 776
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 777
    return-void

    .line 772
    :cond_5
    :goto_2
    return-void
.end method

.method private refreshNavButtons()V
    .locals 4

    .line 1262
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3eb33333    # 0.35f

    if-eqz v0, :cond_1

    .line 1263
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->back:Landroid/widget/ImageView;

    iget-boolean v3, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1265
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->forward:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 1266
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

    .line 1269
    :cond_3
    goto :goto_2

    .line 1268
    :catchall_0
    move-exception v0

    .line 1270
    :goto_2
    return-void
.end method

.method private refreshTabCounter()V
    .locals 3

    .line 552
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 553
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    :cond_0
    return-void
.end method

.method private refreshTabSheet()V
    .locals 16

    .line 1852
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    .line 1853
    return-void

    .line 1855
    :cond_0
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1856
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 1857
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_e

    .line 1858
    nop

    .line 1859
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

    .line 1860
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

    .line 1861
    :goto_2
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1862
    :cond_3
    const-string v7, "\u65b0\u6807\u7b7e"

    .line 1864
    :cond_4
    iget v8, v0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    const/4 v9, 0x1

    if-ne v3, v8, :cond_5

    move v8, v9

    goto :goto_3

    :cond_5
    move v8, v2

    .line 1866
    :goto_3
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1867
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1868
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1869
    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    invoke-virtual {v10, v11, v2, v12, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1870
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1871
    invoke-direct {v0}, Lcom/termux/app/ux/UxBrowserPage;->selectableBg()Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1872
    const/high16 v11, 0x41400000    # 12.0f

    if-eqz v8, :cond_6

    .line 1874
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1875
    iget v13, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const v14, 0xffffff

    and-int/2addr v13, v14

    const/high16 v14, 0x14000000

    or-int/2addr v13, v14

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1876
    invoke-direct {v0, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v12, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1877
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1879
    :cond_6
    new-instance v12, Lcom/termux/app/ux/UxBrowserPage$37;

    invoke-direct {v12, v0, v3}, Lcom/termux/app/ux/UxBrowserPage$37;-><init>(Lcom/termux/app/ux/UxBrowserPage;I)V

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1886
    new-instance v12, Landroid/widget/FrameLayout;

    iget-object v13, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v12, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1887
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1888
    iget v14, v0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1889
    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1890
    invoke-virtual {v12, v13}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1892
    new-instance v13, Landroid/widget/TextView;

    iget-object v14, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v13, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1893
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

    .line 1894
    :goto_4
    if-nez v5, :cond_9

    goto :goto_5

    :cond_9
    move-object v6, v5

    :goto_5
    invoke-static {v6}, Lcom/termux/app/ux/UxBrowserPage;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1895
    if-eqz v14, :cond_a

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_a

    .line 1896
    invoke-virtual {v6, v2, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v15}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_6

    :cond_a
    const-string v6, "\u65b0"

    .line 1895
    :goto_6
    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1897
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1898
    const/16 v6, 0x11

    invoke-virtual {v13, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1899
    iget v11, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1900
    const-string v11, "sans-serif-medium"

    invoke-static {v11, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1901
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v15, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1904
    new-instance v15, Landroid/widget/ImageView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v15, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1905
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1906
    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    .line 1907
    invoke-virtual {v15, v6, v6, v6, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1908
    const/4 v6, 0x4

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1909
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v15, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1911
    if-eqz v14, :cond_b

    .line 1912
    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    new-instance v14, Lcom/termux/app/ux/UxBrowserPage$38;

    invoke-direct {v14, v0, v15, v13}, Lcom/termux/app/ux/UxBrowserPage$38;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-static {v6, v5, v14}, Lcom/termux/app/ux/UxSiteIcon;->load(Landroid/content/Context;Ljava/lang/String;Lcom/termux/app/ux/UxSiteIcon$Callback;)V

    .line 1923
    :cond_b
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v13

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    invoke-direct {v5, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1924
    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {v0, v6}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1925
    invoke-virtual {v10, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1927
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1928
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1929
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1930
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1931
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1932
    if-eqz v8, :cond_c

    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    goto :goto_7

    :cond_c
    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    :goto_7
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1933
    if-eqz v8, :cond_d

    .line 1934
    invoke-static {v11, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    goto :goto_8

    :cond_d
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 1933
    :goto_8
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1935
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1938
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1939
    const-string v6, "\u00d7"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1940
    const/high16 v6, 0x41b00000    # 22.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1941
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1942
    iget v6, v0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1943
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1944
    const-string v6, "\u5173\u95ed\u6807\u7b7e"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1945
    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$39;

    invoke-direct {v6, v0, v3}, Lcom/termux/app/ux/UxBrowserPage$39;-><init>(Lcom/termux/app/ux/UxBrowserPage;I)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1950
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42300000    # 44.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-direct {v0, v8}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1952
    iget-object v5, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 1953
    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {v0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v7

    invoke-direct {v6, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1952
    invoke-virtual {v5, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1857
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1956
    :cond_e
    iget-object v2, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    if-eqz v2, :cond_f

    .line 1957
    iget-object v2, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 1958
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

    .line 1959
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1961
    :cond_f
    iget-object v1, v0, Lcom/termux/app/ux/UxBrowserPage;->tabRows:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lcom/termux/app/ux/UxPageAnim;->installClickFeedback(Landroid/view/View;)V

    .line 1962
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

    .line 1476
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1477
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1476
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 1478
    :catchall_0
    move-exception p1

    .line 1479
    const/4 p1, 0x0

    return p1
.end method

.method private resetToFreshTab()V
    .locals 5

    .line 1980
    const-string v0, ""

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1982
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

    .line 1984
    :try_start_1
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoSession;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1986
    goto :goto_1

    .line 1985
    :catchall_0
    move-exception v3

    .line 1982
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1989
    :cond_0
    goto :goto_2

    .line 1988
    :catchall_1
    move-exception v2

    .line 1990
    :goto_2
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1991
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1992
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1994
    :try_start_2
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v2}, Lorg/mozilla/geckoview/GeckoSession;-><init>()V

    .line 1995
    sget-object v3, Lcom/termux/app/ux/UxBrowserPage;->sRuntime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1996
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 1997
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSessions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1998
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabTitles:Ljava/util/List;

    const-string v4, "\u65b0\u6807\u7b7e"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1999
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabUrls:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2000
    iput v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activeTab:I

    .line 2001
    iput-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2002
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 2003
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 2004
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->bindDelegates()V

    .line 2005
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->geckoView:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/GeckoView;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 2006
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->animateTabSwap()V

    .line 2007
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->showNewTabPage()V

    .line 2008
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshAddressDisplay()V

    .line 2009
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->updateNewTabVisibility()V

    .line 2010
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshNavButtons()V

    .line 2011
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabCounter()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2013
    goto :goto_3

    .line 2012
    :catchall_2
    move-exception v0

    .line 2014
    :goto_3
    return-void
.end method

.method private resolveTheme()V
    .locals 2

    .line 3096
    const-string v0, "uxBg"

    sget v1, Lcom/termux/app/ux/UxTokens;->BG:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageBg:I

    .line 3097
    const-string v0, "uxSurface"

    sget v1, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->barBg:I

    .line 3098
    const-string v0, "uxDivider"

    sget v1, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->stroke:I

    .line 3099
    const-string v0, "uxText"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    .line 3100
    const-string v0, "uxTextSecondary"

    sget v1, Lcom/termux/app/ux/UxTokens;->MUTED:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    .line 3101
    const-string v0, "colorPrimary"

    sget v1, Lcom/termux/app/ux/UxTokens;->INK:I

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->themeColor(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/termux/app/ux/UxBrowserPage;->accent:I

    .line 3102
    return-void
.end method

.method private rippleCircle()Landroid/graphics/drawable/RippleDrawable;
    .locals 4

    .line 1491
    iget v0, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    const/16 v1, 0x1a

    invoke-direct {p0, v0, v1}, Lcom/termux/app/ux/UxBrowserPage;->withAlpha(II)I

    move-result v0

    .line 1492
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1493
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1494
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1495
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method private rowLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 2182
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2184
    int-to-float p1, p1

    invoke-direct {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2185
    return-object v0
.end method

.method private saveBookmarks([Ljava/lang/String;)V
    .locals 5

    .line 2976
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2977
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 2978
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 2979
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 2980
    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2982
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2977
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2985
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

    .line 2987
    goto :goto_1

    .line 2986
    :catchall_0
    move-exception p1

    .line 2988
    :goto_1
    return-void
.end method

.method private selectableBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 2348
    :try_start_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 2349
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

    .line 2351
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

    .line 2354
    :cond_0
    goto :goto_0

    .line 2353
    :catchall_0
    move-exception v0

    .line 2355
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private setBottomBarVisible(Z)V
    .locals 4

    .line 1231
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ux_bottom_bar"

    const-string v2, "id"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1232
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1231
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1233
    if-nez v0, :cond_0

    .line 1234
    return-void

    .line 1236
    :cond_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1, v0}, Lcom/termux/app/ux/UxShellActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1237
    if-nez v0, :cond_1

    .line 1238
    return-void

    .line 1240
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

    .line 1241
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 1242
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 1243
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 1244
    if-lez v0, :cond_4

    .line 1245
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1246
    if-eqz v0, :cond_4

    .line 1247
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1252
    :cond_4
    goto :goto_2

    .line 1251
    :catchall_0
    move-exception p1

    .line 1253
    :goto_2
    return-void
.end method

.method private setLoading(Z)V
    .locals 1

    .line 1127
    iput-boolean p1, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    .line 1129
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 1130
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

    .line 1133
    :cond_1
    goto :goto_1

    .line 1132
    :catchall_0
    move-exception p1

    .line 1134
    :goto_1
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 1135
    return-void
.end method

.method private setReloadIcon()V
    .locals 4

    .line 1273
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    .line 1274
    return-void

    .line 1277
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->pageLoading:Z

    if-eqz v0, :cond_1

    const-string v0, "ux_ic_close"

    goto :goto_0

    :cond_1
    const-string v0, "ux_ic_refresh"

    .line 1278
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 1279
    invoke-virtual {v3}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1278
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1280
    if-eqz v0, :cond_2

    .line 1281
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1282
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->reload:Landroid/widget/ImageView;

    iget v1, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1285
    :cond_2
    goto :goto_1

    .line 1284
    :catchall_0
    move-exception v0

    .line 1286
    :goto_1
    return-void
.end method

.method private shareCurrentUrl()V
    .locals 6

    .line 2324
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 2325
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

    .line 2330
    :cond_0
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2331
    const-string v3, "text/plain"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2332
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

    .line 2333
    :goto_1
    const-string v4, "android.intent.extra.SUBJECT"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2334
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

    .line 2335
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v3, "\u5206\u4eab\u7f51\u9875"

    invoke-static {v2, v3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2338
    goto :goto_2

    .line 2336
    :catchall_0
    move-exception v0

    .line 2337
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u6ca1\u6709\u53ef\u7528\u7684\u5206\u4eab\u5e94\u7528"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2339
    :goto_2
    return-void

    .line 2326
    :cond_3
    :goto_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u6ca1\u6709\u53ef\u5206\u4eab\u7684\u7f51\u9875"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2327
    return-void
.end method

.method private showBookmarks()V
    .locals 1

    .line 3032
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 3033
    return-void
.end method

.method private showBrowserSettings()V
    .locals 1

    .line 2342
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showSettings(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 2343
    return-void
.end method

.method private showDevTools()V
    .locals 10

    .line 2832
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 2835
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1

    .line 2838
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2839
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 2840
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2841
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 2842
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 2843
    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2845
    goto :goto_0

    .line 2844
    :catchall_0
    move-exception v0

    .line 2846
    :goto_0
    return-void

    .line 2849
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 2850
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

    .line 2859
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2860
    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->floatHost:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2862
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    .line 2863
    const v2, 0x3f75c28f    # 0.96f

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleX(F)V

    .line 2864
    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleY(F)V

    .line 2865
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2866
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2867
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2868
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2869
    const-wide/16 v1, 0xbe

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 2870
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2871
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2875
    goto :goto_1

    .line 2872
    :catchall_1
    move-exception v0

    .line 2873
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    .line 2874
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "\u8c03\u8bd5\u7a97\u53e3\u6253\u5f00\u5931\u8d25"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2876
    :goto_1
    return-void

    .line 2833
    :cond_2
    :goto_2
    return-void
.end method

.method private showDownloadConfirm(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 2802
    :try_start_0
    new-instance v0, Lcom/termux/app/ux/UxDialog$Opts;

    invoke-direct {v0}, Lcom/termux/app/ux/UxDialog$Opts;-><init>()V

    .line 2803
    const-string v1, "\u76f4\u63a5\u4e0b\u8f7d"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->positive:Ljava/lang/String;

    .line 2804
    const-string v1, "\u590d\u5236\u94fe\u63a5"

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->negative:Ljava/lang/String;

    .line 2805
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$52;

    invoke-direct {v1, p0, p1, p2}, Lcom/termux/app/ux/UxBrowserPage$52;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onPositive:Landroid/content/DialogInterface$OnClickListener;

    .line 2811
    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$53;

    invoke-direct {v1, p0, p1}, Lcom/termux/app/ux/UxBrowserPage$53;-><init>(Lcom/termux/app/ux/UxBrowserPage;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/termux/app/ux/UxDialog$Opts;->onNegative:Landroid/content/DialogInterface$OnClickListener;

    .line 2824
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

    .line 2827
    goto :goto_0

    .line 2826
    :catchall_0
    move-exception p1

    .line 2828
    :goto_0
    return-void
.end method

.method private showDownloads()V
    .locals 1

    .line 3050
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-static {v0, p0}, Lcom/termux/app/ux/UxBrowserPages;->showDownloads(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;)V

    .line 3051
    return-void
.end method

.method private showHistory()V
    .locals 2

    .line 2308
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lcom/termux/app/ux/UxBrowserPages;->showBookmarks(Landroid/app/Activity;Lcom/termux/app/ux/UxBrowserPages$Host;I)V

    .line 2309
    return-void
.end method

.method private showMoreMenu(Landroid/view/View;)V
    .locals 9

    .line 1512
    :try_start_0
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 1513
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1514
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1515
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1516
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1517
    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1518
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1519
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1520
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1522
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->isBookmarked(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "\u79fb\u9664\u4e66\u7b7e"

    goto :goto_0

    :cond_0
    const-string v3, "\u6dfb\u52a0\u4e66\u7b7e"

    .line 1524
    :goto_0
    const-string v4, "\u4e3b\u9875"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$24;

    invoke-direct {v6, p0}, Lcom/termux/app/ux/UxBrowserPage$24;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v4, v6}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1531
    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$25;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$25;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1536
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1537
    const-string v3, "\u4e66\u7b7e"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$26;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$26;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1542
    const-string v3, "\u4e0b\u8f7d\u7ba1\u7406"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$27;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$27;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1547
    const-string v3, "\u4e0b\u8f7d\u5f53\u524d\u94fe\u63a5"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$28;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$28;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1552
    invoke-direct {p0, v1}, Lcom/termux/app/ux/UxBrowserPage;->menuDivider(Landroid/widget/LinearLayout;)V

    .line 1553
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

    .line 1558
    const-string v3, "\u7528\u7cfb\u7edf\u6d4f\u89c8\u5668\u6253\u5f00"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$30;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$30;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1563
    const-string v3, "\u590d\u5236\u5f53\u524d\u7f51\u5740"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$31;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$31;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1568
    const-string v3, "\u7f51\u9875\u8c03\u8bd5 (F12)"

    new-instance v4, Lcom/termux/app/ux/UxBrowserPage$32;

    invoke-direct {v4, p0}, Lcom/termux/app/ux/UxBrowserPage$32;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {p0, v1, v0, v3, v4}, Lcom/termux/app/ux/UxBrowserPage;->menuRow(Landroid/widget/LinearLayout;Landroid/widget/PopupWindow;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1574
    const/high16 v3, 0x43460000    # 198.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    .line 1575
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 1576
    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 1577
    const/4 v4, -0x2

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 1578
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1579
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1580
    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 1581
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 1582
    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 1586
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1587
    invoke-static {v5, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 1586
    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1588
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v1

    .line 1589
    const/4 v4, 0x2

    new-array v4, v4, [I

    .line 1590
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1591
    iget-object v6, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v6}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1592
    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v8

    sub-int/2addr v6, v3

    invoke-direct {p0, v7}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    sub-int/2addr v6, v3

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1593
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

    .line 1594
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1, v5, v3, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1596
    goto :goto_2

    .line 1595
    :catchall_0
    move-exception p1

    .line 1597
    :goto_2
    return-void
.end method

.method private showMorePanel()V
    .locals 17

    .line 2041
    move-object/from16 v1, p0

    :try_start_0
    new-instance v2, Landroid/app/Dialog;

    iget-object v0, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 2042
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 2044
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v7, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2045
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2046
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2047
    sget v4, Lcom/termux/app/ux/UxTokens;->SURFACE:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2048
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v1, v4}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    int-to-float v4, v4

    .line 2051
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

    .line 2052
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2053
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

    .line 2055
    new-instance v3, Landroid/view/View;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2056
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2057
    sget v5, Lcom/termux/app/ux/UxTokens;->BORDER:I

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2058
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v1, v5}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2059
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2060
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

    .line 2061
    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2062
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2064
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v12

    .line 2065
    const-string v3, "ux_ic_bm_bookmark"

    const-string v4, "\u4e66\u7b7e"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$40;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$40;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2068
    const-string v3, "ux_ic_bm_history"

    const-string v4, "\u5386\u53f2"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$41;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$41;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2071
    const-string v3, "ux_ic_bm_download"

    const-string v4, "\u4e0b\u8f7d"

    new-instance v5, Lcom/termux/app/ux/UxBrowserPage$42;

    invoke-direct {v5, v1}, Lcom/termux/app/ux/UxBrowserPage$42;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2074
    iget-boolean v3, v1, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 2075
    nop

    .line 2076
    if-eqz v3, :cond_0

    const-string v4, "ux_ic_bm_incognito"

    goto :goto_0

    :cond_0
    const-string v4, "ux_ic_bm_incognito_off"

    .line 2077
    :goto_0
    if-eqz v3, :cond_1

    const-string v5, "\u65e0\u75d5\u00b7\u5f00"

    goto :goto_1

    :cond_1
    const-string v5, "\u65e0\u75d5\u00b7\u5173"

    .line 2078
    :goto_1
    if-eqz v3, :cond_2

    iget v3, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    goto :goto_2

    :cond_2
    iget v3, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    :goto_2
    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$43;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$43;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 2075
    move-object/from16 v16, v5

    move v5, v3

    move-object v3, v4

    move-object/from16 v4, v16

    invoke-direct/range {v1 .. v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2082
    const/16 v3, 0xe

    invoke-direct {v1, v3}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v7, v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2084
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2085
    const-string v4, "ux_ic_bm_share"

    const-string v5, "\u5206\u4eab"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$44;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$44;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2088
    const-string v4, "ux_ic_bm_bookmark_add"

    const-string v5, "\u6dfb\u52a0\u4e66\u7b7e"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$45;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$45;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2091
    const-string v4, "ux_ic_bm_desktop"

    const-string v5, "\u7535\u8111\u6a21\u5f0f"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$46;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$46;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2094
    const-string v4, "ux_ic_bm_settings"

    const-string v5, "\u8bbe\u7f6e"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$47;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$47;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2097
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2100
    invoke-direct {v1}, Lcom/termux/app/ux/UxBrowserPage;->panelRow()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2101
    const-string v4, "ux_ic_bm_debug"

    const-string v5, "\u7f51\u9875\u8c03\u8bd5"

    new-instance v6, Lcom/termux/app/ux/UxBrowserPage$48;

    invoke-direct {v6, v1}, Lcom/termux/app/ux/UxBrowserPage$48;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-direct {v1, v2, v4, v5, v6}, Lcom/termux/app/ux/UxBrowserPage;->panelItem(Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2104
    move v4, v8

    :goto_3
    const/high16 v5, 0x3f800000    # 1.0f

    if-ge v4, v9, :cond_3

    .line 2105
    new-instance v6, Landroid/view/View;

    iget-object v12, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v6, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2104
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 2107
    :cond_3
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2110
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2111
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2112
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2113
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v9, -0x2

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2115
    const/high16 v10, 0x41600000    # 14.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2116
    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2118
    new-instance v4, Landroid/view/View;

    iget-object v12, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2119
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2121
    new-instance v4, Landroid/widget/TextView;

    iget-object v12, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2122
    const-string v12, "\u2022"

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2123
    const/high16 v12, 0x41900000    # 18.0f

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2124
    iget v12, v1, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2125
    const/16 v12, 0x11

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2126
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-direct {v1, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v15

    invoke-direct {v1, v14}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2128
    new-instance v4, Landroid/view/View;

    iget-object v13, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2129
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v8, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2131
    new-instance v4, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v4, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2132
    const-string v13, "\u25be"

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2133
    const/high16 v13, 0x41800000    # 16.0f

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2134
    iget v13, v1, Lcom/termux/app/ux/UxBrowserPage;->textDim:I

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2135
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 2136
    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {v1, v11}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v11

    invoke-virtual {v4, v10, v8, v11, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2137
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2138
    const-string v0, "\u6536\u8d77"

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2139
    new-instance v0, Lcom/termux/app/ux/UxBrowserPage$49;

    invoke-direct {v0, v1, v2}, Lcom/termux/app/ux/UxBrowserPage$49;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/app/Dialog;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2147
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41e00000    # 28.0f

    invoke-direct {v1, v10}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v10

    invoke-direct {v0, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2149
    invoke-virtual {v2, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2150
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 2151
    if-eqz v0, :cond_4

    .line 2152
    const/16 v3, 0x50

    invoke-virtual {v0, v3}, Landroid/view/Window;->setGravity(I)V

    .line 2153
    invoke-virtual {v0, v6, v9}, Landroid/view/Window;->setLayout(II)V

    .line 2155
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2157
    :cond_4
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2160
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2161
    const/high16 v2, 0x42900000    # 72.0f

    invoke-direct {v1, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 2162
    invoke-virtual {v7}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 2163
    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 2164
    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2165
    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const v3, 0x3fcccccd    # 1.6f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 2166
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2167
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2169
    goto :goto_4

    .line 2168
    :catchall_0
    move-exception v0

    .line 2171
    :goto_4
    goto :goto_5

    .line 2170
    :catchall_1
    move-exception v0

    .line 2172
    :goto_5
    return-void
.end method

.method private showNewTabPage()V
    .locals 3

    .line 2018
    const-string v0, ""

    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->lastUrl:Ljava/lang/String;

    .line 2019
    iput-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    .line 2021
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_0

    .line 2022
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2025
    :cond_0
    goto :goto_0

    .line 2024
    :catchall_0
    move-exception v1

    .line 2026
    :goto_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 2027
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2028
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2029
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    .line 2031
    :cond_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_2

    .line 2032
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2034
    :cond_2
    return-void
.end method

.method private showNotice(Ljava/lang/String;)V
    .locals 1

    .line 1420
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1421
    return-void

    .line 1423
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 1424
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1426
    :cond_1
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->noticeBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1428
    goto :goto_0

    .line 1427
    :catchall_0
    move-exception p1

    .line 1429
    :goto_0
    return-void
.end method

.method private showTabSheet()V
    .locals 5

    .line 1796
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 1797
    return-void

    .line 1799
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1800
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1801
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->refreshTabSheet()V

    .line 1802
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    .line 1803
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetHost:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1804
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1805
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1806
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabScrim:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1807
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1808
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41d00000    # 26.0f

    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 1809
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

    .line 1810
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1811
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1812
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1813
    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x3fcccccd    # 1.6f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 1814
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1815
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1816
    return-void
.end method

.method private submitAddress()V
    .locals 2

    .line 1291
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 1292
    return-void

    .line 1294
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

    .line 1295
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1296
    return-void

    .line 1298
    :cond_2
    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1299
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1304
    :try_start_0
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1306
    goto :goto_1

    .line 1305
    :catchall_0
    move-exception v1

    .line 1307
    :goto_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_3

    .line 1308
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V

    .line 1310
    :cond_3
    return-void
.end method

.method private tabCount()I
    .locals 1

    .line 1641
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

    .line 522
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 523
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 524
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 525
    const-string v3, "\u6807\u7b7e"

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 526
    new-instance v3, Lcom/termux/app/ux/UxBrowserPage$14;

    invoke-direct {v3, p0}, Lcom/termux/app/ux/UxBrowserPage$14;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 536
    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    .line 537
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const/high16 v4, 0x41380000    # 11.5f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 538
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 539
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    iget v3, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 540
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    const-string v3, "sans-serif-medium"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 541
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 542
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 543
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 544
    const v3, 0x3fb33333    # 1.4f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Lcom/termux/app/ux/UxBrowserPage;->textMain:I

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 545
    iget-object v3, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 546
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->tabCount()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 547
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->tabCounterView:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/termux/app/ux/UxBrowserPage;->dp(F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 548
    return-object v0
.end method

.method private themeColor(Ljava/lang/String;I)I
    .locals 3

    .line 3106
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v0}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    iget-object v2, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    .line 3107
    invoke-virtual {v2}, Lcom/termux/app/ux/UxShellActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 3106
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 3108
    if-nez p1, :cond_0

    .line 3109
    return p2

    .line 3111
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 3112
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 3113
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_1

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_1

    .line 3115
    iget p1, v0, Landroid/util/TypedValue;->data:I

    return p1

    .line 3117
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 3118
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {p1}, Lcom/termux/app/ux/UxShellActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 3122
    :cond_2
    goto :goto_0

    .line 3121
    :catchall_0
    move-exception p1

    .line 3123
    :goto_0
    return p2
.end method

.method private toggleBookmark()V
    .locals 8

    .line 3005
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->currentUrl()Ljava/lang/String;

    move-result-object v0

    .line 3006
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

    .line 3010
    :cond_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->loadBookmarks()[Ljava/lang/String;

    move-result-object v2

    .line 3011
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 3012
    array-length v4, v2

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v2, v5

    .line 3013
    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 3014
    if-ltz v7, :cond_1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v6

    .line 3015
    :goto_1
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 3016
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3012
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 3019
    :cond_3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    array-length v2, v2

    if-ne v4, v2, :cond_6

    .line 3021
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

    .line 3022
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

    .line 3023
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 3024
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u6dfb\u52a0\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3025
    goto :goto_4

    .line 3026
    :cond_6
    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->saveBookmarks([Ljava/lang/String;)V

    .line 3027
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5df2\u79fb\u9664\u4e66\u7b7e"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3029
    :goto_4
    return-void

    .line 3007
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v2, "\u5f53\u524d\u9875\u9762\u65e0\u6cd5\u6536\u85cf"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3008
    return-void
.end method

.method private toggleIncognito()V
    .locals 3

    .line 2312
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 2313
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "incognito"

    iget-boolean v2, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2314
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

    .line 2315
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2316
    return-void
.end method

.method private toggleUa()V
    .locals 3

    .line 2940
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 2942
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

    .line 2944
    goto :goto_0

    .line 2943
    :catchall_0
    move-exception v0

    .line 2945
    :goto_0
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 2947
    :try_start_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 2948
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2951
    :cond_0
    goto :goto_1

    .line 2950
    :catchall_1
    move-exception v0

    .line 2952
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

    .line 2953
    return-void
.end method

.method private uaPrefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 2917
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const-string v1, "ux_browser_settings"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/termux/app/ux/UxShellActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private updateNewTabVisibility()V
    .locals 4

    .line 717
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    if-nez v0, :cond_0

    .line 718
    return-void

    .line 720
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->newTabView:Landroid/view/View;

    .line 721
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v1

    .line 722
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

    .line 723
    :goto_1
    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 724
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_4

    .line 725
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 726
    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 727
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 728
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

    .line 729
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 730
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_2

    .line 732
    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    .line 733
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 734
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

    .line 735
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/termux/app/ux/UxBrowserPage$17;

    invoke-direct {v2, p0, v0}, Lcom/termux/app/ux/UxBrowserPage$17;-><init>(Lcom/termux/app/ux/UxBrowserPage;Landroid/view/View;)V

    .line 736
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 745
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 747
    :cond_4
    :goto_2
    return-void
.end method

.method private updateProgress(I)V
    .locals 2

    .line 1139
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    .line 1140
    return-void

    .line 1142
    :cond_0
    const/16 v0, 0x64

    if-lt p1, v0, :cond_1

    .line 1143
    iget-object p1, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 1145
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1146
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1149
    :goto_0
    goto :goto_1

    .line 1148
    :catchall_0
    move-exception p1

    .line 1150
    :goto_1
    return-void
.end method

.method private verifyProxyPrefs()V
    .locals 4

    .line 1105
    :try_start_0
    const-string v0, "network.proxy.type"

    const-string v1, "network.proxy.http"

    const-string v2, "network.proxy.http_port"

    const-string v3, "network.proxy.ssl_port"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 1106
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoPreferenceController;->getGeckoPrefs(Ljava/util/List;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lcom/termux/app/ux/UxBrowserPage$23;

    invoke-direct {v1, p0}, Lcom/termux/app/ux/UxBrowserPage$23;-><init>(Lcom/termux/app/ux/UxBrowserPage;)V

    .line 1108
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1123
    goto :goto_0

    .line 1121
    :catchall_0
    move-exception v0

    .line 1122
    const-string v1, "UxProxyPrefs"

    const-string v2, "verify failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1124
    :goto_0
    return-void
.end method

.method private withAlpha(II)I
    .locals 1

    .line 3092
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

    .line 1396
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V

    .line 1397
    return-void
.end method

.method public currentTitle()Ljava/lang/String;
    .locals 1

    .line 1386
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->currentTitle:Ljava/lang/String;

    return-object v0
.end method

.method public currentUrl()Ljava/lang/String;
    .locals 2

    .line 1359
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->rawUrl()Ljava/lang/String;

    move-result-object v0

    .line 1360
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "about:blank"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1361
    return-object v0

    .line 1364
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->address:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    .line 1365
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

    .line 1366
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

    .line 1367
    :cond_2
    return-object v0

    .line 1371
    :cond_3
    goto :goto_1

    .line 1370
    :catchall_0
    move-exception v0

    .line 1372
    :goto_1
    const-string v0, "https://www.bing.com/"

    return-object v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 1257
    const/4 p1, 0x0

    return p1
.end method

.method public download(Ljava/lang/String;)V
    .locals 3

    .line 1401
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1404
    :cond_0
    invoke-static {p1}, Lcom/termux/app/ux/UxDownloader;->nameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1405
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    invoke-virtual {v1}, Lcom/termux/app/ux/UxShellActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, p1, v0, v2}, Lcom/termux/app/ux/UxDownloader;->enqueue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/termux/app/ux/UxDownloader$Task;

    .line 1406
    return-void

    .line 1402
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

    .line 451
    return-void

    .line 430
    :cond_2
    :goto_1
    return-void
.end method

.method public onBackPressed()Z
    .locals 3

    .line 1203
    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->tabSheetShown:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1204
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideTabSheet()V

    .line 1205
    return v1

    .line 1208
    :cond_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->devPanel:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 1209
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1210
    return v1

    .line 1213
    :cond_1
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->overlayHost:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 1214
    invoke-virtual {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideOverlay()V

    .line 1215
    return v1

    .line 1217
    :cond_2
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->canGoBack:Z

    if-eqz v0, :cond_3

    .line 1218
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack()V

    .line 1219
    return v1

    .line 1221
    :cond_3
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->activity:Lcom/termux/app/ux/UxShellActivity;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/termux/app/ux/UxShellActivity;->switchTo(I)V

    .line 1222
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

    .line 1188
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideDevTools()V

    .line 1189
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->dismissTabSheetNow()V

    .line 1190
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 1191
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->hideKeyboard()V

    .line 1193
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1194
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1197
    :cond_0
    goto :goto_0

    .line 1196
    :catchall_0
    move-exception v0

    .line 1198
    :goto_0
    return-void
.end method

.method public onShow()V
    .locals 4

    .line 1154
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->resolveTheme()V

    .line 1155
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->browserSettings()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "incognito"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/termux/app/ux/UxBrowserPage;->incognito:Z

    .line 1156
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->setReloadIcon()V

    .line 1158
    :try_start_0
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 1159
    iget-object v0, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1162
    :cond_0
    goto :goto_0

    .line 1161
    :catchall_0
    move-exception v0

    .line 1164
    :goto_0
    sget-object v0, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 1165
    const/4 v1, 0x0

    sput-object v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUrl:Ljava/lang/String;

    .line 1166
    sget-boolean v1, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    if-eqz v1, :cond_1

    .line 1167
    sput-boolean v2, Lcom/termux/app/ux/UxBrowserPage;->sPendingUaReload:Z

    .line 1168
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->uaPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "desktop"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/termux/app/ux/UxBrowserPage;->desktopUa:Z

    .line 1169
    invoke-direct {p0}, Lcom/termux/app/ux/UxBrowserPage;->applyUaMode()V

    .line 1170
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_1

    .line 1172
    :try_start_1
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->reload()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1174
    goto :goto_1

    .line 1173
    :catchall_1
    move-exception v1

    .line 1177
    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v1, :cond_2

    .line 1179
    :try_start_2
    iget-object v1, p0, Lcom/termux/app/ux/UxBrowserPage;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->loadUri(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1181
    goto :goto_2

    .line 1180
    :catchall_2
    move-exception v0

    .line 1183
    :cond_2
    :goto_2
    invoke-direct {p0, v2}, Lcom/termux/app/ux/UxBrowserPage;->setBottomBarVisible(Z)V

    .line 1184
    return-void
.end method

.method public openUrl(Ljava/lang/String;)V
    .locals 1

    .line 1379
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1380
    invoke-static {p1}, Lcom/termux/app/ux/UxBrowserPage;->requestOpenUrl(Ljava/lang/String;)V

    .line 1382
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

    .line 1391
    invoke-virtual {p0, p1}, Lcom/termux/app/ux/UxBrowserPage;->showOverlay(Landroid/view/View;)V

    .line 1392
    return-void
.end method
